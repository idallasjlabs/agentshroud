# shellcheck shell=bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# scripts/lib/sunday-scan.sh — Sunday-upgrade CVE scan-gate logic.
#
# Extracted out of sunday-upgrade-apply.sh's phase_scan so it can be sourced
# and unit-tested with a controlled PATH (scripts/smoke.d/test-sunday-upgrade-scan.sh)
# — the top-level script hardens its own PATH to `/opt/homebrew/bin:...`
# ahead of everything (sunday-upgrade-apply.sh:59, deliberately, to survive a
# launchd PATH that lacks Homebrew), which is exactly what a test double
# needs to NOT be shadowed by. This file has no such hardening and produces
# no side effects on source — callers explicitly invoke the functions below.
#
# Bug this exists to prevent regressing (phantom-tag false pass): the scan
# gate used to look up images by AGENTSHROUD_VERSION (docker/versions.env),
# but that pin is bumped by session judgement BEFORE the corresponding image
# is rebuilt, and scan runs BEFORE apply/build. So the pinned tag routinely
# doesn't exist yet at scan time — `docker image inspect` fails for every
# image, every image gets skipped, and the old code still printed
# "scan: PASS" with 0 CRITICAL. That is a fake green, not a real CVE
# baseline: no image was ever actually scanned.
#
# Public API:
#   sunday_ensure_trivy                 - populate TRIVY_CMD; provisions via
#                                          `nix shell nixpkgs#trivy` if trivy
#                                          isn't already on PATH (repo policy
#                                          is Nix-first, never apt/brew).
#   sunday_resolve_scan_image <target>  - echo a `repo:tag` that actually
#                                          exists locally for the given
#                                          pinned target, falling back to
#                                          whatever tag IS present for that
#                                          repo so the gate scans the real,
#                                          currently-deployed image instead
#                                          of silently skipping it.
#   sunday_run_scan_gate <scan_json_path> <max_critical> <image>...
#                                        - run the full gate. Writes the
#                                          per-image findings to
#                                          scan_json_path. Calls `die` (must
#                                          already be defined by the caller,
#                                          or the fallback below) on a real
#                                          gate failure; never reports PASS
#                                          without at least one image having
#                                          actually been scanned.
#   sunday_handoff_status <status> <scanned> <failed>
#                                        - downgrade a PASS to SCAN_INCOMPLETE
#                                          when no image scanned or any failed.
#   sunday_dev_handoff_gate <dir> <today> [versions.env]
#                                        - prod's gate: newest dev PASS within
#                                          SUNDAY_HANDOFF_MAX_AGE_DAYS (6) whose
#                                          pins equal prod's. See its comment.
#   sunday_live_revs / sunday_live_pins / sunday_prod_outcome
#                                        - prod's gate on what RUNS: pins the
#                                          live images were built from, judged
#                                          against the handoff after verify.
#   sunday_default_trivy_cache          - Trivy DB cache on a Colima mount.
#   sunday_catchup_pending / sunday_mark_promoted /
#   sunday_move_aside_untracked_collisions / sunday_write_launcher_status
#                                        - launcher helpers, see each comment.
#   sunday_run_built_image_gate <scan_json> <max_critical> <image>...
#                                        - post-build gate: scans each freshly
#                                          built image by IMAGE ID before deploy.
#   sunday_rollback_keep_date / sunday_prune_rollback_anchors /
#   sunday_anchor_action / sunday_record_gate_passed
#                                        - keep today's and the last promoted
#                                          rollback anchors, never re-anchor
#                                          images that did not pass the gate.
#   sunday_build_space_needed_gb        - up-front build headroom estimate.
#   sunday_wait_docker                  - bounded wait for `docker version`.
#
# Callers are expected to already define log/warn/die (sunday-upgrade-apply.sh
# does); fallbacks are provided below so this file is independently testable.

if ! declare -f log >/dev/null 2>&1; then
  log() { printf '[scan] %s\n' "$*"; }
fi
if ! declare -f warn >/dev/null 2>&1; then
  warn() { printf '[scan] WARN: %s\n' "$*" >&2; }
fi
if ! declare -f err >/dev/null 2>&1; then
  err() { printf '[scan] ERROR: %s\n' "$*" >&2; }
fi
if ! declare -f die >/dev/null 2>&1; then
  die() { local code="$1"; shift; printf '[scan] ERROR: %s\n' "$*" >&2; exit "$code"; }
fi

TRIVY_CMD=(trivy)

sunday_ensure_trivy() {
  command -v trivy >/dev/null 2>&1 && { TRIVY_CMD=(trivy); return 0; }
  if ! command -v nix >/dev/null 2>&1; then
    return 1
  fi
  warn "scan: trivy not on PATH — provisioning via 'nix shell nixpkgs#trivy' (repo policy: Nix-first, never apt/brew)"
  if nix shell nixpkgs#trivy --command trivy --version >/dev/null 2>&1; then
    TRIVY_CMD=(nix shell nixpkgs#trivy --command trivy)
    return 0
  fi
  warn "scan: 'nix shell nixpkgs#trivy' failed to provision a working trivy"
  return 1
}

# sunday_refresh_trivy_db — fetch trivy's vulnerability + Java DBs through a
# container into the host cache, and on success point TRIVY_DB_ARGS at it so the
# host trivy scans offline. 2026-10-23 on marvin the host trivy hung on its own
# DB download (dial ... i/o timeout; the same failure as scans FAILED 3 on 10-04,
# 10-11 and 10-18) while `docker run aquasec/trivy` fetched it in 28s: container
# traffic leaves through the Colima VM, not the host's network stack. Success is
# the DB the container left behind (metadata.json updated within the last
# SUNDAY_TRIVY_DB_MAX_AGE_H hours), never its exit code. On failure TRIVY_DB_ARGS
# stays empty and the host trivy downloads the DB itself, as before.
TRIVY_DB_ARGS=()
_sunday_trivy_db_fresh() {
  python3 - "$1" "${SUNDAY_TRIVY_DB_MAX_AGE_H:-48}" <<'PYEOF' 2>/dev/null
import datetime, json, sys
try:
    updated = json.load(open(sys.argv[1], encoding="utf-8"))["UpdatedAt"]
    when = datetime.datetime.fromisoformat(updated[:19]).replace(tzinfo=datetime.timezone.utc)
except (OSError, KeyError, ValueError):
    sys.exit(1)
age_h = (datetime.datetime.now(datetime.timezone.utc) - when).total_seconds() / 3600
sys.exit(0 if age_h <= float(sys.argv[2]) else 1)
PYEOF
}
# sunday_default_trivy_cache — where the Trivy DB lives when SUNDAY_TRIVY_CACHE
#   is unset. The refresh runs trivy in a container with this path bind-mounted,
#   and Colima mounts only ~/Development and ~/.agentshroud: on prod
#   (2026-10-26 attempt 1) ~/.cache/trivy existed only inside the VM, the host
#   trivy never saw the refreshed DB and timed out downloading it itself.
sunday_default_trivy_cache() {
  if [ -d "$HOME/.agentshroud" ]; then
    printf '%s\n' "$HOME/.agentshroud/trivy-cache"
  else
    printf '%s\n' "$HOME/.cache/trivy"
  fi
}
sunday_refresh_trivy_db() {
  local cache="${SUNDAY_TRIVY_CACHE:-$(sunday_default_trivy_cache)}" ver img flag errf
  TRIVY_DB_ARGS=()
  command -v docker >/dev/null 2>&1 || return 1
  ver="$("${TRIVY_CMD[@]}" --version 2>/dev/null | sed -n 's/^Version: *//p' | head -1)"
  img="${SUNDAY_TRIVY_IMAGE:-aquasec/trivy:${ver:-latest}}"
  mkdir -p "$cache" || return 1
  errf="$(mktemp)"
  for flag in --download-db-only --download-java-db-only; do
    if ! sunday_timeout -k 30 600 docker run --rm -v "${cache}:/root/.cache/trivy" "$img" image --quiet "$flag" >/dev/null 2>"$errf"; then
      sed -n '1,4p' "$errf" | sed 's/^/      /' >&2
      rm -f "$errf"
      return 1
    fi
  done
  rm -f "$errf"
  _sunday_trivy_db_fresh "${cache}/db/metadata.json" || return 1
  _sunday_trivy_db_fresh "${cache}/java-db/metadata.json" || return 1
  TRIVY_DB_ARGS=(--cache-dir "$cache" --skip-db-update --skip-java-db-update)
  return 0
}

sunday_resolve_scan_image() {
  local target="$1" repo fallback
  if docker image inspect "$target" >/dev/null 2>&1; then
    printf '%s\n' "$target"
    return 0
  fi
  repo="${target%:*}"
  fallback="$(docker images --format '{{.Repository}}:{{.Tag}}' "$repo" 2>/dev/null | grep -v ':<none>$' | head -1)"
  if [ -n "$fallback" ]; then
    warn "scan: $target not built yet — scanning currently-deployed $fallback instead"
    printf '%s\n' "$fallback"
    return 0
  fi
  return 1
}

# Warn while there is still time to act. Trivy silently stops honouring an entry
# the moment it expires, so without this an acceptance lapses as a surprise —
# and under the current policy (dev warns, prod enforces) the surprise would
# land in a Sunday prod window with no lead time. Daily dev runs now flag it for
# SUNDAY_IGNORE_WARN_DAYS beforehand.
_sunday_warn_expiring_acceptances() {
  local file="$1" days="${SUNDAY_IGNORE_WARN_DAYS:-30}" line
  command -v python3 >/dev/null 2>&1 || return 0
  # Piped through warn() when it's defined, not printed straight to stdout:
  # sunday_run_scan_gate's stdout is machine-consumed elsewhere (tests capture
  # it expecting only the gate's own accounting output), so this diagnostic
  # must honour the same log-routing contract as every other message in this
  # library rather than bypass it. Falls back to echo when this function is
  # sourced/eval'd standalone (outside sunday-upgrade-apply.sh, where warn()
  # isn't defined) so the warning is never silently swallowed either way.
  while IFS= read -r line; do
    if declare -f warn >/dev/null 2>&1; then
      warn "$line"
    else
      echo "$line"
    fi
  done < <(python3 - "$file" "$days" <<'PYEOF' 2>/dev/null || true
import sys, datetime, re
path, days = sys.argv[1], int(sys.argv[2])
try:
    text = open(path, encoding="utf-8").read()
except OSError:
    sys.exit(0)
today = datetime.date.today()
# Deliberately regex, not a YAML parser: this must never be the reason a scan
# fails, and PyYAML is not guaranteed present on the host.
ids = re.findall(r"-\s*id:\s*(\S+)", text)
exps = re.findall(r"expiredAt:\s*(\d{4}-\d{2}-\d{2})", text)
for cve, exp in zip(ids, exps):
    try:
        d = datetime.date.fromisoformat(exp)
    except ValueError:
        continue
    left = (d - today).days
    if left < 0:
        print(f"scan: accepted-risk entry {cve} EXPIRED {-left}d ago ({exp}) — it now counts against the gate")
    elif left <= days:
        print(f"scan: accepted-risk entry {cve} expires in {left}d ({exp}) — re-review before it lapses")
PYEOF
  )
}

_sunday_load_ignore_register() {
  # Accepted-risk register. Entries carry a justification, the arm-2 control
  # covering the class, and an expiry that trivy honours natively — on that date
  # the CVE counts again and the gate fails, forcing re-review instead of
  # permanent amnesty. Two CRITICALs live here because they have no fixed
  # version in ANY Debian release (libxml2, openssh-client): without a register
  # a zero-CRITICAL gate could never pass and prod would be blocked forever.
  local ignore_file="${SUNDAY_IGNORE_FILE:-${REPO:-.}/.trivyignore.yaml}"
  _SUNDAY_IGNORE_ARGS=()
  if [ -f "$ignore_file" ]; then
    _SUNDAY_IGNORE_ARGS=(--ignorefile "$ignore_file")
    log "scan: applying accepted-risk register $ignore_file"
    _sunday_warn_expiring_acceptances "$ignore_file"
  else
    warn "scan: no accepted-risk register at $ignore_file — findings with no upstream fix will count against the gate"
  fi
}

_sunday_refresh_db_logged() {
  if sunday_refresh_trivy_db; then
    log "scan: vulnerability DB refreshed through a container; host trivy scans offline against ${TRIVY_DB_ARGS[1]}"
  else
    warn "scan: DB refresh through a container failed — host trivy will download the DB itself"
  fi
}

sunday_run_scan_gate() {
  local scan_json="$1" max_critical="$2"
  shift 2
  local images=("$@")

  # Scan INTEGRITY enforcement is separate from the --max-critical threshold.
  # --max-critical asks "are there too many findings"; this asks the prior
  # question, "did the scanner actually run". Owner decision 2026-09-25: prod
  # fails closed, dev warns — prod can never ship an image nothing scanned,
  # while a scanner outage does not halt dev iteration.
  local enforce="${SUNDAY_SCAN_ENFORCE:-0}"

  _sunday_load_ignore_register

  if ! sunday_ensure_trivy; then
    if [ -n "$max_critical" ] || [ "$enforce" = "1" ]; then
      die 20 "trivy not installed and could not be provisioned via 'nix shell nixpkgs#trivy', but --max-critical=$max_critical was requested — cannot enforce a CVE gate without a scanner. Refusing to report a pass."
    fi
    warn "scan: trivy not installed and could not be provisioned via Nix — SKIPPED. No CVE claim can be made from this run."
    printf '{"scanner": "absent", "images": {}}\n' > "$scan_json"
    return 0
  fi

  _sunday_refresh_db_logged

  # Built up in a variable, not inside a `{ ... } > "$scan_json"` group: `log`
  # writes to stdout, and a redirected group redirects EVERYTHING printed
  # inside it, `log` included — which silently spliced each per-image log
  # line into the middle of the JSON, corrupting it. Dormant in the original
  # code because the phantom-tag bug meant every image was always skipped
  # before reaching that log call; fixing the fallback here means real scans
  # actually reach it, which is what surfaced this.
  local total_crit=0 first=1 scanned=0 failed=0 body=""
  local img resolved out crit high
  for img in "${images[@]}"; do
    if ! resolved="$(sunday_resolve_scan_image "$img")"; then
      warn "scan: no local image found at all for $img — nothing to scan"
      continue
    fi
    if ! out="$(_sunday_trivy_json "$resolved")"; then
      failed=$((failed + 1))
      continue
    fi
    crit="$(_sunday_count_severity CRITICAL "$out")"
    high="$(_sunday_count_severity HIGH "$out")"
    total_crit=$((total_crit + crit))
    scanned=$((scanned + 1))
    if [ "$first" -eq 1 ]; then
      first=0
    else
      body="${body},"$'\n'
    fi
    body="${body}    \"${resolved}\": {\"critical\": ${crit}, \"high\": ${high}, \"resolved_from\": \"${img}\", \"critical_ids\": $(_sunday_critical_ids "$out")}"
    log "scan: $resolved -> ${crit} CRITICAL / ${high} HIGH"
  done
  printf '{\n  "scanner": "trivy",\n  "scanned": %s,\n  "failed": %s,\n  "images": {\n%s\n  }\n}\n' \
    "$scanned" "$failed" "$body" > "$scan_json"

  log "scan: wrote $scan_json (total CRITICAL across images: ${total_crit}, images scanned: ${scanned}, scans FAILED: ${failed})"

  # A scanner that errored is not a clean bill of health. Surface it loudly even
  # when no --max-critical was requested, so a report cannot quietly describe an
  # unscanned image set as a CVE baseline.
  if [ "$failed" -gt 0 ]; then
    if [ -n "$max_critical" ] || [ "$enforce" = "1" ]; then
      die 20 "CVE gate FAILED: ${failed} image scan(s) errored — refusing to report a pass on findings the scanner never produced"
    fi
    warn "scan: ${failed} image scan(s) ERRORED (see the trivy output above). The counts below cover only the ${scanned} image(s) that actually scanned — this is NOT a complete CVE baseline."
  fi

  if [ "$scanned" -eq 0 ]; then
    if [ -n "$max_critical" ] || [ "$enforce" = "1" ]; then
      die 20 "CVE gate FAILED: no image could be scanned for any of: ${images[*]} — refusing to report a pass without a scanner having actually run"
    fi
    warn "scan: no image existed locally for any scan target — SKIPPED, not a real CVE baseline"
    return 0
  fi

  if [ -n "$max_critical" ] && [ "$total_crit" -gt "$max_critical" ]; then
    die 20 "CVE gate FAILED: ${total_crit} CRITICAL findings exceeds --max-critical=${max_critical}"
  fi
  # 2026-12-01 attempt 4 printed "scan: PASS (3 image(s) scanned)" while the
  # hermes scan had failed: dev only warns above, then fell through to here.
  # An errored scan is never a PASS, in any environment.
  if [ "$failed" -gt 0 ]; then
    log "scan: INCOMPLETE (${scanned} image(s) scanned, ${failed} scan(s) FAILED) — not a PASS"
    return 0
  fi
  log "scan: PASS (${scanned} image(s) scanned)"
}

# _sunday_count_severity <CRITICAL|HIGH> <trivy-json> — number of findings.
_sunday_count_severity() {
  # grep exits 1 on zero matches (a clean image legitimately has 0 findings);
  # `|| true` inside the group keeps that from killing a pipefail caller.
  printf '%s' "$2" | { grep -o "\"Severity\": *\"$1\"" || true; } | wc -l | tr -d ' '
}

# _sunday_critical_ids <trivy-json> — the CRITICAL CVE IDs as a sorted JSON
# array (["CVE-…", …]); [] when none or unparsable.
_sunday_critical_ids() {
  printf '%s' "$1" | python3 -I -c '
import json, sys
try:
    doc = json.load(sys.stdin)
except Exception:
    print("[]"); sys.exit(0)
ids = {v.get("VulnerabilityID") for r in doc.get("Results") or [] for v in r.get("Vulnerabilities") or []
       if v.get("Severity") == "CRITICAL" and v.get("VulnerabilityID")}
print(json.dumps(sorted(ids)))' 2>/dev/null || echo '[]'
}

# _sunday_split_criticals <baseline-json> <image-tag> <ids-json> — prints two
# lines: the IDs NEW against the baseline entry for that tag, then the IDs it
# already had. No baseline file, no entry for the tag, or an entry without
# critical_ids (a pre-2026-12-15 scan) means every ID counts as new.
_sunday_split_criticals() {
  python3 -I -c '
import json, sys
path, tag, ids = sys.argv[1], sys.argv[2], json.loads(sys.argv[3])
before = None
try:
    imgs = json.load(open(path)).get("images", {})
    for key, rec in imgs.items():
        if (key == tag or rec.get("resolved_from") == tag) and isinstance(rec.get("critical_ids"), list):
            before = set(rec["critical_ids"])
            break
except Exception:
    before = None
if before is None:
    print(json.dumps(ids)); print("[]")
else:
    print(json.dumps([i for i in ids if i not in before])); print(json.dumps([i for i in ids if i in before]))
' "$1" "$2" "$3" 2>/dev/null || { printf '%s\n[]\n' "$3"; }
}

# sunday_open_criticals_line <scan-json> — one line naming the CRITICALs that
# were shipped because the replaced image already had them, for the owner
# notice; empty when there are none (or no file).
sunday_open_criticals_line() {
  [ -f "$1" ] || return 0
  python3 -I -c '
import json, sys
try:
    imgs = json.load(open(sys.argv[1])).get("images", {})
except Exception:
    sys.exit(0)
parts = [k + ": " + ", ".join(v["preexisting_critical_ids"]) for k, v in imgs.items() if v.get("preexisting_critical_ids")]
if parts:
    print("Open CRITICAL (already in the running image, no fix shipped): " + "; ".join(parts))
' "$1" 2>/dev/null || true
}

# _sunday_trivy_json <image-ref> — print trivy's JSON for one image, with
#   retries. Returns non-zero (after printing trivy's stderr) when no usable
#   report was produced. Uses TRIVY_CMD, TRIVY_DB_ARGS and _SUNDAY_IGNORE_ARGS.
_SUNDAY_IGNORE_ARGS=()
_sunday_trivy_json() {
  local resolved="$1" out trc errf _scan_try
  # stderr is CAPTURED, never discarded. Until 2026-09-24 this line ended in
  # `2>/dev/null || true`, so a crashing scanner and a clean image produced
  # the identical observable: an empty string, logged as "trivy returned
  # nothing". Three images were "scanned" that way for weeks. The real error,
  # once anybody looked at it, was one line long:
  #   unable to initialize a scan service: ... docker error: unable to get
  #   history (...docker.sock...); remote error: UNAUTHORIZED
  # trivy reaches local images THROUGH the docker socket, and when that socket
  # is down it falls back to a registry that 401s on local-only tags. A gate
  # that cannot tell "no vulnerabilities" from "the scanner never ran" is the
  # exact defect class CLAUDE.md 0.0 exists to forbid.
  # Retried, not single-shot. The vulnerability-DB download is the one part
  # of this call that's genuinely flaky on this host -- a transient network
  # hiccup fetching from the DB mirror (observed live 2026-10-04 and again
  # 2026-10-11, same symptom both times: image scan 0/3, scans FAILED 3,
  # recovered a few hours later by re-running --phase scan standalone once
  # the network had recovered) has, until now, had zero retry protection,
  # unlike the git-fetch hang fix from 2026-09-27. A single transient DB
  # fetch failure should not need a human to notice the handoff's stale
  # 0-images-scanned snapshot and re-run the scan by hand every week.
  errf=""
  trc=0
  out=""
  for _scan_try in 1 2 3; do
    errf="$(mktemp)"
    trc=0
    # -k: a hung trivy ignores SIGTERM ("attempting graceful shutdown", prod
    # 2026-10-23) and only dies to SIGKILL; TERM alone held a scan forever.
    out="$(sunday_timeout -k "${SUNDAY_TRIVY_KILL_AFTER:-30}" "${SUNDAY_TRIVY_TIMEOUT:-300}" "${TRIVY_CMD[@]}" image --quiet --scanners vuln --severity CRITICAL,HIGH \
            "${TRIVY_DB_ARGS[@]}" "${_SUNDAY_IGNORE_ARGS[@]}" --format json "$resolved" 2>"$errf")" || trc=$?
    if [ "$trc" -eq 0 ] && [ -n "$out" ]; then
      break
    fi
    if [ "$_scan_try" -lt 3 ]; then
      # SUNDAY_SCAN_RETRY_SLEEP overrides the per-attempt backoff unit
      # (default 60s, real runs); tests set it to 0 so this loop's retry
      # logic is exercised without three real minutes of sleeping.
      warn "scan: trivy failed for $resolved (attempt ${_scan_try}/3, exit ${trc}) — retrying in $((_scan_try * ${SUNDAY_SCAN_RETRY_SLEEP:-60}))s:"
      sed -n '1,6p' "$errf" | sed 's/^/      /' >&2
      sleep $((_scan_try * ${SUNDAY_SCAN_RETRY_SLEEP:-60}))
    fi
  done
  if [ "$trc" -ne 0 ] || [ -z "$out" ]; then
    err "scan: trivy FAILED for $resolved after 3 attempts (exit ${trc}) — this is NOT a clean result:"
    sed -n '1,6p' "$errf" | sed 's/^/      /' >&2
    rm -f "$errf"
    return 1
  fi
  rm -f "$errf"
  printf '%s\n' "$out"
}

# ── Post-build gate: scan what gets deployed (2026-12-01) ────────────────────
# phase_scan runs BEFORE phase_apply builds, so on 2026-12-01 it scanned the
# previous :1.7.0 images and the run then deployed images nothing had scanned
# (CLAUDE.md §0.0). This runs after every build and before `compose up`.
#
# sunday_run_built_image_gate <scan_json> <max_critical> <image>...
#   Each <image> is the tag the build just wrote. It is resolved to its IMAGE
#   ID with no fallback (a missing built image is a failure, never a reason to
#   scan an older tag) and trivy is pointed at that ID, which cannot move under
#   it. The report must name the same ID in Metadata.ImageID, or it is not a
#   scan of this image. Same accepted-risk register as phase_scan. Threshold:
#   <max_critical> when given, else 0 — any unaccepted CRITICAL stops the
#   deploy. Any errored scan, absent scanner or missing image also fails, in
#   dev and prod alike. Writes scan_json with each image's ID; returns 0 only
#   on PASS. Never calls die: the caller must roll back first.
sunday_run_built_image_gate() {
  local scan_json="$1" max_critical="${2:-}"
  shift 2
  local limit="${max_critical:-0}" img id out crit high reported ids split new_ids pre_ids n_new
  local scanned=0 failed=0 total_crit=0 total_new=0 first=1 body=""
  local baseline="${SUNDAY_SCAN_BASELINE:-}"

  _sunday_load_ignore_register
  if ! sunday_ensure_trivy; then
    err "post-build scan: no trivy (and none provisionable via nix) — the images about to be deployed cannot be scanned"
    printf '{\n  "phase": "post-build",\n  "scanner": "absent",\n  "scanned": 0,\n  "failed": %s,\n  "images": {}\n}\n' "$#" > "$scan_json"
    return 1
  fi
  _sunday_refresh_db_logged

  for img in "$@"; do
    id="$(docker image inspect --format '{{.Id}}' "$img" 2>/dev/null | head -1 || true)"
    case "$id" in
      sha256:*) ;;
      *) err "post-build scan: built image $img does not exist — cannot scan what would be deployed"
         failed=$((failed + 1)); continue ;;
    esac
    if ! out="$(_sunday_trivy_json "$id")"; then
      failed=$((failed + 1))
      continue
    fi
    reported="$(printf '%s' "$out" | grep -oE '"ImageID": *"[^"]*"' | head -1 | sed -E 's/.*"([^"]*)"$/\1/' || true)"
    if [ "$reported" != "$id" ]; then
      err "post-build scan: trivy reported on '${reported:-nothing}', not on $img ($id) — not a scan of this image"
      failed=$((failed + 1))
      continue
    fi
    crit="$(_sunday_count_severity CRITICAL "$out")"
    high="$(_sunday_count_severity HIGH "$out")"
    ids="$(_sunday_critical_ids "$out")"
    # Owner decision 2026-12-15: only a CRITICAL the replaced image did not
    # already have can stop the deploy. One that is already running (no fix
    # anywhere yet) is not made worse by deploying — refusing would only hold
    # back every other fix in the build. It is reported, and sent to the owner.
    split="$(_sunday_split_criticals "${baseline:-/nonexistent}" "$img" "$ids")"
    new_ids="$(printf '%s\n' "$split" | sed -n 1p)"
    pre_ids="$(printf '%s\n' "$split" | sed -n 2p)"
    n_new="$(printf '%s' "$new_ids" | { grep -o '"[^"]*"' || true; } | wc -l | tr -d ' ')"
    # A count without IDs (unparsable report) stays strict.
    if [ "$crit" -gt 0 ] && [ "$ids" = "[]" ]; then n_new="$crit"; fi
    total_crit=$((total_crit + crit))
    total_new=$((total_new + n_new))
    scanned=$((scanned + 1))
    if [ "$first" -eq 1 ]; then first=0; else body="${body},"$'\n'; fi
    body="${body}    \"${img}\": {\"image_id\": \"${id}\", \"critical\": ${crit}, \"high\": ${high}, \"new_critical_ids\": ${new_ids:-[]}, \"preexisting_critical_ids\": ${pre_ids:-[]}}"
    log "post-build scan: $img ($id) -> ${crit} CRITICAL / ${high} HIGH (new vs running image: ${n_new})"
    [ "${pre_ids:-[]}" = "[]" ] || warn "post-build scan: $img keeps CRITICAL ${pre_ids} — already in the running image, not introduced by this build; reported, not blocking"
    [ "${new_ids:-[]}" = "[]" ] || [ "$n_new" -eq 0 ] || warn "post-build scan: $img adds CRITICAL ${new_ids}"
  done
  printf '{\n  "phase": "post-build",\n  "scanner": "trivy",\n  "scanned": %s,\n  "failed": %s,\n  "max_critical": %s,\n  "new_critical": %s,\n  "images": {\n%s\n  }\n}\n' \
    "$scanned" "$failed" "$limit" "$total_new" "$body" > "$scan_json"
  log "post-build scan: wrote $scan_json (CRITICAL: ${total_crit}, new vs running images: ${total_new}, scanned: ${scanned}, FAILED: ${failed})"

  if [ "$failed" -gt 0 ] || [ "$scanned" -eq 0 ]; then
    err "post-build scan: FAILED — ${failed} of $# built image(s) were not scanned; refusing to deploy them"
    return 1
  fi
  if [ "$total_new" -gt "$limit" ]; then
    err "post-build scan: FAILED — ${total_new} unaccepted CRITICAL finding(s) new in the built images (allowed: ${limit}); refusing to deploy them"
    return 1
  fi
  log "post-build scan: PASS (${scanned} built image(s) scanned by ID)"
}

# ── Rollback anchors (2026-12-01) ────────────────────────────────────────────
# Baseline re-tagged agentshroud-rollback/<container>:<today> every run, so tags
# piled up, and attempt 4 on 12-01 overwrote the anchor with images attempt 3
# had deployed but that never passed the prod gate. Exactly two sets are kept:
# today's, and the last promoted one. No date is assumed to exist.

# sunday_rollback_keep_date <dev|prod> <handoff_dir>
#   prod: the newest "promoted_on" across prod-promoted-*.json. dev: the date of
#   the newest dev-result-*.json whose status is PASS. Prints nothing if none.
sunday_rollback_keep_date() {
  local env="$1" dir="$2" f d best=""
  if [ "$env" = prod ]; then
    for f in "$dir"/prod-promoted-*.json; do
      [ -f "$f" ] || continue
      d="$(_sunday_json_field "$f" promoted_on)"
      case "$d" in [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;; *) continue ;; esac
      [[ "$d" > "$best" ]] && best="$d"
    done
  else
    for f in "$dir"/dev-result-*.json; do
      [ -f "$f" ] || continue
      [ "$(_sunday_json_field "$f" status)" = PASS ] || continue
      d="$(_sunday_json_field "$f" date)"
      case "$d" in [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;; *) continue ;; esac
      [[ "$d" > "$best" ]] && best="$d"
    done
  fi
  [ -z "$best" ] || printf '%s\n' "$best"
  return 0
}

# sunday_prune_rollback_anchors <today> [keep_date]
#   Untag every agentshroud-rollback/* tag except <today> and [keep_date].
#   `docker rmi` without -f only removes the tag; an image still in use refuses.
sunday_prune_rollback_anchors() {
  local today="$1" keep="${2:-}" ref tag removed=0 refused=0
  while IFS= read -r ref; do
    case "$ref" in agentshroud-rollback/*:*) ;; *) continue ;; esac
    tag="${ref##*:}"
    [ "$tag" = "$today" ] && continue
    [ -n "$keep" ] && [ "$tag" = "$keep" ] && continue
    if docker rmi "$ref" >/dev/null 2>&1; then
      removed=$((removed + 1))
    else
      refused=$((refused + 1))
      warn "baseline: could not remove old rollback anchor $ref"
    fi
  done <<<"$(docker images --format '{{.Repository}}:{{.Tag}}' 2>/dev/null || true)"
  log "baseline: rollback anchors kept: ${today}${keep:+ and ${keep} (last promoted)}; removed ${removed} other tag(s), ${refused} refused"
}

# sunday_anchor_action <anchor_id|''> <running_id> <gate_passed_file> <container>
#   tag  — no anchor for today yet, or the running image passed the gate today
#   same — today's anchor already is the running image
#   keep — the running image differs from today's anchor and never passed the
#          gate: an earlier attempt deployed it; keep the anchor it replaced.
sunday_anchor_action() {
  local anchor="$1" running="$2" passed="$3" c="$4"
  if [ -z "$anchor" ]; then echo tag; return 0; fi
  if [ "$anchor" = "$running" ]; then echo same; return 0; fi
  if [ -f "$passed" ] && grep -qxF "$c $running" "$passed"; then echo tag; return 0; fi
  echo keep
}

# sunday_record_gate_passed <file> <container>...
#   Record "<container> <image_id>" for each running container. Written only
#   after a run passed every gate, so a later attempt today may re-anchor them.
sunday_record_gate_passed() {
  local f="$1" c id
  shift
  : > "$f" || return 1
  for c in "$@"; do
    id="$(docker inspect --format '{{.Image}}' "$c" 2>/dev/null | head -1 || true)"
    [ -z "$id" ] || printf '%s %s\n' "$c" "$id" >> "$f"
  done
  return 0
}

# ── Build headroom, estimated up front (2026-12-01) ──────────────────────────
# Attempt 4 failed the per-build 25GiB guard 105 minutes in, before openclaw.
# sunday_build_space_needed_gb <margin_gb> <default_gb> <svc=image>...
#   GiB the builds need: per service, SUNDAY_BUILD_ESTIMATE_GB_<SVC> when set
#   (upper-cased, '-' as '_'), else the current size of its image, else
#   <default_gb>; summed, rounded up, plus <margin_gb>.
# _sunday_human_bytes <size> — bytes for docker's human size ("2.78GB",
#   "268MB", "4.1kB", "12B"; decimal units, as docker prints them), or nothing.
_sunday_human_bytes() {
  printf '%s' "${1:-}" | awk '
    match($0, /^[0-9]+(\.[0-9]+)?/) {
      n = substr($0, 1, RLENGTH); u = substr($0, RLENGTH + 1)
      m = (u == "B") ? 1 : (u == "kB") ? 1e3 : (u == "MB") ? 1e6 : (u == "GB") ? 1e9 : (u == "TB") ? 1e12 : 0
      if (m) printf "%.0f", n * m
    }'
}

sunday_build_space_needed_gb() {
  local margin="$1" dflt="$2" pair svc img var est bytes total=0 gib=1073741824
  shift 2
  for pair in "$@"; do
    svc="${pair%%=*}"; img="${pair#*=}"
    var="SUNDAY_BUILD_ESTIMATE_GB_$(printf '%s' "$svc" | tr 'a-z-' 'A-Z_' | tr -cd 'A-Z0-9_')"
    est="${!var:-}"
    if [[ "$est" =~ ^[0-9]+$ ]]; then
      total=$((total + est * gib)); continue
    fi
    # Size on disk, as `docker image ls` / `docker system df` report it. With
    # the containerd image store `image inspect .Size` is the COMPRESSED size
    # (gateway 0.69GB vs 2.78GB on disk), which made the 2026-12-29 estimate
    # 15GiB for builds that needed far more (SCRUM-842). inspect stays as the
    # fallback when ls gives no parsable size.
    bytes="$(_sunday_human_bytes "$(docker image ls --format '{{.Size}}' "$img" 2>/dev/null | head -1 || true)")"
    [[ "$bytes" =~ ^[0-9]+$ ]] \
      || bytes="$(docker image inspect --format '{{.Size}}' "$img" 2>/dev/null | head -1 || true)"
    if [[ "$bytes" =~ ^[0-9]+$ ]]; then
      total=$((total + bytes))
    else
      total=$((total + dflt * gib))
    fi
  done
  echo $(( (total + gib - 1) / gib + margin ))
}

# ── Docker reachability before a rollback (2026-12-01) ──────────────────────
# sunday_wait_docker [budget_s] — 0 once `docker version` answers, polling with
#   doubling backoff (SUNDAY_DOCKER_BACKOFF, default 5s, capped at 60s) for up
#   to budget seconds (SUNDAY_ROLLBACK_DOCKER_WAIT, default 300). The sleep is
#   SUNDAY_SLEEP_CMD so tests need not wait.
sunday_wait_docker() {
  local budget="${1:-${SUNDAY_ROLLBACK_DOCKER_WAIT:-300}}" delay="${SUNDAY_DOCKER_BACKOFF:-5}" waited=0
  while :; do
    sunday_timeout 20 docker version >/dev/null 2>&1 && return 0
    [ "$waited" -ge "$budget" ] && return 1
    warn "restore: docker not answering — retrying in ${delay}s (${waited}s/${budget}s)"
    ${SUNDAY_SLEEP_CMD:-sleep} "$delay"
    waited=$((waited + delay))
    delay=$((delay * 2)); [ "$delay" -le 60 ] || delay=60
  done
}

# ── Handoff truth (CLAUDE.md §0.0) ───────────────────────────────────────────
# sunday_handoff_status <requested> <images_scanned> <scans_failed>
#   Echo the status the dev->prod handoff may honestly publish. Dev only WARNS
#   on scan failure (owner policy 2026-09-25), so a full run whose scanner never
#   produced a finding still reached `write_handoff PASS`: on 2026-10-11 the
#   handoff read status PASS with images_scanned:0, scans_failed:3. A PASS needs
#   at least one image scanned and none failed; anything else — including
#   "null" (no scan artefact at all) — is SCAN_INCOMPLETE. Non-PASS statuses
#   pass through unchanged.
sunday_handoff_status() {
  local requested="$1" scanned="${2:-null}" failed="${3:-null}"
  if [ "$requested" != "PASS" ]; then
    printf '%s\n' "$requested"
    return 0
  fi
  case "$scanned" in ''|*[!0-9]*) printf 'SCAN_INCOMPLETE\n'; return 0 ;; esac
  case "$failed"  in ''|*[!0-9]*) printf 'SCAN_INCOMPLETE\n'; return 0 ;; esac
  if [ "$scanned" -eq 0 ] || [ "$failed" -ne 0 ]; then
    printf 'SCAN_INCOMPLETE\n'
    return 0
  fi
  printf 'PASS\n'
}

# ── Dev→prod handoff window (2026-11-01) ─────────────────────────────────────
# The gate used to accept only dev-result-<TODAY>.json while prod's job fires
# once, Sunday 06:00. Dev's PASS landed at 04:13–15:50 or the next morning (see
# /Users/Shared/agentshroud-sunday mtimes), so the two never lined up and the
# week was lost whenever dev ran late. The date check existed to stop a STALE
# PASS unlocking prod; what actually makes a PASS safe to promote is that prod
# would build exactly the versions dev tested. So: the newest dev result inside
# a short window governs, its own "date" must match its filename, it must be
# PASS, and (when a versions.env is given) every pin dev recorded must equal
# prod's — a pin dev never tested still cannot ship.
SUNDAY_HANDOFF_ACCEPTED=""

# _sunday_date_minus <YYYY-MM-DD> <n>  — portable (BSD date, then GNU date).
_sunday_date_minus() {
  # BSD date stops parsing options at the first operand, so -v and the +format
  # must precede the date string (the other order silently prints "now").
  date -j -v-"$2"d -f %F "$1" +%F 2>/dev/null || date -d "$1 -$2 day" +%F 2>/dev/null
}

# _sunday_json_field <file> <key>  — first top-level-ish string value for key.
_sunday_json_field() {
  grep -oE "\"$2\": *\"[^\"]*\"" "$1" 2>/dev/null | head -1 | sed -E 's/.*"([^"]*)"$/\1/'
}

# sunday_handoff_versions_match <handoff.json> <versions.env>
#   0 when every pin in the handoff's "versions" block equals <versions.env>.
#   Prints the differing keys otherwise. A handoff with no versions block
#   proves nothing, so it does not match.
sunday_handoff_versions_match() {
  python3 -I - "$1" "$2" <<'PY'
import json, sys
try:
    h = json.load(open(sys.argv[1])).get("versions")
except Exception as e:
    print("cannot parse handoff: %s" % e); sys.exit(2)
if not isinstance(h, dict) or not h:
    print("handoff has no versions block"); sys.exit(2)
cur = {}
for line in open(sys.argv[2]):
    line = line.strip()
    if not line or line.startswith("#") or "=" not in line:
        continue
    k, v = line.split("=", 1)
    cur[k] = v.strip().strip('"')
bad = [k for k, v in h.items() if cur.get(k) != str(v)]
if bad:
    print("pins differ from what dev passed: " + ", ".join(
        "%s (dev=%s prod=%s)" % (k, h[k], cur.get(k)) for k in bad))
    sys.exit(1)
PY
}

# sunday_dev_handoff_gate <handoff_dir> <today> [versions.env]
#   Return 0 only when the NEWEST dev-result-<D>.json in [today-N, today]
#   (N = SUNDAY_HANDOFF_MAX_AGE_DAYS, default 6) is a PASS whose own "date"
#   equals <D>, and — when [versions.env] is given — whose recorded pins equal
#   it. The newest file governs: a later FAIL after an earlier PASS refuses.
#   Sets SUNDAY_HANDOFF_ACCEPTED=<D> on success. Prints the reason on refusal.
sunday_dev_handoff_gate() {
  local dir="$1" today="$2" versions_env="${3:-}"
  local max="${SUNDAY_HANDOFF_MAX_AGE_DAYS:-6}" n d f date status why
  SUNDAY_HANDOFF_ACCEPTED=""
  for ((n = 0; n <= max; n++)); do
    d="$(_sunday_date_minus "$today" "$n")"
    if [ -z "$d" ]; then
      printf 'dev handoff: cannot compute the %s-day window from %s\n' "$max" "$today" >&2
      return 1
    fi
    f="${dir}/dev-result-${d}.json"
    [ -f "$f" ] || continue
    date="$(_sunday_json_field "$f" date)"
    status="$(_sunday_json_field "$f" status)"
    if [ "$date" != "$d" ]; then
      printf 'dev handoff: %s is dated "%s", not %s — stale or copied, refusing\n' "$f" "$date" "$d" >&2
      return 1
    fi
    if [ "$status" != "PASS" ]; then
      printf 'dev handoff: newest result %s has status "%s", not PASS — refusing\n' "$f" "$status" >&2
      return 1
    fi
    if [ -n "$versions_env" ]; then
      if ! why="$(sunday_handoff_versions_match "$f" "$versions_env")"; then
        printf 'dev handoff: %s — %s — refusing (prod applies only what dev passed)\n' "$f" "$why" >&2
        return 1
      fi
    fi
    SUNDAY_HANDOFF_ACCEPTED="$d"
    return 0
  done
  printf 'dev handoff: no dev-result-*.json from %s back %s day(s) — dev has not passed in the window\n' "$today" "$max" >&2
  return 1
}

# sunday_catchup_pending <handoff_dir> <today>
#   Prod's cheap daily check. Prints <D> and returns 0 when the newest dev
#   result in the window is a PASS that dev also MERGED (dev-merge-commit-<D>.txt)
#   and prod has not yet promoted (no prod-promoted-<D>.json). Anything else
#   returns 1 silently: nothing to do today.
sunday_catchup_pending() {
  local dir="$1" today="$2" max="${SUNDAY_HANDOFF_MAX_AGE_DAYS:-6}" n d f
  for ((n = 0; n <= max; n++)); do
    d="$(_sunday_date_minus "$today" "$n")"
    [ -n "$d" ] || return 1
    f="${dir}/dev-result-${d}.json"
    [ -f "$f" ] || continue
    [ "$(_sunday_json_field "$f" date)" = "$d" ] || return 1
    [ "$(_sunday_json_field "$f" status)" = "PASS" ] || return 1
    [ -f "${dir}/dev-merge-commit-${d}.txt" ] || return 1
    [ ! -f "${dir}/prod-promoted-${d}.json" ] || return 1
    printf '%s\n' "$d"
    return 0
  done
  return 1
}

# sunday_mark_promoted <handoff_dir> <dev_handoff_date> <today>
#   Written by prod ONLY after verify passed on the pins that handoff recorded
#   (state, not steps: CLAUDE.md §0.0). It is what stops the daily catch-up
#   re-running a promotion that already happened.
# ── Hold file (SCRUM-896) ────────────────────────────────────────────────────
# 2026-12-31: the run was "held" by leaving its launchd job unloaded; a login
# reloaded every plist in ~/Library/LaunchAgents and prod was promoted two days
# early. A hold is now a file the launcher reads, so no login or reboot undoes it:
#   <handoff-dir>/HOLD-<account>, containing
#     reason=<why, one line>
#     until=YYYY-MM-DD          (the last day held, inclusive)
# Release it by deleting the file. A hold must say why and until when, so a
# forgotten one cannot quietly stop every Sunday after it.
#
# sunday_hold_check <handoff-dir> <account> <today YYYY-MM-DD>
#   Prints one line and returns:
#     0  no hold file (prints nothing)
#     1  held: "HELD until <date>: <reason>"
#     2  invalid: the file lacks a reason or a well-formed until= date
#     3  lapsed: until= is before today; the run goes on, the line says so
sunday_hold_check() {
  local dir="$1" who="$2" today="$3" f reason until
  f="${dir}/HOLD-${who}"
  [ -f "$f" ] || return 0
  reason="$(sed -n 's/^reason=//p' "$f" 2>/dev/null | head -1 | tr -d '"\\' | cut -c1-200)"
  until="$(sed -n 's/^until=//p' "$f" 2>/dev/null | head -1 | tr -d '[:space:]')"
  if ! printf '%s' "$until" | grep -Eqx '[0-9]{4}-[0-9]{2}-[0-9]{2}'; then
    echo "hold file ${f} has no valid until=YYYY-MM-DD line (got '${until}'): fix or delete it"
    return 2
  fi
  if [ -z "$reason" ]; then
    echo "hold file ${f} has no reason= line: fix or delete it"
    return 2
  fi
  if [[ "$until" < "$today" ]]; then
    echo "hold until ${until} lapsed (${reason}); running, delete ${f}"
    return 3
  fi
  echo "HELD until ${until}: ${reason}"
  return 1
}

sunday_mark_promoted() {
  local dir="$1" d="$2" today="$3"
  printf '{\n  "dev_handoff": "%s",\n  "promoted_on": "%s",\n  "note": "Written by sunday-upgrade-apply.sh (prod) after verify passed on the pins in dev-result-%s.json."\n}\n' \
    "$d" "$today" "$d" > "${dir}/prod-promoted-${d}.json" && chmod 664 "${dir}/prod-promoted-${d}.json" 2>/dev/null
}

# sunday_move_aside_untracked_collisions <repo> <ref>
#   Before `git merge --ff-only <ref>`: rename any UNTRACKED file that the merge
#   would add, so git does not abort with "untracked working tree files would be
#   overwritten". The content is kept as <file>.local-<timestamp>. 2026-11-01:
#   prod's own aborted 10-25 report sat untracked at the exact path dev's #555
#   adds, which would have killed the next launcher run at its fast-forward.
sunday_move_aside_untracked_collisions() {
  local repo="$1" ref="$2" f ts moved=0
  ts="$(date +%Y%m%d-%H%M%S)"
  while IFS= read -r f; do
    [ -n "$f" ] && [ -e "$repo/$f" ] || continue
    git -C "$repo" ls-files --error-unmatch -- "$f" >/dev/null 2>&1 && continue
    mv "$repo/$f" "$repo/${f}.local-${ts}" && moved=$((moved + 1)) \
      && printf '[sunday-upgrade] moved untracked %s aside (incoming from %s) -> %s.local-%s\n' "$f" "$ref" "$f" "$ts" >&2
  done < <(git -C "$repo" diff --name-only --diff-filter=A HEAD "$ref" 2>/dev/null)
  return 0
}

# sunday_write_launcher_status <handoff_dir> <today> <stage> <rc> [note]
#   One small JSON per account per day in the shared dir, rewritten at launch
#   and on every exit. "Dev wrote nothing" used to be indistinguishable from
#   "dev never fired"; now the other account can read how far the launcher got.
# It is also the run's machine-readable RESULT FILE (PM order sunday-ready,
# item 8): started, duration_seconds, report and status come from the
# launcher's SUNDAY_RESULT_STARTED / SUNDAY_RESULT_REPORT / FINISH_STATUS. On
# the final write it is copied to last-run-<account>.json beside it, so the PM
# reads one fixed path to see how the latest run ended.
# <final> is 1 only from the launcher's EXIT trap. A record left at final=false
# whose pid is gone means the launcher died without reaching its trap (tmux
# server restart, SIGKILL): sunday_launcher_state reports it as "stale".
sunday_write_launcher_status() {
  local dir="$1" today="$2" stage="$3" rc="$4" note="${5:-}" final="${6:-0}" who f now start dur
  who="$(whoami 2>/dev/null || echo unknown)"
  f="${dir}/launcher-${who}-${today}.json"
  [ -d "$dir" ] && [ -w "$dir" ] || return 0
  [ "$final" = 1 ] && final=true || final=false
  now="$(date +%s)"; start="${SUNDAY_RESULT_STARTED:-}"
  case "$start" in ''|*[!0-9]*) start=""; dur=null ;; *) dur=$((now - start)) ;; esac
  printf '{\n  "account": "%s",\n  "date": "%s",\n  "updated": "%s",\n  "stage": "%s",\n  "exit_code": %s,\n  "pid": %s,\n  "final": %s,\n  "session_id": "%s",\n  "started": "%s",\n  "duration_seconds": %s,\n  "report": "%s",\n  "status": "%s",\n  "note": "%s"\n}\n' \
    "$who" "$today" "$(date '+%Y-%m-%dT%H:%M:%S%z')" "$stage" "$rc" "$$" "$final" "${SUNDAY_SESSION_ID:-}" \
    "$([ -n "$start" ] && date -r "$start" '+%Y-%m-%dT%H:%M:%S%z' 2>/dev/null || { [ -n "$start" ] && date -d "@$start" '+%Y-%m-%dT%H:%M:%S%z' 2>/dev/null; } || true)" \
    "$dur" "$(printf '%s' "${SUNDAY_RESULT_REPORT:-}" | tr -d '"\\')" "$(printf '%s' "${FINISH_STATUS:-}" | tr -d '"\\' | cut -c1-200)" \
    "$(printf '%s' "$note" | tr -d '"\\' | cut -c1-300)" \
    > "$f" 2>/dev/null && chmod 664 "$f" 2>/dev/null
  if [ "$final" = true ]; then
    cp "$f" "${dir}/last-run-${who}.json.tmp" 2>/dev/null \
      && mv -f "${dir}/last-run-${who}.json.tmp" "${dir}/last-run-${who}.json" 2>/dev/null \
      && chmod 664 "${dir}/last-run-${who}.json" 2>/dev/null
  fi
  return 0
}

# ── The run's Claude transcript (2026-12-16) ─────────────────────────────────
# Each run left its transcript in ~/.claude/projects, so `claude-sessions -l`
# filled with finished "Sunday Maintenance Run" rows (17 on dev, 20 on prod).
# The launcher starts claude with a known id (--session-id), records it in the
# launcher JSON, and archives that one transcript on exit, in every outcome.

# sunday_new_session_id — a fresh lowercase UUID v4.
sunday_new_session_id() {
  local id
  id="$(uuidgen 2>/dev/null | tr 'A-F' 'a-f')"
  [ -n "$id" ] || id="$(python3 -c 'import uuid; print(uuid.uuid4())' 2>/dev/null)"
  printf '%s\n' "$id"
}

# sunday_archive_session <claude-home> <session-id>
#   Move projects/<project>/<id>.jsonl and its sibling <id>/ folder to
#   archive/<project>/ — the layout `claude-sessions --archive` uses, so
#   `claude-sessions --restore <id>` brings it back. Prints "archived <project>/<id>",
#   "none" (no transcript, e.g. the run ended before launch), "invalid" (not a
#   UUID) or "failed". Call it only once the session's process has exited.
sunday_archive_session() {
  local home="$1" sid="$2" f proj dest
  if ! printf '%s' "$sid" | grep -Eqx '[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}'; then
    echo invalid; return 0
  fi
  for f in "$home"/projects/*/"$sid".jsonl; do
    [ -f "$f" ] || continue
    proj="$(basename "$(dirname "$f")")"
    dest="$home/archive/$proj"
    if mkdir -p "$dest" && mv "$f" "$dest/"; then
      [ ! -d "${f%.jsonl}" ] || mv "${f%.jsonl}" "$dest/" || { echo failed; return 0; }
      echo "archived $proj/$sid"
    else
      echo failed
    fi
    return 0
  done
  echo none
}

# sunday_launcher_state <launcher-json>
#   The record's stage, or "stale" when it is not final and its launcher pid is
#   no longer running. Records from before the pid field are printed as-is.
sunday_launcher_state() {
  local f="$1" stage pid final
  stage="$(sed -En 's/^  "stage": "(.*)",$/\1/p' "$f" 2>/dev/null | head -1)"
  pid="$(sed -En 's/^  "pid": ([0-9]+),$/\1/p' "$f" 2>/dev/null | head -1)"
  final="$(sed -En 's/^  "final": (true|false),$/\1/p' "$f" 2>/dev/null | head -1)"
  if [ "$final" = false ] && [ -n "$pid" ] && ! kill -0 "$pid" 2>/dev/null; then
    echo stale
  else
    echo "${stage:-unknown}"
  fi
}

# ── How far an apply run has got (2026-12-01) ────────────────────────────────
# The apply writes its current phase into its run lock. "deployed" is written
# the moment compose up succeeds: from then on the NEW stack is serving, and
# stopping the run leaves it live but unverified and unpromoted (attempt 3 on
# 2026-12-01: post-deploy-check 15/15, then the 07:20 cutoff killed it).
SUNDAY_APPLY_PHASES="preflight discover baseline scan apply deployed verify finalize"

# sunday_apply_phase_mark <lockdir> <phase> — record the phase; refuses names
# outside SUNDAY_APPLY_PHASES.
sunday_apply_phase_mark() {
  local lock="$1" phase="$2" p
  for p in $SUNDAY_APPLY_PHASES; do
    if [ "$p" = "$phase" ]; then
      [ -d "$lock" ] || return 1
      printf '%s\n' "$phase" > "$lock/phase.tmp" 2>/dev/null && mv -f "$lock/phase.tmp" "$lock/phase" 2>/dev/null
      return $?
    fi
  done
  return 1
}

# sunday_apply_past_deploy <lockdir> — 0 when a LIVE apply has deployed.
sunday_apply_past_deploy() {
  local lock="$1" pid phase
  pid="$({ head -1 "$lock/pid" 2>/dev/null || true; } | tr -cd '0-9')"
  [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null || return 1
  phase="$(head -1 "$lock/phase" 2>/dev/null || true)"
  case "$phase" in deployed|verify|finalize) return 0 ;; esac
  return 1
}

# sunday_cutoff_action <lockdir> <now-epoch> <grace-until-epoch>
#   What the launcher does when its budget or the wall-clock cutoff is reached:
#   "wait" while a deployed apply is verifying and the grace has not run out,
#   otherwise "stop". An apply still building is stopped at once: the old stack
#   is still serving, which is what the 08:00 directive protects.
sunday_cutoff_action() {
  if sunday_apply_past_deploy "$1" && [ "$2" -lt "$3" ]; then
    echo wait
  else
    echo stop
  fi
}

# ── Wall-clock cutoff and stack restore (owner directive 2026-10-18) ─────────
# "Everything is up and usable by 08:00 ET." The wrapper's 170-minute budget is
# relative to launch, so a late or slow run could still be mid-apply at 08:00.
# These give it an absolute stop and a guaranteed-working stack afterwards.

SUNDAY_REPO="${SUNDAY_REPO:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"

# sunday_run_context <force 0|1> <reason> <start HH:MM>
#   Print the "Run context" section the wrapper appends to the session's
#   mission. The prompt's 08:00 hard window exists so the scheduled run never
#   leaves the owner without a working system in the morning; an owner-started
#   `--force` run AFTER 08:00 is the opposite case — the owner asked for the
#   work now — yet until 2026-11-08 the session was never told it was forced,
#   applied "after 07:30 start no new change" and blocked itself on its first
#   phase (2026-11-01 07:46, and the planned 11-08 retry). Only that case gets
#   `clock window: none`; a forced run before 08:00 keeps the window.
sunday_run_context() {
  local force="$1" reason="$2" start="$3" trigger=scheduled window
  window="clock window: 08:00 (the prompt's hard window applies)"
  if [ "$force" = 1 ]; then
    trigger=on-demand
    case "$start" in
      0[8-9]:[0-5][0-9]|1[0-9]:[0-5][0-9]|2[0-3]:[0-5][0-9])
        window="clock window: none (owner-started on-demand run after 08:00)" ;;
    esac
  fi
  printf '\n\n## Run context (appended by scripts/sunday-upgrade.sh)\n- trigger: %s\n- reason: %s\n- started: %s local\n- %s\n' \
    "$trigger" "$reason" "$start" "$window"
}

# sunday_deadline_epoch <HH:MM|off>
#   Print the epoch of today's HH:MM local, or nothing when the cutoff is off,
#   malformed, or already past (an 11:00 retry is not cut off at 07:20 — it
#   started after the window and the prompt's own 07:00/07:30 rules stop it
#   from touching prod). Computed as now + (deadline - now) in wall-clock
#   seconds, so it needs no GNU/BSD-specific `date` parsing. SUNDAY_NOW
#   ("<epoch> <HH> <MM> <SS>") pins the clock for tests.
sunday_deadline_epoch() {
  local spec="${1:-}" now h m s dh dm wall target
  case "$spec" in
    off|'') return 0 ;;
    [0-2][0-9]:[0-5][0-9]) ;;
    *) warn "cutoff: '$spec' is not HH:MM — wall-clock cutoff NOT armed"; return 0 ;;
  esac
  dh=$((10#${spec%%:*})); dm=$((10#${spec##*:}))
  if [ "$dh" -gt 23 ]; then
    warn "cutoff: '$spec' is not a time of day — wall-clock cutoff NOT armed"
    return 0
  fi
  # shellcheck disable=SC2046,SC2086  # word-splitting the clock fields is the point
  if [ -n "${SUNDAY_NOW:-}" ]; then set -- $SUNDAY_NOW; else set -- $(date '+%s %H %M %S'); fi
  now="$1"; h=$((10#$2)); m=$((10#$3)); s=$((10#$4))
  wall=$((h * 3600 + m * 60 + s))
  target=$((dh * 3600 + dm * 60))
  [ "$target" -gt "$wall" ] || return 0
  printf '%s\n' $((now + target - wall))
}

# sunday_wait_for_dev_signal <handoff_dir> <today> <deadline_epoch|''> [dev_account]
#   Prod's wait for dev-merge-commit-<today>.txt, but only while dev's run for
#   today is actually going. Prints one of:
#     found            the signal exists (or appeared while waiting)
#     dev-not-running  dev has no launcher record today: no run to wait for
#     dev-finished     dev's record is final, or its launcher is gone: it ended
#                      without merging, so the signal is not coming
#     timeout          dev was still running at the deadline
#     no-deadline      no deadline given and no signal (one look, no wait)
#   2026-12-12: the 06:00 catch-up waited 40 minutes for a dev run that never
#   happened that day and lost the promotion to the 07:20 cutoff.
#   Liveness uses `ps -p`, not `kill -0`: prod runs as another account, and
#   kill -0 on dev's pid fails with EPERM, which would read as "dead".
sunday_wait_for_dev_signal() {
  local dir="$1" today="$2" deadline="${3:-}" dev="${4:-agentshroud-bot}"
  local poll="${SUNDAY_WAIT_POLL:-60}" sig rec final pid
  sig="${dir}/dev-merge-commit-${today}.txt"
  rec="${dir}/launcher-${dev}-${today}.json"
  while :; do
    if [ -f "$sig" ]; then echo found; return 0; fi
    if [ -z "$deadline" ]; then echo no-deadline; return 0; fi
    if [ ! -f "$rec" ]; then echo dev-not-running; return 0; fi
    final="$(sed -En 's/^  "final": (true|false),$/\1/p' "$rec" 2>/dev/null | head -1 || true)"
    pid="$(sed -En 's/^  "pid": ([0-9]+),$/\1/p' "$rec" 2>/dev/null | head -1 || true)"
    if [ "$final" = true ] || { [ -n "$pid" ] && ! ps -p "$pid" >/dev/null 2>&1; }; then
      # Dev publishes its merge signal before its record goes final: look again.
      if [ -f "$sig" ]; then echo found; else echo dev-finished; fi
      return 0
    fi
    if [ "$(date +%s)" -ge "$deadline" ]; then echo timeout; return 0; fi
    sleep "$poll"
  done
}

# sunday_stop_apply <lock_dir>
#   Killing the tmux session does not reliably take sunday-upgrade-apply.sh
#   with it (it may be mid `docker compose`), and restoring the stack while an
#   apply is still recreating containers corrupts both. Stop the pid recorded
#   in the apply lock: TERM, up to SUNDAY_STOP_WAIT seconds (default 60), then
#   KILL. A lock with no live pid is left for the next apply to reclaim.
sunday_stop_apply() {
  local lock="$1" pid i
  # `|| true` inside: with no lock (no apply ever ran) head fails, and under the
  # wrapper's pipefail that killed the wrapper itself (2026-11-01).
  pid="$({ head -1 "$lock/pid" 2>/dev/null || true; } | tr -cd '0-9')"
  [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null || return 0
  warn "restore: apply run (pid $pid) still alive after the session ended — stopping it"
  kill -TERM "$pid" 2>/dev/null || true
  i=0
  while kill -0 "$pid" 2>/dev/null && [ "$i" -lt "${SUNDAY_STOP_WAIT:-60}" ]; do
    sleep 1; i=$((i + 1))
  done
  if kill -0 "$pid" 2>/dev/null; then
    warn "restore: apply pid $pid ignored TERM — killing it"
    kill -KILL "$pid" 2>/dev/null || true
  fi
}

# Seams for sunday_restore_stack. Tests redefine them after sourcing.
# The check is the deploy gate's --functional mode: container health plus a
# real request through each service (post-deploy-check.sh F1-F4).
sunday_stack_check() {
  bash "$SUNDAY_REPO/scripts/post-deploy-check.sh" --functional
}
# Dev must never start Hermes with prod's Telegram token (409 conflict, eats
# owner messages): 1 on the dev account (agentshroud-bot), 0 elsewhere. An
# explicit caller value wins. Every path that deploys Hermes uses this.
sunday_hermes_telegram_flag() {
  local tg=0
  [ "${USER:-}" = "agentshroud-bot" ] && tg=1
  echo "${AGENTSHROUD_HERMES_DISABLE_TELEGRAM:-$tg}"
}
# The default stack is `asb up full` on the checkout as it stands. Its own
# post-deploy-check is skipped here because the ladder re-checks with
# --functional right after.
sunday_stack_start() {
  AGENTSHROUD_SKIP_POST_DEPLOY_CHECK=1 \
  AGENTSHROUD_HERMES_DISABLE_TELEGRAM="$(sunday_hermes_telegram_flag)" \
    bash "$SUNDAY_REPO/scripts/asb" up full
}
sunday_stack_rollback() {
  AGENTSHROUD_HERMES_DISABLE_TELEGRAM="$(sunday_hermes_telegram_flag)" bash "$1"
}

# sunday_restore_stack <rollback_script>
#   Leave the stack working: check it; if that fails, start the default stack
#   and check again; if that fails too, run today's rollback anchor (written by
#   sunday-upgrade-apply.sh's baseline phase) and check once more. Prints one
#   of STACK_OK | STACK_RESTARTED | STACK_ROLLED_BACK | STACK_DEGRADED and
#   returns non-zero only for STACK_DEGRADED, which needs a human.
sunday_restore_stack() {
  local rollback="$1"
  if sunday_stack_check >&2; then echo STACK_OK; return 0; fi
  warn "restore: stack check failed — starting the default stack"
  sunday_stack_start >&2 || warn "restore: starting the default stack exited non-zero"
  if sunday_stack_check >&2; then echo STACK_RESTARTED; return 0; fi
  if [ ! -f "$rollback" ]; then
    warn "restore: no rollback anchor at $rollback — stack is DEGRADED, human required"
    echo STACK_DEGRADED
    return 1
  fi
  # 2026-12-01 attempt 4: the rollback hit `docker.sock/_ping: EOF` and the
  # stack was declared DEGRADED at once. A rollback through a dead socket
  # proves nothing about the stack, so wait for Docker first.
  if ! sunday_wait_docker; then
    warn "restore: docker did not answer within ${SUNDAY_ROLLBACK_DOCKER_WAIT:-300}s — rollback NOT attempted; stack is DEGRADED, human required"
    echo STACK_DEGRADED
    return 1
  fi
  warn "restore: stack still failing — rolling back with $rollback"
  sunday_stack_rollback "$rollback" >&2 || warn "restore: rollback script exited non-zero"
  if sunday_stack_check >&2; then echo STACK_ROLLED_BACK; return 0; fi
  warn "restore: stack failing after rollback — DEGRADED, human required"
  echo STACK_DEGRADED
  return 1
}

# ── Direct owner notice (no Hermes) ─────────────────────────────────────────
# The upgrade report reaches the owner through Hermes's 08:30 cron. When the
# run ends DEGRADED, Hermes may be the thing that is down, so the one result
# that needs a human would never arrive. This sends a short notice straight to
# the Bot API from the host, the way docker/scripts/colima-health-check.sh
# does. sendMessage does not poll, so it never conflicts with a running bot.

# Seam: POSTs chat_id/text; reads a curl config line holding the URL (and so
# the token) on stdin — this Mac is shared with prod, and ps shows every
# user's argv. Tests redefine it after sourcing.
sunday_telegram_post() {
  curl -sS --max-time "${SUNDAY_NOTIFY_TIMEOUT:-15}" -K - \
    --data-urlencode "chat_id=$1" --data-urlencode "text=$2"
}

# sunday_notify_direct <token_file> <chat_id> <text>
#   Prints NOTIFY_SENT only when the Bot API answers ok with a message_id;
#   NOTIFY_FAILED (rejected or no answer) and NOTIFY_NO_TOKEN return non-zero.
sunday_notify_direct() {
  local token resp
  token="$(tr -d '[:space:]' < "$1" 2>/dev/null || true)"
  if [ -z "$token" ]; then echo NOTIFY_NO_TOKEN; return 1; fi
  resp="$(printf 'url = "https://api.telegram.org/bot%s/sendMessage"\n' "$token" \
    | sunday_telegram_post "$2" "$3" 2>/dev/null || true)"
  case "$resp" in
    *'"ok":true'*'"message_id"'*) echo NOTIFY_SENT; return 0 ;;
  esac
  echo NOTIFY_FAILED
  return 1
}

# sunday_run_summary <exit_code> <stack_state> <report_staged 0|1> <cut_off 0|1> [finish_status]
#   One plain-text notice for the owner, naming what the exit code means and,
#   when the session reported one, its own summary status (ALL GREEN, PARTIAL,
#   BLOCKED ...) — "complete" alone read as success for a BLOCKED run.
sunday_run_summary() {
  local rc="$1" stack="${2:-}" staged="${3:-0}" cut="${4:-0}" status="${5:-}" what
  case "$rc" in
    0) what="run complete${status:+: ${status}}" ;;
    8) what="session finished ${status:-without a status} (exit 8): no sentinel, next fire retries" ;;
    1) what="FAILED (exit 1): the upgrade session died during boot" ;;
    3) what="FAILED (exit 3): git fetch origin main failed" ;;
    4) what="FAILED (exit 4): checkout not on main, or main diverged" ;;
    5) what="DEFERRED (exit 5): host memory pressure critical, next fire retries" ;;
    6) what="TIMED OUT (exit 6): no sentinel, next fire retries" ;;
    7) what="STACK DEGRADED (exit 7): restart and rollback both failed, human required" ;;
    9) what="BLOCKED (exit 9): ${status:-the session reported BLOCKED}; nothing applied, no sentinel, next fire retries" ;;
    10) what="BLOCKED BY A DIALOG (exit 10): ${status:-a Claude Code prompt} was waiting for input at boot; session killed, next fire retries" ;;
    11) what="PREFLIGHT FAILED (exit 11): ${status:-a need of the run is not met}; nothing started, next fire retries" ;;
    12) what="HELD (exit 12): ${status:-a hold file is in place}; nothing started, delete the hold file to release" ;;
    13) what="HOLD FILE INVALID (exit 13): ${status:-the hold file is malformed}; nothing started, fix or delete it" ;;
    *) what="FAILED (exit ${rc})" ;;
  esac
  printf 'AgentShroud Sunday upgrade %s on %s/%s: %s' \
    "$(date +%F)" "$(hostname -s 2>/dev/null || echo host)" "${USER:-?}" "$what"
  [ -n "$stack" ] && printf '\nStack: %s' "$stack"
  [ "$cut" = 1 ] && printf '\nSession cut off at %s' "${SUNDAY_UPGRADE_DEADLINE:-07:20}"
  [ "$staged" = 1 ] || printf '\nReport not staged for Hermes: see reports/ on the host'
  printf '\n'
}

# sunday_blocking_dialog < pane_text
#   Exit 0 and print the dialog's first line when the screen shows a Claude
#   Code modal waiting for an answer; exit 1 otherwise. Unattended, nobody
#   answers it: on 2026-11-29 all five dev fires sat 170 minutes each on the
#   --add-dir folder-trust dialog. Accepts `tmux capture-pane -p` text or the
#   raw pipe-pane bytes (cursor moves become spaces, other escapes go). A modal
#   is recognised by its footer ("Enter to confirm" / "Esc to cancel", or the
#   multi-select "space to select" / "esc to reject all"), never by question
#   words alone: the session's own mission echo mentions prompts. A working
#   session's own footer says "esc to interrupt", which matches none of them.
#   2026-12-27: prod's 06:00 fire sat 170 minutes on the project-MCP approval
#   dialog, whose lowercase multi-select footer the first two missed (SCRUM-842).
sunday_blocking_dialog() {
  local esc bel text note
  esc="$(printf '\033')"; bel="$(printf '\007')"
  text="$(LC_ALL=C sed -e "s#${esc}\[[0-9]*G# #g" \
      -e "s#${esc}\][^${bel}]*${bel}##g" \
      -e "s#${esc}\[[0-9;?<>=\$]*[ -/]*[@-~]##g" \
      -e "s#${esc}[@-_]##g" | LC_ALL=C tr -d '\r' | LC_ALL=C tr -s ' ')"
  printf '%s\n' "$text" | grep -qE 'Enter to confirm|Esc to cancel|space to select|esc to reject all' || return 1
  note="$(printf '%s\n' "$text" \
    | grep -m1 -iE 'new MCP servers? found|Adding a new directory|Do you trust|trust this folder|Is this a (directory|folder)|Do you want to|Allow ' \
    | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
  [ -n "$note" ] || note="$(printf '%s\n' "$text" | grep -m1 -E 'Enter to confirm|Esc to cancel|space to select|esc to reject all' | sed -e 's/^[[:space:]]*//')"
  printf '%s\n' "$note"
  return 0
}

# sunday_finish_outcome <finish_status>
#   Prints "<launcher_stage> <exit_code> <write_sentinel 0|1>" for the status
#   word the session wrote to session-finished (prompts/sunday-upgrade.md §7).
#   Only reported results end the day. BLOCKED is not one: on 2026-11-29 prod
#   reported "BLOCKED (dev handoff gate)" and the launcher recorded done/exit 0
#   with the sentinel, a false success. A gate that blocked today may open on
#   a later fire (dev's handoff lands late), so BLOCKED stays retryable. An
#   unknown or missing word is never treated as success.
sunday_finish_outcome() {
  case "${1:-}" in
    "ALL GREEN"*|PARTIAL*|"ROLLED BACK"*) echo "done 0 1" ;;
    BLOCKED*) echo "blocked 9 0" ;;
    *) echo "incomplete 8 0" ;;
  esac
}

# sunday_report_path <repo> <date> <account>
#   The run's report file. Dev and prod both wrote reports/upgrade-<date>.md,
#   so prod's run overwrote dev's report in its own tree (2026-11-22/24).
#   The dev account is agentshroud-bot (as in sunday_hermes_telegram_flag).
sunday_report_path() {
  local env=prod
  [ "$3" = "agentshroud-bot" ] && env=dev
  printf '%s/reports/upgrade-%s-%s.md\n' "$1" "$2" "$env"
}

# sunday_publish_dev_merge_signal <repo> <handoff_dir> <date>
#   Copies reports/sunday/<date>/merge-commit.txt to the handoff dir as
#   dev-merge-commit-<date>.txt, prod's start signal, but only when that SHA is
#   on origin/main (the caller fetches first). Done by the launcher after the
#   session, not by the agent: the session is no longer started with --add-dir
#   (its trust dialog hung 2026-11-29), and a missing signal costs prod the
#   week. An existing signal is left alone. Prints what it did.
sunday_publish_dev_merge_signal() {
  local repo="$1" dir="$2" d="$3" sig src sha
  sig="${dir}/dev-merge-commit-${d}.txt"
  src="${repo}/reports/sunday/${d}/merge-commit.txt"
  if [ -f "$sig" ]; then echo "present"; return 0; fi
  if [ ! -s "$src" ]; then echo "absent: no ${src}"; return 1; fi
  sha="$(head -1 "$src" | tr -d ' \r\n')"
  case "$sha" in
    ''|*[!0-9a-f]*) echo "invalid: '${sha}' in ${src}"; return 1 ;;
  esac
  if ! git -C "$repo" merge-base --is-ancestor "$sha" origin/main 2>/dev/null; then
    echo "not-on-main: ${sha}"
    return 1
  fi
  [ -d "$dir" ] && [ -w "$dir" ] || { echo "unwritable: ${dir}"; return 1; }
  printf '%s\n' "$sha" > "${sig}.tmp" && mv "${sig}.tmp" "$sig" || { echo "write-failed: ${sig}"; return 1; }
  chmod 664 "$sig" 2>/dev/null
  echo "published: ${sha}"
}

# sunday_hermes_container — prints the running Hermes container's name, or
# nothing. Hermes is started with `docker run` (run-standalone.sh), so it has
# no compose label; it carries com.agentshroud.role=hermes instead. Same lookup
# as post-deploy-check.sh P3, including its fallback by name for containers
# started before that label existed. Dev is agentshroud-dev-hermes-v2, prod
# agentshroud-hermes-v2.
sunday_hermes_container() {
  local name
  name="$(docker ps --filter 'label=com.agentshroud.role=hermes' --format '{{.Names}}' 2>/dev/null | head -1)"
  [ -n "$name" ] || name="$(docker ps --format '{{.Names}}' 2>/dev/null | grep -E '^agentshroud-(dev-)?hermes' | head -1)"
  printf '%s' "$name"
}

# sunday_live_revs <container...>
#   Prints "<openclaw_rev> <hermes_rev>": the org.opencontainers.image.revision
#   label of the first *openclaw* and first *hermes* container named. A missing
#   container or label prints "-" in its place. Labels are NOT validated here.
sunday_live_revs() {
  local c oc="-" h="-" rev
  for c in "$@"; do
    # A stopped container is not what runs: its label proves nothing.
    rev="$(docker inspect -f '{{.State.Running}} {{index .Config.Labels "org.opencontainers.image.revision"}}' "$c" 2>/dev/null | head -1 || true)"
    case "$rev" in "true "?*) rev="${rev#true }" ;; *) rev="-" ;; esac
    case "$c" in
      *openclaw*) [ "$oc" != "-" ] || oc="$rev" ;;
      *hermes*)   [ "$h" != "-" ]  || h="$rev" ;;
    esac
  done
  printf '%s %s\n' "$oc" "$h"
}

# sunday_build_revision <repo>
#   The commit to stamp into built images as org.opencontainers.image.revision:
#   HEAD, or HEAD-dirty when a tracked file differs from it. graphify-out/ and
#   reports/ are left out of that test, as _dirty_build_files leaves them out of
#   the build gate: no Dockerfile copies either, and the graph refresh CLAUDE.md
#   requires before every prod rebuild left them modified, which labelled clean
#   builds -dirty and made prod's gate refuse them (dev review of #576).
#   scripts/asb uses the same pathspec (T32 checks they agree).
SUNDAY_LABEL_PATHSPEC=(. ':(exclude)graphify-out' ':(exclude)reports')
sunday_build_revision() {
  local sha
  sha="$(git -C "$1" rev-parse HEAD 2>/dev/null)" || { echo unknown; return 0; }
  if git -C "$1" diff --quiet HEAD -- "${SUNDAY_LABEL_PATHSPEC[@]}" 2>/dev/null; then
    echo "$sha"
  else
    echo "${sha}-dirty"
  fi
}

# _sunday_commit <repo> <rev> — the full commit for a label that is a plain
#   7-40 hex sha. Anything else (HEAD, origin/main, HEAD~5, "<sha>-dirty",
#   "unknown", "-") is refused: a revspec like HEAD would make "running" mean
#   "checked out", and -dirty means versions.env at that commit is not what was
#   built. --end-of-options keeps it from ever being read as an option.
_sunday_commit() {
  printf '%s' "$2" | grep -qE '^[0-9a-f]{7,40}$' || return 1
  git -C "$1" rev-parse --verify --quiet --end-of-options "${2}^{commit}" 2>/dev/null
}

# sunday_live_pins <repo> <openclaw_rev> <hermes_rev>
#   Prints, sorted, OPENCLAW_VERSION from docker/versions.env at the commit the
#   running OpenClaw image was built from, and HERMES_VERSION / HERMES_IMAGE at
#   the running Hermes image's commit: what prod RUNS. Prod fast-forwards to
#   main before applying, so main's merge-base is HEAD and comparing the
#   checkout with itself found nothing to upgrade (2026-11-09, dev's 11-08
#   PASS). Returns 1 when either label is not a known plain commit or a pin is
#   missing there.
sunday_live_pins() {
  local repo="$1" oc_sha h_sha oc h
  oc_sha="$(_sunday_commit "$repo" "$2")" || return 1
  h_sha="$(_sunday_commit "$repo" "$3")" || return 1
  oc="$(git -C "$repo" show "${oc_sha}:docker/versions.env" 2>/dev/null | grep -E '^OPENCLAW_VERSION=' || true)"
  h="$(git -C "$repo" show "${h_sha}:docker/versions.env" 2>/dev/null | grep -E '^(HERMES_VERSION|HERMES_IMAGE)=' || true)"
  [ -n "$oc" ] && [ -n "$h" ] || return 1
  printf '%s\n%s\n' "$oc" "$h" | sort
}

# sunday_prod_outcome <before_live> <after_live> <target>
#   Prod's gate, decided on what RUNS after verify, never on what the run did.
#   <target> is the handoff's pins (phase_apply already proved the checkout's
#   versions.env equals them); "latest upstream" does not apply to prod, which
#   only ever ships what dev passed. Prints one word:
#     PROMOTED      after = target, and before was something else
#     ALREADY_LIVE  after = target = before (an earlier run deployed it but died
#                   before marking: mark it now instead of redeploying daily)
#     PROMOTED_FROM_UNKNOWN  after = target, before could not be resolved
#     NOT_LIVE      after != target: the run did not leave the handoff running
#     UNPROVEN      after could not be resolved from the live labels
#   Returns 0 for the first three, 1 otherwise.
sunday_prod_outcome() {
  local before="$1" after="$2" target="$3"
  if [ -z "$after" ]; then echo UNPROVEN; return 1; fi
  if [ -z "$target" ] || [ "$after" != "$target" ]; then echo NOT_LIVE; return 1; fi
  if [ -z "$before" ]; then echo PROMOTED_FROM_UNKNOWN; return 0; fi
  if [ "$before" = "$after" ]; then echo ALREADY_LIVE; return 0; fi
  echo PROMOTED
}

# ── Docker connection leaks ───────────────────────────────────────────────────
# A long-running lazydocker leaks Docker connections. On 2026-12-11 one held
# about 3,200: the gateway image took 1h52m to build instead of 21 minutes and
# the run timed out. lazydocker is only a viewer, so closing it loses nothing.

# True while <pid> runs; a killed process its parent has not collected is gone.
_sunday_pid_running() {
  case "$(ps -o stat= -p "$1" 2>/dev/null)" in '' | *Z*) return 1 ;; esac
}

# sunday_close_leaking_lazydocker [max_sockets] [report]
#   Closes every lazydocker of THIS account holding more than <max_sockets>
#   Unix sockets (a healthy one holds a handful). Never touches the other
#   account's. Prints "CLOSED|FAILED <pid> <sockets>" per leaker, nothing when
#   there is none. With "report" it prints "LEAKING ..." and closes nothing.
sunday_close_leaking_lazydocker() {
  local max="${1:-50}" mode="${2:-close}" pid n waited
  for pid in $(pgrep -u "$(id -u)" -x lazydocker 2>/dev/null || true); do
    n="$(lsof -nP -a -U -p "$pid" 2>/dev/null | tail -n +2 | wc -l | tr -d ' ' || true)"
    [ "${n:-0}" -gt "$max" ] || continue
    if [ "$mode" = report ]; then echo "LEAKING $pid $n"; continue; fi
    kill "$pid" 2>/dev/null || true
    waited=0
    while _sunday_pid_running "$pid" && [ "$waited" -lt "${SUNDAY_LEAK_TERM_WAIT:-10}" ]; do
      sleep 1
      waited=$((waited + 1))
    done
    if _sunday_pid_running "$pid"; then
      kill -9 "$pid" 2>/dev/null || true
      sleep 1
    fi
    if _sunday_pid_running "$pid"; then echo "FAILED $pid $n"; else echo "CLOSED $pid $n"; fi
  done
}

# sunday_docker_conns
#   Prints how many connections dockerd holds, counted inside the Colima VM so
#   it works while the Docker socket itself is jammed. Prints nothing when it
#   cannot be counted.
sunday_docker_conns() {
  command -v colima >/dev/null 2>&1 || return 0
  sunday_timeout 30 colima ssh -- sudo sh -c 'ss -x | grep -c docker.sock' 2>/dev/null | tail -1 | tr -dc '0-9' || true
}

# sunday_timeout <seconds> <cmd...> — `timeout` where coreutils has it, else
# gtimeout, else perl's alarm (stock macOS: GitHub's macOS runners have no
# `timeout`, and the first CI run of the helpers below failed on that).
sunday_timeout() {
  if command -v timeout >/dev/null 2>&1; then
    timeout "$@"
  elif command -v gtimeout >/dev/null 2>&1; then
    gtimeout "$@"
  else
    # perl has no kill-after grace; SIGALRM already ends the process.
    if [ "${1:-}" = "-k" ]; then shift 2; fi
    perl -e 'alarm shift @ARGV; exec @ARGV or exit 127' "$@"
  fi
}

# sunday_prepare_dev_branch <repo> <today> [python] — dev only, before the
# session starts. Owner escalation 2026-12-15: "the unattended upgrade has not
# completed once". Every dev report since 2026-11-22 was PARTIAL with the same
# tail (Fluent Bit, Wazuh, ClamAV, Conduit, base digests "NOT INVENTORIED this
# run") because discovery for everything but the two agents was left to the
# session, which spent its budget on builds first. Here the launcher puts the
# checkout on chore/upgrade-<today> with every bump that needs no judgement
# already committed, one commit per component (so a bump that breaks the build
# is reverted alone), plus every green Dependabot PR merged; the full table
# lands in reports/sunday/<today>/inventory.{json,md}. Prints one word:
#   prepared          new branch, inventory ran
#   reused            a retry fire the same day: branch exists, nothing re-run
#   inventory-failed  branch created, discovery failed (the session reports it)
#   failed            no branch could be made; the checkout is left as it was
sunday_prepare_dev_branch() {
  local repo="$1" today="$2" py="${3:-python3}"
  local branch="chore/upgrade-${today}"
  local out="${repo}/reports/sunday/${today}/inventory.json"
  if git -C "$repo" rev-parse -q --verify "refs/heads/${branch}" >/dev/null 2>&1; then
    if ! git -C "$repo" checkout -q "$branch" >/dev/null 2>&1; then echo failed; return 0; fi
    # A retry must carry what was fixed on main since the first attempt
    # (2026-12-15: the gate fix and an accepted-risk entry landed in between).
    # A conflict leaves the branch as it was.
    if ! git -C "$repo" merge -q --no-edit origin/main >/dev/null 2>&1; then
      git -C "$repo" merge --abort >/dev/null 2>&1 || true
    fi
    echo reused
    return 0
  fi
  if ! git -C "$repo" checkout -q -b "$branch" origin/main >/dev/null 2>&1; then
    echo failed
    return 0
  fi
  mkdir -p "$(dirname "$out")"
  if sunday_timeout 1200 "$py" "${repo}/scripts/discover_upstream_versions.py" \
       --inventory --commit --root "$repo" --out "$out" \
       >"${out%.json}.log" 2>&1; then
    echo prepared
  else
    echo inventory-failed
  fi
}

# sunday_ensure_vm_network <restart-allowed 0|1> — can the Colima VM reach the
# outside world? 2026-12-13 01:12 dev attempt 1 died on exactly this: curl from
# inside the VM returned 000 (TCP timeouts; names still resolved — not DNS) and
# only `colima stop` + `colima start --network-address` brought it back, found
# by hand 30 minutes into the budget. Docker Hub's registry answers 401 to an
# anonymous /v2/ — any HTTP code proves the path works. Prints one word:
#   ok | restarted | down | down-not-restarted
# Prod passes 0: a VM restart there is the owner's call, so it is only reported.
sunday_vm_http_code() {
  sunday_timeout 45 colima ssh -- sh -c \
    'curl -s -o /dev/null -w "%{http_code}" --max-time 20 https://registry-1.docker.io/v2/' \
    2>/dev/null | tr -dc '0-9' || true
}
sunday_ensure_vm_network() {
  local restart="${1:-0}" code
  code="$(sunday_vm_http_code)"
  case "$code" in ''|000) ;; *) echo ok; return 0 ;; esac
  if [ "$restart" != 1 ]; then echo down-not-restarted; return 0; fi
  sunday_timeout 180 colima stop >/dev/null 2>&1 || true
  sunday_timeout 300 colima start --network-address >/dev/null 2>&1 || true
  code="$(sunday_vm_http_code)"
  case "$code" in ''|000) echo down ;; *) echo restarted ;; esac
}
