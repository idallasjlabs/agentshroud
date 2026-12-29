#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# scripts/smoke.d/test-sunday-upgrade-scan.sh — Smoke test for the Sunday
# upgrade scan gate (scripts/lib/sunday-scan.sh, sourced by
# scripts/sunday-upgrade-apply.sh's phase_scan).
#
# Regression coverage for the phantom-tag false-pass bug: docker/versions.env
# is bumped (session judgement) before the corresponding image is rebuilt, so
# the scan phase — which runs BEFORE apply/build — used to look for a tag
# that didn't exist yet, skip every image, and still print "scan: PASS" with
# 0 CRITICAL. That's a fake green, not a real CVE baseline.
#
# Strategy: same as test-container-runtime.sh — source the lib in a subshell
# with a fake PATH containing stub docker/trivy/nix executables, so the gate
# can be exercised end-to-end without a real Docker daemon or scanner, and
# without the top-level script's own PATH-hardening shadowing the doubles.
#
# Tests:
#   T1. Pinned tag not built yet, older tag present -> falls back to the
#       older tag, actually scans it, reports a real PASS (not a skip).
#   T2. Trivy missing but `nix` present -> auto-provisions via
#       `nix shell nixpkgs#trivy` and completes a real scan.
#   T3. Trivy missing, no `nix` on PATH, --max-critical set -> dies (existing
#       no-security-theater gate still enforced).
#   T4. Trivy missing, no `nix` on PATH, --max-critical unset -> warns and
#       marks the scan as skipped/absent, never PASS.
#   T5. No image at all for any target (fresh env) -> skipped, never a fake
#       PASS, and --max-critical still gates it.
#   T6. A partial `--phase scan` run must NOT publish a PASS dev->prod handoff
#       (it proves nothing about apply/verify/soak), and must not clobber an
#       existing one.
#
# NOT covered here, deliberately: the positive case (a full `--phase all` run
# DOES publish a PASS handoff). sunday-upgrade-apply.sh hardens its own PATH to
# /opt/homebrew/bin ahead of everything (line 59, on purpose — a launchd PATH
# without Homebrew broke the 2026-09-06 run), so real docker/compose shadow any
# test double, and a genuine --phase all needs a live stack plus a 120s soak.
# That path is covered by the weekly run itself, not by this smoke test.
#
# Run: bash scripts/smoke.d/test-sunday-upgrade-scan.sh
# Exit 0 = pass. Exit 1 = fail.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$SCRIPT_DIR/../.." && pwd)"
LIB="${REPO}/scripts/lib/sunday-scan.sh"
BASH_BIN="$(command -v bash)"

pass=0
fail=0

check() {
    local name="$1" condition="$2" detail="${3:-}"
    if [[ "$condition" == "true" ]]; then
        echo "  PASS  ${name}"
        pass=$((pass + 1))
    else
        echo "  FAIL  ${name}  ${detail}"
        fail=$((fail + 1))
    fi
}

# Args: <bindir> <script-name> <script-body>
write_fake() {
    local bindir="$1" name="$2" body="$3"
    mkdir -p "$bindir"
    printf '#!/usr/bin/env bash\n%s\n' "$body" > "$bindir/$name"
    chmod +x "$bindir/$name"
}

TMPROOT="$(mktemp -d)"
trap 'rm -rf "$TMPROOT"' EXIT

# Run sunday_run_scan_gate in isolation with a controlled PATH: the fake
# bindir goes first (so it shadows any real docker/trivy/nix), followed by
# bare /usr/bin:/bin for coreutils (grep/head/wc/...) the lib needs — neither
# ships trivy or nix, so this can't accidentally leak a real scanner in.
# Args: <bindir> <scan-json-out> <max-critical> <image>...
run_gate() {
    local bindir="$1" scan_json="$2" max_critical="$3"; shift 3
    # SUNDAY_SCAN_RETRY_SLEEP passes through (default empty -> the lib's own
    # 60s-real-world default) so T7/T8 can override it to 0; env -i otherwise
    # wipes it like everything else, which is the correct isolation for every
    # other test here.
    env -i PATH="$bindir:/usr/bin:/bin" HOME="$HOME" \
        SUNDAY_SCAN_RETRY_SLEEP="${SUNDAY_SCAN_RETRY_SLEEP:-}" \
        SUNDAY_TRIVY_CACHE="${SUNDAY_TRIVY_CACHE:-$TMPROOT/trivy-cache-default}" \
        "$BASH_BIN" -c \
        ". '$LIB'; sunday_run_scan_gate '$scan_json' '$max_critical' \"\$@\"" \
        _ "$@"
}

# ── T1: phantom pinned tag falls back to the currently-present tag ─────────
BIN1="$TMPROOT/t1/bin"
# shellcheck disable=SC2016  # single-quoted stub body: $1/$3/$4 expand inside the fake, not here
write_fake "$BIN1" docker '
case "$1" in
  image)
    # Only the OLD tag (1.6.0) exists locally; the pinned 9.9.9 tag does not.
    case "$3" in *:1.6.0) exit 0 ;; *) exit 1 ;; esac ;;
  images)
    repo="${4:-}"
    printf "%s:1.6.0\n" "$repo" ;;
  *) exit 0 ;;
esac
'
# shellcheck disable=SC2016
write_fake "$BIN1" trivy '
case "$1" in
  --version) echo "Version: 0.0.0-fake" ;;
  image) echo "{\"Results\":[{\"Vulnerabilities\":[{\"Severity\":\"HIGH\"}]}]}" ;;
esac
'
JSON1="$TMPROOT/t1/scan.json"
OUT1="$TMPROOT/t1/stdout.log"; ERR1="$TMPROOT/t1/stderr.log"
set +e
run_gate "$BIN1" "$JSON1" "" "agentshroud-gateway:9.9.9" >"$OUT1" 2>"$ERR1"; rc1=$?
set -e
check "T1: falls back to currently-deployed tag instead of skipping" \
    "$([ "$rc1" -eq 0 ] && grep -q '"agentshroud-gateway:1.6.0"' "$JSON1" && ! grep -q '"scanner": "absent"' "$JSON1" && echo true || echo false)" \
    "rc=$rc1 json=$(cat "$JSON1" 2>/dev/null)"
check "T1: scan.json is valid JSON (regression: log() lines used to leak into it)" \
    "$(python3 -c "import json,sys; json.load(open('$JSON1'))" 2>/dev/null && echo true || echo false)" \
    "json=$(cat "$JSON1" 2>/dev/null)"
check "T1: reports a real PASS, not a phantom skip-all" \
    "$(grep -q 'scan: PASS' "$OUT1" && ! grep -q 'no image existed locally for any scan target' "$OUT1" && echo true || echo false)" \
    "stdout=$(cat "$OUT1")"

# ── T2: trivy missing, nix present -> auto-provision and real scan ─────────
BIN2="$TMPROOT/t2/bin"
# shellcheck disable=SC2016
write_fake "$BIN2" docker '
case "$1" in
  image) case "$3" in *:1.6.0) exit 0 ;; *) exit 1 ;; esac ;;
  images) repo="${4:-}"; printf "%s:1.6.0\n" "$repo" ;;
  *) exit 0 ;;
esac
'
# shellcheck disable=SC2016
write_fake "$BIN2" nix '
# nix shell nixpkgs#trivy --command trivy [args...]
shift 4   # shell nixpkgs#trivy --command trivy
exec "'"$BIN2"'/real-trivy" "$@"
'
# shellcheck disable=SC2016
write_fake "$BIN2" real-trivy '
case "$1" in
  --version) echo "Version: 0.0.0-fake" ;;
  image) echo "{\"Results\":[{\"Vulnerabilities\":[]}]}" ;;
esac
'
JSON2="$TMPROOT/t2/scan.json"
OUT2="$TMPROOT/t2/stdout.log"; ERR2="$TMPROOT/t2/stderr.log"
set +e
run_gate "$BIN2" "$JSON2" "" "agentshroud-gateway:9.9.9" >"$OUT2" 2>"$ERR2"; rc2=$?
set -e
check "T2: auto-provisions trivy via nix and completes a real scan" \
    "$([ "$rc2" -eq 0 ] && grep -q "provisioning via 'nix shell nixpkgs#trivy'" "$ERR2" && grep -q 'scan: PASS' "$OUT2" && echo true || echo false)" \
    "rc=$rc2 stderr=$(cat "$ERR2") stdout=$(cat "$OUT2")"
check "T2: scan.json is valid JSON" \
    "$(python3 -c "import json,sys; json.load(open('$JSON2'))" 2>/dev/null && echo true || echo false)" \
    "json=$(cat "$JSON2" 2>/dev/null)"

# ── T3: trivy missing, no nix, --max-critical set -> dies (no fake pass) ───
BIN3="$TMPROOT/t3/bin"; mkdir -p "$BIN3"
JSON3="$TMPROOT/t3/scan.json"
OUT3="$TMPROOT/t3/stdout.log"; ERR3="$TMPROOT/t3/stderr.log"
set +e
run_gate "$BIN3" "$JSON3" "0" "agentshroud-gateway:9.9.9" >"$OUT3" 2>"$ERR3"; rc3=$?
set -e
check "T3: no scanner + gated -> hard failure, not a pass" \
    "$([ "$rc3" -eq 20 ] && echo true || echo false)" \
    "rc=$rc3 stderr=$(cat "$ERR3")"

# ── T4: trivy missing, no nix, ungated -> warns + marks absent, never PASS ─
BIN4="$TMPROOT/t4/bin"; mkdir -p "$BIN4"
JSON4="$TMPROOT/t4/scan.json"
OUT4="$TMPROOT/t4/stdout.log"; ERR4="$TMPROOT/t4/stderr.log"
set +e
run_gate "$BIN4" "$JSON4" "" "agentshroud-gateway:9.9.9" >"$OUT4" 2>"$ERR4"; rc4=$?
set -e
check "T4: no scanner + ungated -> honest skip, never a fake PASS" \
    "$([ "$rc4" -eq 0 ] && grep -q '"scanner": "absent"' "$JSON4" && ! grep -q 'scan: PASS' "$OUT4" && echo true || echo false)" \
    "rc=$rc4 json=$(cat "$JSON4" 2>/dev/null) stdout=$(cat "$OUT4")"

# ── T5: scanner present but no image anywhere -> honest skip, gate enforced ─
BIN5="$TMPROOT/t5/bin"
# shellcheck disable=SC2016
write_fake "$BIN5" docker '
case "$1" in
  image) exit 1 ;;
  images) exit 0 ;;   # no output at all: nothing to fall back to
  *) exit 0 ;;
esac
'
# shellcheck disable=SC2016
write_fake "$BIN5" trivy 'case "$1" in --version) echo ok ;; esac'
JSON5="$TMPROOT/t5/scan.json"
OUT5="$TMPROOT/t5/stdout.log"; ERR5="$TMPROOT/t5/stderr.log"
set +e
run_gate "$BIN5" "$JSON5" "0" "agentshroud-gateway:9.9.9" >"$OUT5" 2>"$ERR5"; rc5=$?
set -e
check "T5: nothing to scan anywhere + gated -> hard failure, not a phantom pass" \
    "$([ "$rc5" -eq 20 ] && echo true || echo false)" \
    "rc=$rc5 stderr=$(cat "$ERR5")"

# ── T6/T7: dev->prod handoff must reflect what actually ran ──────────────────
# These exercise the REAL sunday-upgrade-apply.sh end to end (not just the
# lib), because the bug was in its phase dispatch: `write_handoff PASS` ran
# unconditionally after whatever subset of phases `--phase` selected, so
# `--phase scan` published a gate asserting apply+verify+soak had passed.
# SUNDAY_HANDOFF_DIR keeps that write inside a tmpdir instead of the real
# /Users/Shared gate that prod reads.
APPLY_SH="${REPO}/scripts/sunday-upgrade-apply.sh"

# Build a self-contained fake repo so the script's REPO/BASH_SOURCE resolution,
# versions.env sourcing, and lib sourcing all work without touching the real tree.
make_fake_repo() {
    local root="$1"
    mkdir -p "$root/scripts/lib" "$root/docker"
    cp "$APPLY_SH" "$root/scripts/sunday-upgrade-apply.sh"
    cp "$REPO/scripts/lib/container-runtime.sh" "$root/scripts/lib/"
    cp "$REPO/scripts/lib/sunday-scan.sh"       "$root/scripts/lib/"
    printf 'AGENTSHROUD_VERSION=9.9.9\nOPENCLAW_VERSION=9.9.9\n' > "$root/docker/versions.env"
    : > "$root/docker/docker-compose.yml"
}

# Fake toolchain: compose resolution + scan targets, no real daemon involved.
make_apply_bin() {
    local bindir="$1"
    # shellcheck disable=SC2016
    write_fake "$bindir" docker '
case "$1" in
  image) case "$3" in *:1.6.0) exit 0 ;; *) exit 1 ;; esac ;;
  images) repo="${4:-}"; printf "%s:1.6.0\n" "$repo" ;;
  inspect) exit 1 ;;
  info) exit 0 ;;
  *) exit 0 ;;
esac
'
    # shellcheck disable=SC2016
    write_fake "$bindir" docker-compose '
for a in "$@"; do
  case "$a" in
    -q) exit 0 ;;
    --services) printf "gateway\nhermes\n"; exit 0 ;;
  esac
done
exit 0
'
    # shellcheck disable=SC2016
    write_fake "$bindir" trivy '
case "$1" in
  --version) echo "Version: 0.0.0-fake" ;;
  image) echo "{\"Results\":[{\"Vulnerabilities\":[]}]}" ;;
esac
'
}

# Args: <case-root> <phase> [pre-existing handoff content]
run_apply() {
    local root="$1" phase="$2"
    local bindir="$root/bin" handoff="$root/handoff"
    mkdir -p "$handoff"
    env -i PATH="$bindir:/usr/bin:/bin" HOME="$HOME" USER="${USER:-tester}" \
        SUNDAY_HANDOFF_DIR="$handoff" \
        SUNDAY_CONTAINERS="gateway" \
        SUNDAY_SCAN_IMAGES="agentshroud-gateway:9.9.9" \
        "$BASH_BIN" "$root/scripts/sunday-upgrade-apply.sh" --env dev --phase "$phase"
}

# T6: partial run must not publish PASS, and must leave an existing file alone.
R6="$TMPROOT/t6"; make_fake_repo "$R6"; make_apply_bin "$R6/bin"
mkdir -p "$R6/handoff"
TODAY="$(date +%F)"
printf '{"status":"SENTINEL"}\n' > "$R6/handoff/dev-result-${TODAY}.json"
set +e
run_apply "$R6" scan >"$R6/stdout.log" 2>"$R6/stderr.log"; rc6=$?
set -e
check "T6: --phase scan does not publish a PASS handoff, nor clobber an existing one" \
    "$([ "$rc6" -eq 0 ] && grep -q 'SENTINEL' "$R6/handoff/dev-result-${TODAY}.json" && echo true || echo false)" \
    "rc=$rc6 handoff=$(cat "$R6/handoff/dev-result-${TODAY}.json" 2>/dev/null) stdout=$(tail -5 "$R6/stdout.log" 2>/dev/null)"

# ── T7: transient trivy failure (DB download hiccup) retries and recovers ──
# 2026-10-04 and 2026-10-11 both saw a real scan get 0/3 images scanned, 3
# failed, from a transient vulnerability-DB-download network blip, with no
# retry -- the handoff then published a stale 0-scanned snapshot for the rest
# of the day. This proves the retry loop added to fix that actually retries
# and actually recovers, not just that the counter file mechanics work.
BIN7="$TMPROOT/t7/bin"
# shellcheck disable=SC2016
write_fake "$BIN7" docker '
case "$1" in
  image) case "$3" in *:1.6.0) exit 0 ;; *) exit 1 ;; esac ;;
  images) repo="${4:-}"; printf "%s:1.6.0\n" "$repo" ;;
  *) exit 0 ;;
esac
'
COUNTER7="$TMPROOT/t7/attempts"
echo 0 > "$COUNTER7"
# shellcheck disable=SC2016
write_fake "$BIN7" trivy '
case "$1" in
  --version) echo "Version: 0.0.0-fake" ;;
  image)
    n="$(cat "'"$COUNTER7"'")"
    n=$((n + 1))
    echo "$n" > "'"$COUNTER7"'"
    if [ "$n" -lt 3 ]; then
      echo "FATAL DB error: context deadline exceeded while downloading vulnerability DB" >&2
      exit 1
    fi
    echo "{\"Results\":[{\"Vulnerabilities\":[{\"Severity\":\"HIGH\"}]}]}"
    ;;
esac
'
JSON7="$TMPROOT/t7/scan.json"
OUT7="$TMPROOT/t7/stdout.log"; ERR7="$TMPROOT/t7/stderr.log"
set +e
SUNDAY_SCAN_RETRY_SLEEP=0 run_gate "$BIN7" "$JSON7" "" "agentshroud-gateway:9.9.9" >"$OUT7" 2>"$ERR7"; rc7=$?
set -e
check "T7: retries a transient trivy failure instead of giving up on attempt 1" \
    "$([ "$(cat "$COUNTER7")" -eq 3 ] && echo true || echo false)" \
    "attempts=$(cat "$COUNTER7") stderr=$(cat "$ERR7")"
check "T7: recovers to a real PASS (not a failed scan) once trivy succeeds" \
    "$([ "$rc7" -eq 0 ] && grep -q 'scan: PASS' "$OUT7" && grep -q '"scanned": 1' "$JSON7" && grep -q '"failed": 0' "$JSON7" && echo true || echo false)" \
    "rc=$rc7 json=$(cat "$JSON7" 2>/dev/null) stdout=$(cat "$OUT7")"

# ── T8: trivy fails all 3 attempts -> honest failure, not a false pass ─────
BIN8="$TMPROOT/t8/bin"
# shellcheck disable=SC2016
write_fake "$BIN8" docker '
case "$1" in
  image) case "$3" in *:1.6.0) exit 0 ;; *) exit 1 ;; esac ;;
  images) repo="${4:-}"; printf "%s:1.6.0\n" "$repo" ;;
  *) exit 0 ;;
esac
'
COUNTER8="$TMPROOT/t8/attempts"
echo 0 > "$COUNTER8"
# shellcheck disable=SC2016
write_fake "$BIN8" trivy '
case "$1" in
  --version) echo "Version: 0.0.0-fake" ;;
  image)
    n="$(cat "'"$COUNTER8"'")"
    n=$((n + 1))
    echo "$n" > "'"$COUNTER8"'"
    echo "FATAL DB error: context deadline exceeded while downloading vulnerability DB" >&2
    exit 1
    ;;
esac
'
JSON8="$TMPROOT/t8/scan.json"
OUT8="$TMPROOT/t8/stdout.log"; ERR8="$TMPROOT/t8/stderr.log"
set +e
SUNDAY_SCAN_RETRY_SLEEP=0 run_gate "$BIN8" "$JSON8" "0" "agentshroud-gateway:9.9.9" >"$OUT8" 2>"$ERR8"; rc8=$?
set -e
check "T8: gives up after exactly 3 attempts, does not retry forever" \
    "$([ "$(cat "$COUNTER8")" -eq 3 ] && echo true || echo false)" \
    "attempts=$(cat "$COUNTER8")"
check "T8: persistent failure + gated -> hard failure, never a false pass" \
    "$([ "$rc8" -eq 20 ] && grep -q '"failed": 1' "$JSON8" && ! grep -q 'scan: PASS' "$OUT8" && echo true || echo false)" \
    "rc=$rc8 json=$(cat "$JSON8" 2>/dev/null) stdout=$(cat "$OUT8")"

# ── T9: a run that scanned nothing must not publish PASS (§0.0) ─────────────
# The exact 2026-10-11 dev handoff: status PASS, upgraded:false,
# images_scanned:0, scans_failed:3. Dev only WARNS on scan failure, so the run
# reached `write_handoff PASS` and prod read a green it had no basis for.
# shellcheck disable=SC2016  # expands in the child shell, by design
handoff_status() {
    env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c \
        '. "$1"; shift; sunday_handoff_status "$@"' _ "$LIB" "$@"
}
check "T9: 2026-10-11 shape (0 scanned, 3 failed) is not PASS" \
    "$([ "$(handoff_status PASS 0 3)" = "SCAN_INCOMPLETE" ] && echo true || echo false)" \
    "got=$(handoff_status PASS 0 3)"
check "T9: some images scanned but one failed is not PASS" \
    "$([ "$(handoff_status PASS 2 1)" = "SCAN_INCOMPLETE" ] && echo true || echo false)" \
    "got=$(handoff_status PASS 2 1)"
check "T9: no scan artefact at all (null counts) is not PASS" \
    "$([ "$(handoff_status PASS null null)" = "SCAN_INCOMPLETE" ] && echo true || echo false)" \
    "got=$(handoff_status PASS null null)"
check "T9: a real scan (3 scanned, 0 failed) stays PASS" \
    "$([ "$(handoff_status PASS 3 0)" = "PASS" ] && echo true || echo false)" \
    "got=$(handoff_status PASS 3 0)"
check "T9: a non-PASS status passes through unchanged" \
    "$([ "$(handoff_status FAIL 0 3)" = "FAIL" ] && echo true || echo false)" \
    "got=$(handoff_status FAIL 0 3)"

# ── T10: prod accepts only TODAY's dev handoff, and only a PASS ─────────────
# A dev-result file from an earlier Sunday (dev-result-2026-10-11.json sat in
# the shared dir with status PASS) must never satisfy a later prod run.
# shellcheck disable=SC2016  # expands in the child shell, by design
dev_gate() {
    env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c \
        '. "$1"; shift; sunday_dev_handoff_gate "$@"' _ "$LIB" "$@"
}
H10="$TMPROOT/t10"; mkdir -p "$H10"
T10_TODAY="2026-10-18"
printf '{\n  "date": "2026-10-11",\n  "status": "PASS"\n}\n' > "$H10/dev-result-2026-10-11.json"
set +e
dev_gate "$H10" "$T10_TODAY" >/dev/null 2>&1; rc10a=$?
set -e
check "T10: only last week's PASS present -> prod is blocked" \
    "$([ "$rc10a" -ne 0 ] && echo true || echo false)" "rc=$rc10a"

printf '{\n  "date": "2026-10-11",\n  "status": "PASS"\n}\n' > "$H10/dev-result-${T10_TODAY}.json"
set +e
dev_gate "$H10" "$T10_TODAY" >/dev/null 2>&1; rc10b=$?
set -e
check "T10: today's filename but a stale date inside -> prod is blocked" \
    "$([ "$rc10b" -ne 0 ] && echo true || echo false)" "rc=$rc10b"

for st in FAIL NOTHING_UPGRADED SCAN_INCOMPLETE; do
    printf '{\n  "date": "%s",\n  "status": "%s"\n}\n' "$T10_TODAY" "$st" > "$H10/dev-result-${T10_TODAY}.json"
    set +e
    dev_gate "$H10" "$T10_TODAY" >/dev/null 2>&1; rc10c=$?
    set -e
    check "T10: today's handoff with status ${st} -> prod is blocked" \
        "$([ "$rc10c" -ne 0 ] && echo true || echo false)" "rc=$rc10c"
done

printf '{\n  "date": "%s",\n  "status": "PASS"\n}\n' "$T10_TODAY" > "$H10/dev-result-${T10_TODAY}.json"
set +e
dev_gate "$H10" "$T10_TODAY" >/dev/null 2>&1; rc10d=$?
set -e
check "T10: today's PASS handoff -> prod may proceed" \
    "$([ "$rc10d" -eq 0 ] && echo true || echo false)" "rc=$rc10d"

# ── T11: the apply script actually calls both gates ─────────────────────────
# T9/T10 prove the functions; these prove the wiring. A positive --phase all
# run needs a live stack and a soak (see the header), so the call sites are
# checked statically: the status gate must sit before the final PASS write,
# the dev gate inside phase_apply before the clean-build gate (pre-mutation),
# and the EXIT trap must not overwrite a deliberate status with FAIL.
main_tail="$(sed -n '/^_prune_build_cache$/,$p' "$APPLY_SH")"
check "T11: main derives the handoff status from the scan before writing PASS" \
    "$(printf '%s\n' "$main_tail" | grep -n 'sunday_handoff_status\|^write_handoff PASS' | head -1 | grep -q sunday_handoff_status && echo true || echo false)"
apply_body="$(awk '/^phase_apply\(\) \{/,/Clean-build gate/' "$APPLY_SH")"
check "T11: phase_apply runs sunday_dev_handoff_gate before any build" \
    "$(printf '%s\n' "$apply_body" | grep -q 'sunday_dev_handoff_gate' && echo true || echo false)"
check "T11: EXIT trap leaves a deliberately written handoff alone" \
    "$(grep -E "^trap '.*HANDOFF_WRITTEN.*write_handoff FAIL" "$APPLY_SH" >/dev/null && echo true || echo false)"

# ── T12: wall-clock cutoff (owner directive 2026-10-18: usable by 08:00) ────
# SUNDAY_NOW="<epoch> <HH> <MM> <SS>" pins the clock. 1000000 at 03:00:00 local
# means the 07:20 deadline is 4h20m later.
# shellcheck disable=SC2016  # expands in the child shell, by design
deadline() {
    env -i PATH="/usr/bin:/bin" SUNDAY_NOW="$1" "$BASH_BIN" -c \
        '. "$1"; shift; sunday_deadline_epoch "$@"' _ "$LIB" "$2" 2>/dev/null
}
check "T12: 03:00 launch, 07:20 deadline -> armed 4h20m out" \
    "$([ "$(deadline '1000000 03 00 00' 07:20)" = "$((1000000 + 4*3600 + 20*60))" ] && echo true || echo false)" \
    "got=$(deadline '1000000 03 00 00' 07:20)"
check "T12: leading zeros parse as decimal (08/09 are not octal)" \
    "$([ "$(deadline '1000000 03 08 09' 07:20)" = "$((1000000 + 4*3600 + 12*60 - 9))" ] && echo true || echo false)" \
    "got=$(deadline '1000000 03 08 09' 07:20)"
check "T12: launch after the deadline (an 11:00 retry) -> not armed" \
    "$([ -z "$(deadline '1000000 11 00 00' 07:20)" ] && echo true || echo false)"
check "T12: 'off' disables the cutoff" \
    "$([ -z "$(deadline '1000000 03 00 00' off)" ] && echo true || echo false)"
check "T12: malformed deadline -> not armed (never a cutoff at a guessed time)" \
    "$([ -z "$(deadline '1000000 03 00 00' 7h20)" ] && [ -z "$(deadline '1000000 03 00 00' 25:00)" ] && echo true || echo false)"

# ── T13: restore ladder — check, then start the default stack, then roll back ─
# The hooks are the lib's seams: each stub records its call and passes or fails
# on the Nth check, so every rung is exercised without a live stack.
H13="$TMPROOT/t13"; mkdir -p "$H13"
# shellcheck disable=SC2016  # expands in the child shell, by design
restore() {
    # $1 = which check attempt first passes (0 = never), $2 = rollback script path
    : > "$H13/calls"
    env -i PATH="/usr/bin:/bin" PASS_ON="$1" CALLS="$H13/calls" "$BASH_BIN" -c '
        . "$1"
        n=0
        sunday_stack_check()    { n=$((n + 1)); echo check >> "$CALLS"; [ "$PASS_ON" -ne 0 ] && [ "$n" -ge "$PASS_ON" ]; }
        sunday_stack_start()    { echo start >> "$CALLS"; }
        sunday_stack_rollback() { echo "rollback $1" >> "$CALLS"; }
        sunday_wait_docker()    { return 0; }   # Docker answering: T46 covers the wait
        sunday_restore_stack "$2"' _ "$LIB" "$2"
}
RB13="$H13/rollback.sh"; printf '#!/bin/sh\n' > "$RB13"
set +e
out13a="$(restore 1 "$RB13" 2>/dev/null)"; rc13a=$?
check "T13: healthy stack -> STACK_OK, nothing restarted or rolled back" \
    "$([ "$rc13a" -eq 0 ] && [ "$out13a" = STACK_OK ] && [ "$(tr '\n' ' ' < "$H13/calls")" = "check " ] && echo true || echo false)" \
    "rc=$rc13a out=$out13a calls=$(tr '\n' ' ' < "$H13/calls")"
out13b="$(restore 2 "$RB13" 2>/dev/null)"; rc13b=$?
check "T13: down stack fixed by starting it -> STACK_RESTARTED, no rollback" \
    "$([ "$rc13b" -eq 0 ] && [ "$out13b" = STACK_RESTARTED ] && [ "$(tr '\n' ' ' < "$H13/calls")" = "check start check " ] && echo true || echo false)" \
    "rc=$rc13b out=$out13b calls=$(tr '\n' ' ' < "$H13/calls")"
out13c="$(restore 3 "$RB13" 2>/dev/null)"; rc13c=$?
check "T13: start does not fix it -> rolls back to the anchor -> STACK_ROLLED_BACK" \
    "$([ "$rc13c" -eq 0 ] && [ "$out13c" = STACK_ROLLED_BACK ] && grep -qx "rollback $RB13" "$H13/calls" && echo true || echo false)" \
    "rc=$rc13c out=$out13c calls=$(tr '\n' ' ' < "$H13/calls")"
out13d="$(restore 0 "$RB13" 2>/dev/null)"; rc13d=$?
check "T13: nothing works -> STACK_DEGRADED and a non-zero exit" \
    "$([ "$rc13d" -ne 0 ] && [ "$out13d" = STACK_DEGRADED ] && echo true || echo false)" \
    "rc=$rc13d out=$out13d"
out13e="$(restore 0 "$H13/missing.sh" 2>/dev/null)"; rc13e=$?
check "T13: no rollback anchor -> STACK_DEGRADED without calling a rollback" \
    "$([ "$rc13e" -ne 0 ] && [ "$out13e" = STACK_DEGRADED ] && ! grep -q rollback "$H13/calls" && echo true || echo false)" \
    "rc=$rc13e out=$out13e calls=$(tr '\n' ' ' < "$H13/calls")"
set -e

# ── T13b: a still-running apply is stopped before the restore touches the stack
L13="$TMPROOT/t13b/apply-running.lock.d"; mkdir -p "$L13"
sleep 300 & SLEEPER=$!
echo "$SLEEPER" > "$L13/pid"
env -i PATH="/usr/bin:/bin" SUNDAY_STOP_WAIT=5 "$BASH_BIN" -c '. "$1"; sunday_stop_apply "$2"' _ "$LIB" "$L13" 2>/dev/null
sleep 1
check "T13b: live apply pid in the lock is stopped" \
    "$(kill -0 "$SLEEPER" 2>/dev/null && echo false || echo true)"
kill "$SLEEPER" 2>/dev/null || true
echo 999999 > "$L13/pid"
set +e
env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_stop_apply "$2"' _ "$LIB" "$L13" >/dev/null 2>&1; rc13b=$?
set -e
check "T13b: stale lock (dead pid) -> no-op, exit 0" "$([ "$rc13b" -eq 0 ] && echo true || echo false)"
# 2026-11-01: a run that never started an apply has no lock at all, and under
# the wrapper's own `set -euo pipefail` the pid lookup's failing `head` killed
# the wrapper right after the session — no restore check, no report staging,
# no return to main, no sentinel. Run it the way the wrapper does.
set +e
env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c 'set -euo pipefail; . "$1"; sunday_stop_apply "$2"; echo survived' \
    _ "$LIB" "$TMPROOT/t13b/no-such-lock.d" >"$TMPROOT/t13b/nolock.out" 2>&1; rc13c=$?
set -e
check "T13b: no lock (apply never ran) under set -euo pipefail -> no-op, wrapper survives" \
    "$([ "$rc13c" -eq 0 ] && grep -q survived "$TMPROOT/t13b/nolock.out" && echo true || echo false)" "rc=$rc13c"

# ── T14: the wrapper and the deploy check are wired to the above ────────────
WRAP_SH="$REPO/scripts/sunday-upgrade.sh"
PDC_SH="$REPO/scripts/post-deploy-check.sh"
check "T14: wrapper sources the Sunday lib" \
    "$(grep -qE '^\. "\$REPO/scripts/lib/sunday-scan.sh"' "$WRAP_SH" && echo true || echo false)"
check "T14: wrapper arms the wall-clock deadline" \
    "$(grep -q 'sunday_deadline_epoch "\${SUNDAY_UPGRADE_DEADLINE:-07:20}"' "$WRAP_SH" && echo true || echo false)"
wait_loop="$(awk '/^while tmux has-session/,/^done$/' "$WRAP_SH")"
check "T14: the wait loop kills the session at the deadline" \
    "$(printf '%s\n' "$wait_loop" | grep -q 'DEADLINE_EPOCH' && printf '%s\n' "$wait_loop" | grep -q 'CUT_OFF=1' && echo true || echo false)"
wrap_tail="$(sed -n '/^done$/,$p' "$WRAP_SH")"
check "T14: restore runs after the session ends and before the report is staged" \
    "$(printf '%s\n' "$wrap_tail" | grep -n 'sunday_restore_stack\|docker cp "\$STAGED"' | head -1 | grep -q sunday_restore_stack && echo true || echo false)"
check "T14: post-deploy-check has a --functional mode" \
    "$(grep -q -- '--functional' "$PDC_SH" && echo true || echo false)"

# ── T15: direct Telegram notice — reaches the owner when Hermes cannot ──────
# The post seam is stubbed: it records its argv and stdin and answers with a
# canned Bot API response, so no request leaves the machine.
H15="$TMPROOT/t15"; mkdir -p "$H15"
printf 'tok-123:SECRET\n' > "$H15/token"
# shellcheck disable=SC2016  # expands in the child shell, by design
notify() {
    # $1 = canned response, $2 = token file
    : > "$H15/argv"; : > "$H15/stdin"
    env -i PATH="/usr/bin:/bin" RESP="$1" H="$H15" "$BASH_BIN" -c '
        . "$1"
        sunday_telegram_post() { printf "%s\n" "$@" > "$H/argv"; cat > "$H/stdin"; printf "%s" "$RESP"; }
        sunday_notify_direct "$2" 42 "hello owner"' _ "$LIB" "$2"
}
set +e
out15a="$(notify '{"ok":true,"result":{"message_id":7}}' "$H15/token" 2>/dev/null)"; rc15a=$?
check "T15: Bot API accepts the message -> NOTIFY_SENT" \
    "$([ "$rc15a" -eq 0 ] && [ "$out15a" = NOTIFY_SENT ] && echo true || echo false)" "rc=$rc15a out=$out15a"
check "T15: token goes over stdin, never argv (ps shows every user's argv)" \
    "$(! grep -q SECRET "$H15/argv" && grep -q 'bottok-123:SECRET/sendMessage' "$H15/stdin" && grep -qx 'hello owner' "$H15/argv" && echo true || echo false)"
check "T15: the real post reads its URL from stdin (curl -K -)" \
    "$(awk '/^sunday_telegram_post\(\) \{/,/^\}/' "$LIB" | grep -q 'curl .*-K -' && echo true || echo false)"
out15b="$(notify '{"ok":false,"error_code":401}' "$H15/token" 2>/dev/null)"; rc15b=$?
check "T15: Bot API rejects it -> NOTIFY_FAILED, non-zero (a failed send is not a sent one)" \
    "$([ "$rc15b" -ne 0 ] && [ "$out15b" = NOTIFY_FAILED ] && echo true || echo false)" "rc=$rc15b out=$out15b"
out15c="$(notify '' "$H15/token" 2>/dev/null)"; rc15c=$?
check "T15: no response (network down) -> NOTIFY_FAILED" \
    "$([ "$rc15c" -ne 0 ] && [ "$out15c" = NOTIFY_FAILED ] && echo true || echo false)" "rc=$rc15c out=$out15c"
out15d="$(notify '{"ok":true,"result":{"message_id":7}}' "$H15/missing" 2>/dev/null)"; rc15d=$?
check "T15: missing token file -> NOTIFY_NO_TOKEN without calling the API" \
    "$([ "$rc15d" -ne 0 ] && [ "$out15d" = NOTIFY_NO_TOKEN ] && [ ! -s "$H15/stdin" ] && echo true || echo false)" "rc=$rc15d out=$out15d"
set -e

# shellcheck disable=SC2016  # expands in the child shell, by design
summary() {
    env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; shift; sunday_run_summary "$@"' _ "$LIB" "$@" 2>/dev/null
}
s15="$(summary 7 STACK_DEGRADED 0 1)"
check "T15: summary names the outcome, the stack state, the cutoff and a missing Hermes report" \
    "$(printf '%s' "$s15" | grep -q 'DEGRADED' && printf '%s' "$s15" | grep -q 'STACK_DEGRADED' \
        && printf '%s' "$s15" | grep -q 'cut off' && printf '%s' "$s15" | grep -qi 'not staged' && echo true || echo false)" "got=$s15"
s15b="$(summary 0 STACK_OK 1 0)"
check "T15: a completed run reads as complete, with no cutoff or missing-report line" \
    "$(printf '%s' "$s15b" | grep -q 'complete' && ! printf '%s' "$s15b" | grep -q 'cut off' \
        && ! printf '%s' "$s15b" | grep -qi 'not staged' && echo true || echo false)" "got=$s15b"
s15c="$(summary 3 '' 0 0)"
check "T15: a preflight failure still says what failed (exit 3: git fetch)" \
    "$(printf '%s' "$s15c" | grep -q 'exit 3' && printf '%s' "$s15c" | grep -q 'fetch' && echo true || echo false)" "got=$s15c"

s15d="$(summary 0 STACK_OK 1 0 'BLOCKED (dev handoff)')"
check "T15: a finished run names the session's own status, not a bare 'complete'" \
    "$(printf '%s' "$s15d" | grep -q 'BLOCKED (dev handoff)' && echo true || echo false)" "got=$s15d"
s15e="$(summary 8 STACK_OK 1 0 'ABORTED (fetch)')"
check "T15: exit 8 (ABORTED finish) says it stays retryable" \
    "$(printf '%s' "$s15e" | grep -q 'exit 8' && printf '%s' "$s15e" | grep -q 'ABORTED (fetch)' && printf '%s' "$s15e" | grep -q 'retries' && echo true || echo false)" "got=$s15e"
check "T15: wrapper passes the finish status to the notice" \
    "$(grep -qE 'msg="\$\(sunday_run_summary .*"\$\{FINISH_STATUS:-\}"\)"' "$WRAP_SH" && grep -q '"\$msg")" || true' "$WRAP_SH" && echo true || echo false)"

check "T15: wrapper sends the notice from an EXIT trap (covers preflight exits too)" \
    "$(grep -qE '^trap _notify_on_exit EXIT' "$WRAP_SH" && echo true || echo false)"

# ── T16: container names come from the running stack, not prod's literals ───
# Dev's containers are agentshroud-dev-*, so prod's hardcoded names meant dev
# never staged its report for Hermes, its rollback skipped Hermes, and P5
# never ran. A fake docker answers the role-label query and the plain listing.
B16="$TMPROOT/t16/bin"
write_fake "$B16" docker '#!/bin/sh
case "$*" in
  *com.agentshroud.role=hermes*) printf "%s" "$LABELLED" ;;
  ps*) printf "%s" "$NAMES" ;;
esac'
# shellcheck disable=SC2016  # expands in the child shell, by design
hermes_name() {
    env -i PATH="$B16:/usr/bin:/bin" LABELLED="$1" NAMES="$2" "$BASH_BIN" -c \
        '. "$1"; sunday_hermes_container' _ "$LIB" 2>/dev/null
}
check "T16: Hermes found by its com.agentshroud.role label" \
    "$([ "$(hermes_name $'agentshroud-dev-hermes-v2\n' '')" = agentshroud-dev-hermes-v2 ] && echo true || echo false)"
check "T16: unlabelled Hermes found by name, dev or prod" \
    "$([ "$(hermes_name '' $'agentshroud-dev-gateway\nagentshroud-dev-hermes-v2\n')" = agentshroud-dev-hermes-v2 ] \
        && [ "$(hermes_name '' $'agentshroud-hermes-v2\n')" = agentshroud-hermes-v2 ] && echo true || echo false)"
check "T16: no Hermes running -> empty, so the wrapper reports it not staged" \
    "$([ -z "$(hermes_name '' $'agentshroud-dev-gateway\n')" ] && echo true || echo false)"
check "T16: wrapper resolves Hermes at staging time, no hardcoded name" \
    "$(! grep -q '^HERMES_CONTAINER="agentshroud-hermes-v2"' "$WRAP_SH" && grep -q 'HERMES_CONTAINER="$(sunday_hermes_container)"' "$WRAP_SH" && echo true || echo false)"
check "T16: rollback script restores the Hermes snapshot under this host's name" \
    "$(! grep -q 'agentshroud-rollback/agentshroud-hermes-v2' "$APPLY_SH" && grep -q 'agentshroud-rollback/${HERMES_C}' "$APPLY_SH" && echo true || echo false)"
check "T16: P5 finds the gateway by compose service label, not prod's name" \
    "$(! grep -q "grep -q '^agentshroud-gateway\$'" "$PDC_SH" && awk '/── P5/,/── P6|── F|Summary/' "$PDC_SH" | grep -q 'com.docker.compose.service=gateway' && echo true || echo false)"
check "T15: the two 'nothing to do' skips do not send a notice" \
    "$(grep -A2 'already running — skipping' "$WRAP_SH" | grep -q 'NOTIFY_ON_EXIT=0' \
        && grep -A2 'run already completed today' "$WRAP_SH" | grep -q 'NOTIFY_ON_EXIT=0' && echo true || echo false)"

# ── T17: the vulnerability DB is refreshed through a container ──────────────
# 2026-10-23 on marvin the host trivy hung downloading its DB (as on 10-04,
# 10-11 and 10-18: scans FAILED 3) while `docker run aquasec/trivy` fetched it
# in 28s. The gate refreshes the DB in a container into the host cache, then
# scans with the host trivy offline. Success is judged by the DB the container
# left behind, never by its exit code.
B17="$TMPROOT/t17/bin"
# shellcheck disable=SC2016  # expands inside the fake, by design
write_fake "$B17" docker '
case "$1" in
  image) exit 0 ;;
  images) printf "agentshroud-gateway:1.7.0\n" ;;
  run)
    echo "$*" >> "$T17_LOG.docker"
    [ "${T17_MODE}" = fail ] && exit 1
    [ "${T17_MODE}" = silent ] && exit 0
    src=""; prev=""
    for a in "$@"; do [ "$prev" = -v ] && src="${a%%:*}"; prev="$a"; done
    now="$(date -u +%Y-%m-%dT%H:%M:%S.000000000Z)"
    case "$*" in
      *--download-java-db-only*) mkdir -p "$src/java-db"; printf "{\"UpdatedAt\":\"%s\"}" "$now" > "$src/java-db/metadata.json" ;;
      *) mkdir -p "$src/db"; printf "{\"Version\":2,\"UpdatedAt\":\"%s\"}" "$now" > "$src/db/metadata.json" ;;
    esac ;;
  *) exit 0 ;;
esac
'
# shellcheck disable=SC2016
write_fake "$B17" trivy '
case "$1" in
  --version) echo "Version: 0.76.1" ;;
  image) echo "$*" >> "$T17_LOG.trivy"; echo "{\"Results\":[]}" ;;
esac
'
t17_run() {
    local mode="$1" dir="$TMPROOT/t17/$1"
    mkdir -p "$dir"
    env -i PATH="$B17:/usr/bin:/bin" HOME="$HOME" T17_MODE="$mode" T17_LOG="$dir/log" \
        SUNDAY_TRIVY_CACHE="$dir/cache" SUNDAY_SCAN_RETRY_SLEEP=0 "$BASH_BIN" -c \
        ". '$LIB'; sunday_run_scan_gate '$dir/scan.json' '' agentshroud-gateway:1.7.0" \
        >"$dir/out" 2>"$dir/err"
}
set +e
t17_run ok; rc17=$?
t17_run fail; rc17b=$?
t17_run silent; rc17c=$?
set -e
D17="$TMPROOT/t17"
check "T17: container refreshes the DB with the host trivy's own version into the host cache" \
    "$([ "$rc17" -eq 0 ] && grep -q "aquasec/trivy:0.76.1" "$D17/ok/log.docker" \
        && grep -q -- "-v $D17/ok/cache:/root/.cache/trivy" "$D17/ok/log.docker" \
        && grep -q -- '--download-db-only' "$D17/ok/log.docker" \
        && grep -q -- '--download-java-db-only' "$D17/ok/log.docker" && echo true || echo false)" \
    "rc=$rc17 docker=$(cat "$D17/ok/log.docker" 2>/dev/null)"
check "T17: after a refresh the host trivy scans offline against that cache" \
    "$(grep -q -- "--cache-dir $D17/ok/cache" "$D17/ok/log.trivy" && grep -q -- '--skip-db-update' "$D17/ok/log.trivy" \
        && grep -q -- '--skip-java-db-update' "$D17/ok/log.trivy" && grep -q 'scan: PASS' "$D17/ok/out" && echo true || echo false)" \
    "trivy=$(cat "$D17/ok/log.trivy" 2>/dev/null)"
check "T17: container refresh fails -> warned, host trivy keeps its own DB download" \
    "$([ "$rc17b" -eq 0 ] && grep -q 'DB refresh through a container failed' "$D17/fail/err" \
        && ! grep -q -- '--skip-db-update' "$D17/fail/log.trivy" && echo true || echo false)" \
    "rc=$rc17b err=$(cat "$D17/fail/err") trivy=$(cat "$D17/fail/log.trivy" 2>/dev/null)"
check "T17: container exits 0 but leaves no fresh DB -> treated as a failure, not a refresh" \
    "$([ "$rc17c" -eq 0 ] && grep -q 'DB refresh through a container failed' "$D17/silent/err" \
        && ! grep -q -- '--skip-db-update' "$D17/silent/log.trivy" && echo true || echo false)" \
    "rc=$rc17c err=$(cat "$D17/silent/err") trivy=$(cat "$D17/silent/log.trivy" 2>/dev/null)"

# ── T18: a trivy that ignores SIGTERM cannot hang the gate ──────────────────
# 2026-10-23 on prod a hung host trivy logged "attempting graceful shutdown" on
# timeout's SIGTERM and kept running until kill -9 three minutes later. Three
# attempts per image behind a TERM-only timeout could hold Sunday past cutoff.
B18="$TMPROOT/t18/bin"
write_fake "$B18" docker 'case "$1" in run) exit 1 ;; images) printf "agentshroud-gateway:1.7.0\n" ;; *) exit 0 ;; esac'
# shellcheck disable=SC2016
write_fake "$B18" trivy '
case "$1" in
  --version) echo "Version: 0.76.1" ;;
  image) trap "" TERM; sleep 60 ;;
esac
'
set +e
t18_start=$(date +%s)
env -i PATH="$B18:/usr/bin:/bin" HOME="$HOME" SUNDAY_TRIVY_CACHE="$TMPROOT/t18/cache" \
    SUNDAY_SCAN_RETRY_SLEEP=0 SUNDAY_TRIVY_TIMEOUT=1 SUNDAY_TRIVY_KILL_AFTER=1 "$BASH_BIN" -c \
    ". '$LIB'; sunday_run_scan_gate '$TMPROOT/t18/scan.json' '' agentshroud-gateway:1.7.0" \
    >"$TMPROOT/t18/out" 2>"$TMPROOT/t18/err"
rc18=$?
t18_secs=$(( $(date +%s) - t18_start ))
set -e
check "T18: a SIGTERM-ignoring trivy is killed, and the scan fails instead of hanging" \
    "$([ "$t18_secs" -lt 30 ] && grep -q 'trivy FAILED for agentshroud-gateway:1.7.0 after 3 attempts (exit 137)' "$TMPROOT/t18/err" \
        && grep -q 'scans FAILED: 1' "$TMPROOT/t18/out" && echo true || echo false)" \
    "rc=$rc18 secs=$t18_secs err=$(tail -5 "$TMPROOT/t18/err")"

# ── T19: verify soaks from SETTLED health, not from `up` ─────────────────────
# 2026-10-25 dev run 6: OpenClaw 2026.10.6's first boot re-seeds its npm volume
# and runs `doctor --fix` (one restart, ~4.5 min to healthy). The soak started
# at `up`, so that one migration restart failed verify and rolled back a good
# upgrade. The soak must start once health has settled; a real crash loop never
# settles and must still fail, as must a restart after it went healthy.
B19="$TMPROOT/t19/bin"
# shellcheck disable=SC2016
write_fake "$B19" docker '
S="$T19_STATE"
[ "$1" = inspect ] || exit 0
fmt="$3"; c="$4"
if [ "$c" != oc ]; then
  case "$fmt" in *RestartCount*) echo 0 ;; *Health*) echo healthy ;; *) echo running ;; esac
  exit 0
fi
n=$(( $(cat "$S/n" 2>/dev/null || echo 0) + 1 )); echo "$n" > "$S/n"
case "$T19_MODE:$fmt" in
  settle:*RestartCount*) [ "$n" -lt 3 ] && echo 2 || echo 3 ;;
  settle:*Health*)       [ "$n" -lt 6 ] && echo starting || echo healthy ;;
  loop:*RestartCount*)   echo "$n" ;;
  loop:*Health*)         echo starting ;;
  late:*RestartCount*)   if [ -f "$S/r" ]; then echo 1; else touch "$S/r"; echo 0; fi ;;
  late:*Health*)         echo healthy ;;
  *)                     echo running ;;
esac
'
sed -n '/^phase_verify() {/,/^}/p' "$APPLY_SH" > "$TMPROOT/t19/verify.sh"
t19_run() {
    local mode="$1" st="$TMPROOT/t19/$1"
    mkdir -p "$st"
    env -i PATH="$B19:/usr/bin:/bin" T19_MODE="$mode" T19_STATE="$st" \
        SUNDAY_VERIFY_SETTLE_SECONDS=20 SUNDAY_VERIFY_POLL_SECONDS=0 "$BASH_BIN" -c "
        log() { echo \"LOG \$*\"; }; err() { echo \"ERR \$*\"; }; warn() { :; }
        _attempt_rollback() { echo ROLLBACK; }; _agent_selfcheck() { return 0; }
        CONTAINERS='gw oc'; SOAK_SECONDS=0
        . '$TMPROOT/t19/verify.sh'; phase_verify" > "$st/out" 2>&1
    echo $?
}
set +e
rc19a=$(t19_run settle); rc19b=$(t19_run loop); rc19c=$(t19_run late)
set -e
check "T19: a first-boot restart BEFORE health settles is not a soak failure" \
    "$([ "$rc19a" = 0 ] && grep -q 'verify: PASS' "$TMPROOT/t19/settle/out" && echo true || echo false)" \
    "rc=$rc19a out=$(tail -4 "$TMPROOT/t19/settle/out")"
check "T19: a crash loop that never settles still fails verify and rolls back" \
    "$([ "$rc19b" = 40 ] && grep -q ROLLBACK "$TMPROOT/t19/loop/out" && echo true || echo false)" \
    "rc=$rc19b out=$(tail -4 "$TMPROOT/t19/loop/out")"
check "T19: a restart AFTER health settled still fails verify" \
    "$([ "$rc19c" = 40 ] && grep -q 'RESTARTED during soak' "$TMPROOT/t19/late/out" && echo true || echo false)" \
    "rc=$rc19c out=$(tail -4 "$TMPROOT/t19/late/out")"

# ── T20: verify runs each agent's own read-only diagnostics ──────────────────
# 2026-10-25: OpenClaw 2026.10.6 stayed "healthy" while its doctor had re-pinned
# agents to openai/gpt-6-astra, a provider openclaw.json never declared. A
# healthcheck cannot see that; the agents' own diagnostics can. Hermes 0.22.5's
# doctor always reports one false ✗ (model.provider 'ollama', which its runtime
# maps to "custom"), so the gate must judge ✗ lines, not doctor's exit code.
T20="$TMPROOT/t20"; B20="$T20/bin"; mkdir -p "$T20"
# shellcheck disable=SC2016
write_fake "$B20" docker '
case "$1" in
  inspect) case "$3" in *RestartCount*) echo 0 ;; *Health*) echo healthy ;; *) echo running ;; esac; exit 0 ;;
  exec) shift; c="$1"; shift ;;
  *) exit 0 ;;
esac
[ "$1" = timeout ] && shift 2
case "$1 $2" in
  "hermes doctor")   cat "$T20_DIR/hdoc"; exit "$(cat "$T20_DIR/hrc")" ;;
  "hermes --version")   echo "Hermes Agent v${T48_HERMES:-0.23.6} (2026.9.24)" ;;
  "openclaw --version") echo "OpenClaw ${T48_OPENCLAW:-2026.12.3} (abc1234)" ;;
  "openclaw config") exit "$(cat "$T20_DIR/vrc")" ;;
  "openclaw health") cat "$T20_DIR/och" ;;
  "node -e")         node -e "$3" "$T20_DIR/oc.json" ;;
esac
'
{ sed -n '/^# ── Agent self-check (read-only)/,/^phase_verify() {/p' "$APPLY_SH" | sed '$d'
  sed -n '/^phase_verify() {/,/^}/p;/^_hermes_container() {/,/^}/p' "$APPLY_SH"; } > "$T20/verify.sh"
HDOC_OK='  ✓ No active security advisories
  ✓ config.yaml found
  ✗ model.provider '"'"'ollama'"'"' is not a recognised provider (known: custom, lmstudio)
  ⚠ No GITHUB_TOKEN'
OC_LOCAL='{"models":{"providers":{"openai-local":{},"ollama":{}}},"agents":{"defaults":{"model":{"primary":"openai-local/m"}},"entries":{"main":{"model":"openai-local/m"},"collaborator":{"model":"openai-local/m"}}}}'
OC_CLOUD='{"models":{"providers":{"ollama":{}}},"agents":{"defaults":{"model":"openai/gpt-6-astra"},"entries":{"main":{"model":"ollama/m"},"collaborator":{"model":{"primary":"openai/gpt-6-astra"}}}}}'
t20_run() {  # <name> <hermes-doctor-output> <hermes-rc> <validate-rc> <health-json> <openclaw.json>
    local d="$T20/$1"; mkdir -p "$d"
    printf '%s\n' "$2" > "$d/hdoc"; echo "$3" > "$d/hrc"; echo "$4" > "$d/vrc"
    printf '%s\n' "$5" > "$d/och"; printf '%s\n' "$6" > "$d/oc.json"
    env -i PATH="$B20:$(dirname "$(command -v node)"):/usr/bin:/bin" T20_DIR="$d" \
        HERMES_VERSION=0.23.6 OPENCLAW_VERSION=2026.12.3 \
        T48_HERMES="${T48_HERMES:-}" T48_OPENCLAW="${T48_OPENCLAW:-}" \
        SUNDAY_VERIFY_SETTLE_SECONDS=0 SUNDAY_VERIFY_POLL_SECONDS=0 "$BASH_BIN" -c "
        log() { echo \"LOG \$*\"; }; err() { echo \"ERR \$*\"; }; warn() { echo \"WARN \$*\"; }
        _attempt_rollback() { echo ROLLBACK; }
        CONTAINERS='gw agentshroud-dev-openclaw agentshroud-dev-hermes-v2'; SOAK_SECONDS=0
        . '$T20/verify.sh'; phase_verify" > "$d/out" 2>&1
    echo $?
}
HOK='{"ok":true,"plugins":{"errors":[]}}'
set +e
rc20a=$(t20_run clean    "$HDOC_OK" 1 0 "$HOK" "$OC_LOCAL")
rc20b=$(t20_run hermesx  "$HDOC_OK
  ✗ state.db schema is newer than this Hermes" 1 0 "$HOK" "$OC_LOCAL")
rc20c=$(t20_run cloudpin "$HDOC_OK" 1 0 "$HOK" "$OC_CLOUD")
rc20d=$(t20_run nodoctor "" 124 0 "$HOK" "$OC_LOCAL")
rc20e=$(t20_run invalid  "$HDOC_OK" 1 1 "$HOK" "$OC_LOCAL")
rc20f=$(t20_run plugerr  "$HDOC_OK" 1 0 '{"ok":true,"plugins":{"errors":[{"id":"telegram"}]}}' "$OC_LOCAL")
set -e
check "T20: clean agents pass; Hermes' known 'ollama' false ✗ is not a failure" \
    "$([ "$rc20a" = 0 ] && grep -q 'verify: PASS' "$T20/clean/out" && ! grep -q ROLLBACK "$T20/clean/out" && echo true || echo false)" \
    "rc=$rc20a out=$(tail -6 "$T20/clean/out")"
check "T20: any other ✗ from hermes doctor fails verify" \
    "$([ "$rc20b" = 40 ] && grep -q 'state.db schema is newer' "$T20/hermesx/out" && echo true || echo false)" \
    "rc=$rc20b out=$(tail -6 "$T20/hermesx/out")"
check "T20: an agent pinned to an undeclared (cloud) provider fails verify" \
    "$([ "$rc20c" = 40 ] && grep -q 'agents.entries.collaborator.model=openai/gpt-6-astra' "$T20/cloudpin/out" \
        && grep -q 'agents.defaults.model=openai/gpt-6-astra' "$T20/cloudpin/out" && echo true || echo false)" \
    "rc=$rc20c out=$(tail -8 "$T20/cloudpin/out")"
check "T20: a hermes doctor that produced nothing (timeout) fails, never passes" \
    "$([ "$rc20d" = 40 ] && grep -q 'hermes doctor produced no results (rc=124)' "$T20/nodoctor/out" && echo true || echo false)" \
    "rc=$rc20d out=$(tail -6 "$T20/nodoctor/out")"
check "T20: openclaw config validate failing fails verify" \
    "$([ "$rc20e" = 40 ] && grep -q 'openclaw config validate rc=1' "$T20/invalid/out" && echo true || echo false)" \
    "rc=$rc20e out=$(tail -6 "$T20/invalid/out")"
check "T20: openclaw health reporting plugin errors fails verify" \
    "$([ "$rc20f" = 40 ] && grep -q 'openclaw health' "$T20/plugerr/out" && echo true || echo false)" \
    "rc=$rc20f out=$(tail -6 "$T20/plugerr/out")"

# ── T21: prod waits for dev's merge signal instead of checking it once ──────
# 2026-11-01: prod fires once at 06:00 and its gate needs
# dev-merge-commit-<date>.txt, which dev writes only after its PR merges. A
# one-shot check at 06:00 loses the week whenever dev is still working.
T21="$TMPROOT/t21"; mkdir -p "$T21"
# 2026-12-12: the wait now runs only while dev's run for today is live
# (sunday_wait_for_dev_signal); a day with no dev run must not wait at all.
# shellcheck disable=SC2016  # expands in the child shell, by design
waitd() {
    env -i PATH="/usr/bin:/bin" SUNDAY_WAIT_POLL=1 "$BASH_BIN" -c \
        '. "$1"; shift; sunday_wait_for_dev_signal "$@"' _ "$LIB" "$@" 2>/dev/null
}
now21="$(date +%s)"
mkdir -p "$T21/present" "$T21/none" "$T21/late"
touch "$T21/present/dev-merge-commit-2026-12-13.txt"
printf '{\n  "pid": %s,\n  "final": false,\n}\n' "$$" > "$T21/late/launcher-agentshroud-bot-2026-12-13.json"
check "T21: signal already there -> found, no wait" \
    "$([ "$(waitd "$T21/present" 2026-12-13 "$((now21 + 30))")" = found ] && echo true || echo false)"
check "T21: no dev run today -> dev-not-running, no wait" \
    "$([ "$(waitd "$T21/none" 2026-12-13 "$((now21 + 30))")" = dev-not-running ] && echo true || echo false)"
check "T21: no deadline armed (launch after it) -> one look, no wait" \
    "$([ "$(waitd "$T21/none" 2026-12-13 '')" = no-deadline ] && echo true || echo false)"
( sleep 2; touch "$T21/late/dev-merge-commit-2026-12-13.txt" ) &
got21="$(waitd "$T21/late" 2026-12-13 "$((now21 + 30))")"
wait
check "T21: signal that lands while dev runs -> found" \
    "$([ "$got21" = found ] && echo true || echo false)" "got=$got21"
pre21="$(awk '/_session_guard "\$SESSION"/{g=NR} /sunday_wait_for_dev_signal "\$HANDOFF_DIR"/{w=NR} /git fetch origin main/{if(!f)f=NR} END{print g, w, f}' "$WRAP_SH")"
check "T21: wrapper waits after the session guard and before fetching main" \
    "$(set -- $pre21; [ -n "${3:-}" ] && [ "$1" -lt "$2" ] && [ "$2" -lt "$3" ] && echo true || echo false)" "lines=$pre21"
check "T21: the wait is armed only by SUNDAY_WAIT_FOR_DEV_UNTIL (prod's plist)" \
    "$(grep -q 'SUNDAY_WAIT_FOR_DEV_UNTIL' "$WRAP_SH" && grep -q '<key>SUNDAY_WAIT_FOR_DEV_UNTIL</key>' "$REPO/scripts/launchd/com.agentshroud.sunday-upgrade.plist" && echo true || echo false)"

# ── T22: a session that finished is closed, not left idle until timeout ─────
# Every run on record ended "TIMED OUT after 170m": the interactive session
# never exits on its own, so the watcher could only kill it at the budget and
# never wrote the sentinel. The session now writes session-finished last.
check "T22: wrapper clears a stale finished file before launching" \
    "$(awk '/rm -f "\$FINISHED_FILE"/{r=NR} /^tmux new-session/{t=NR} END{exit !(r && t && r<t)}' "$WRAP_SH" && echo true || echo false)"
check "T22: the wait loop ends the session when it reports finished" \
    "$(printf '%s\n' "$wait_loop" | grep -q 'FINISHED_FILE' && echo true || echo false)"
# Since 2026-11-30 BLOCKED stays retryable too (exit 9, see T35): only the
# outcome's sentinel flag gates the touch of the done marker.
check "T22: the sentinel is written only after a final outcome" \
    "$(awk '/if \[ "\$_finish_sentinel" != 1 \]/{g=NR} /^touch "\$DONE_MARKER"/{t=NR} END{exit !(g && t && g<t)}' "$WRAP_SH" && echo true || echo false)"

# ── T23: the handoff window (2026-11-01) ────────────────────────────────────
# Prod fires once at 06:00 while dev's PASS lands anywhere from 04:13 to the
# next morning, so "dated today" could never line up. The newest PASS inside a
# 6-day window governs, and prod must still only ever build what dev passed.
# shellcheck disable=SC2016  # expands in the child shell, by design
lib_call() {
    env -i PATH="/usr/bin:/bin:/opt/homebrew/bin" "$BASH_BIN" -c '. "$1"; shift; "$@"; rc=$?; echo "ACCEPTED=${SUNDAY_HANDOFF_ACCEPTED:-}"; exit $rc' _ "$LIB" "$@"
}
H23="$TMPROOT/t23"; mkdir -p "$H23"
T23_TODAY="2026-11-01"
printf 'AGENTSHROUD_VERSION=1.7.0\n# comment\nOPENCLAW_VERSION=2026.10.6\nHERMES_IMAGE=nousresearch/hermes-agent@sha256:abc\n' > "$H23/versions.env"
write_dev_result() { # <dir> <date> <status> <openclaw>
    printf '{\n  "date": "%s",\n  "status": "%s",\n  "versions": {\n    "AGENTSHROUD_VERSION": "1.7.0",\n    "OPENCLAW_VERSION": "%s",\n    "HERMES_IMAGE": "nousresearch/hermes-agent@sha256:abc"\n  }\n}\n' "$2" "$3" "$4" > "$1/dev-result-$2.json"
}
write_dev_result "$H23" 2026-10-30 PASS 2026.10.6
set +e
out23a="$(lib_call sunday_dev_handoff_gate "$H23" "$T23_TODAY" "$H23/versions.env" 2>&1)"; rc23a=$?
set -e
check "T23: a 2-day-old PASS with identical pins unlocks prod" \
    "$([ "$rc23a" -eq 0 ] && printf '%s' "$out23a" | grep -q 'ACCEPTED=2026-10-30' && echo true || echo false)" "rc=$rc23a out=$out23a"

write_dev_result "$H23" 2026-10-30 PASS 2026.10.9
set +e
out23b="$(lib_call sunday_dev_handoff_gate "$H23" "$T23_TODAY" "$H23/versions.env" 2>&1)"; rc23b=$?
set -e
check "T23: a PASS whose pins differ from prod's is refused and names the key" \
    "$([ "$rc23b" -ne 0 ] && printf '%s' "$out23b" | grep -q 'OPENCLAW_VERSION' && echo true || echo false)" "rc=$rc23b out=$out23b"

write_dev_result "$H23" 2026-10-30 PASS 2026.10.6
write_dev_result "$H23" 2026-11-01 FAIL 2026.10.6
set +e
lib_call sunday_dev_handoff_gate "$H23" "$T23_TODAY" "$H23/versions.env" >/dev/null 2>&1; rc23c=$?
set -e
check "T23: a newer FAIL overrides an older PASS" \
    "$([ "$rc23c" -ne 0 ] && echo true || echo false)" "rc=$rc23c"
rm -f "$H23/dev-result-2026-11-01.json"

mv "$H23/dev-result-2026-10-30.json" "$H23/dev-result-2026-10-25.json"
sed -i.bak 's/2026-10-30/2026-10-25/' "$H23/dev-result-2026-10-25.json"; rm -f "$H23/"*.bak
set +e
lib_call sunday_dev_handoff_gate "$H23" "$T23_TODAY" "$H23/versions.env" >/dev/null 2>&1; rc23d=$?
set -e
check "T23: a 7-day-old PASS is outside the window" \
    "$([ "$rc23d" -ne 0 ] && echo true || echo false)" "rc=$rc23d"

printf '{\n  "date": "2026-10-31",\n  "status": "PASS"\n}\n' > "$H23/dev-result-2026-10-31.json"
set +e
lib_call sunday_dev_handoff_gate "$H23" "$T23_TODAY" "$H23/versions.env" >/dev/null 2>&1; rc23e=$?
set -e
check "T23: a PASS with no versions block cannot prove what dev tested -> refused" \
    "$([ "$rc23e" -ne 0 ] && echo true || echo false)" "rc=$rc23e"

# ── T24: prod's daily catch-up check ────────────────────────────────────────
H24="$TMPROOT/t24"; mkdir -p "$H24"
write_dev_result "$H24" 2026-10-31 PASS 2026.10.6
set +e
out24a="$(lib_call sunday_catchup_pending "$H24" "$T23_TODAY" 2>&1)"; rc24a=$?
set -e
check "T24: dev PASS but never merged -> nothing for prod to promote" \
    "$([ "$rc24a" -ne 0 ] && echo true || echo false)" "rc=$rc24a out=$out24a"
echo deadbeef > "$H24/dev-merge-commit-2026-10-31.txt"
set +e
out24b="$(lib_call sunday_catchup_pending "$H24" "$T23_TODAY" 2>&1)"; rc24b=$?
set -e
check "T24: dev PASS + merge commit, prod not yet promoted -> pending, names the date" \
    "$([ "$rc24b" -eq 0 ] && printf '%s' "$out24b" | grep -q '^2026-10-31' && echo true || echo false)" "rc=$rc24b out=$out24b"
lib_call sunday_mark_promoted "$H24" 2026-10-31 "$T23_TODAY" >/dev/null 2>&1
set +e
lib_call sunday_catchup_pending "$H24" "$T23_TODAY" >/dev/null 2>&1; rc24c=$?
set -e
check "T24: after prod marks it promoted the catch-up is a no-op" \
    "$([ "$rc24c" -ne 0 ] && [ -s "$H24/prod-promoted-2026-10-31.json" ] && echo true || echo false)" "rc=$rc24c"

# ── T25: untracked files that a fast-forward would overwrite ────────────────
G25="$TMPROOT/t25"; mkdir -p "$G25" && git -C "$G25" init -q -b main . 2>/dev/null
git -C "$G25" -c user.email=t@t -c user.name=t commit -q --allow-empty -m base
git -C "$G25" checkout -q -b incoming
mkdir -p "$G25/reports"; echo dev > "$G25/reports/upgrade-X.md"; echo dev > "$G25/reports/.upgrade-X.done"
git -C "$G25" add -A; git -C "$G25" -c user.email=t@t -c user.name=t commit -q -m incoming
git -C "$G25" checkout -q main
mkdir -p "$G25/reports"; echo prod-local > "$G25/reports/upgrade-X.md"; echo prod-local > "$G25/reports/.upgrade-X.done"
set +e
git -C "$G25" merge --ff-only incoming >/dev/null 2>&1; rc25a=$?
set -e
check "T25: without the move-aside, git refuses the fast-forward (the bug)" \
    "$([ "$rc25a" -ne 0 ] && echo true || echo false)" "rc=$rc25a"
env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_move_aside_untracked_collisions "$2" incoming' _ "$LIB" "$G25" >/dev/null 2>&1
set +e
git -C "$G25" merge --ff-only incoming >/dev/null 2>&1; rc25b=$?
set -e
check "T25: after the move-aside the fast-forward succeeds and the content is kept" \
    "$([ "$rc25b" -eq 0 ] && [ "$(cat "$G25/reports/upgrade-X.md")" = dev ] && grep -qr prod-local "$G25/reports"/upgrade-X.md.local-* && grep -qr prod-local "$G25/reports"/.upgrade-X.done.local-* && echo true || echo false)" "rc=$rc25b ls=$(ls -A "$G25/reports" | tr '\n' ' ')"

# ── T26: the launcher status heartbeat ──────────────────────────────────────
H26="$TMPROOT/t26"; mkdir -p "$H26"
env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_write_launcher_status "$2" 2026-11-01 branch-guard 4 "on branch \"x\" not main"' _ "$LIB" "$H26" >/dev/null 2>&1
f26="$(ls "$H26"/launcher-*-2026-11-01.json 2>/dev/null | head -1)"
check "T26: heartbeat records stage and exit code, and is valid JSON" \
    "$([ -n "$f26" ] && python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); assert d["stage"]=="branch-guard" and d["exit_code"]==4' "$f26" && echo true || echo false)" "file=$f26"

# ── T27: the wiring (static, like T11) ──────────────────────────────────────
LAUNCHER="${REPO}/scripts/sunday-upgrade.sh"
PLIST="${REPO}/scripts/launchd/com.agentshroud.sunday-upgrade.plist"
check "T27: apply passes prod's versions.env to the handoff gate" \
    "$(grep -q 'sunday_dev_handoff_gate "\$HANDOFF_DIR" "\$TODAY" "\$REPO/docker/versions.env"' "$APPLY_SH" && echo true || echo false)"
check "T27: apply marks the handoff promoted only after a prod run passes" \
    "$(grep -q 'sunday_mark_promoted' "$APPLY_SH" && echo true || echo false)"
check "T27: launcher re-execs itself after a fast-forward that changed it" \
    "$(grep -q 'exec /bin/bash' "$LAUNCHER" && grep -q 'SUNDAY_REEXECED' "$LAUNCHER" && echo true || echo false)"
check "T27: launcher moves colliding untracked files aside before the fast-forward" \
    "$(grep -q 'sunday_move_aside_untracked_collisions' "$LAUNCHER" && echo true || echo false)"
check "T27: launcher writes the heartbeat and does the catch-up check" \
    "$(grep -q 'sunday_write_launcher_status' "$LAUNCHER" && grep -q 'sunday_catchup_pending' "$LAUNCHER" && echo true || echo false)"
check "T27: prod plist fires daily (no Weekday key) so the catch-up can run" \
    "$(! grep -q '<key>Weekday</key>' "$PLIST" && grep -q '<key>Hour</key>' "$PLIST" && echo true || echo false)"

# ── T28: dev Hermes never gets prod's Telegram token (2026-11-08) ─────────
# The apply phase deployed dev Hermes via `asb up hermes` with the flag unset,
# run-standalone.sh defaulted it to 0, and dev Hermes polled prod's bot for the
# whole run (409 conflicts, owner messages lost). One rule, used everywhere.
tg_flag() {  # $1 = USER, $2 = preset value ('' = unset)
    env -i PATH="/usr/bin:/bin" USER="$1" ${2:+AGENTSHROUD_HERMES_DISABLE_TELEGRAM="$2"} \
        "$BASH_BIN" -c '. "$1"; sunday_hermes_telegram_flag' _ "$LIB" 2>/dev/null
}
check "T28: dev account (agentshroud-bot) -> Telegram disabled" \
    "$([ "$(tg_flag agentshroud-bot '')" = 1 ] && echo true || echo false)" "got=$(tg_flag agentshroud-bot '')"
check "T28: any other account (prod) -> Telegram enabled" \
    "$([ "$(tg_flag agentshroud '')" = 0 ] && echo true || echo false)" "got=$(tg_flag agentshroud '')"
check "T28: an explicit caller value is kept" \
    "$([ "$(tg_flag agentshroud-bot 0)" = 0 ] && [ "$(tg_flag agentshroud 1)" = 1 ] && echo true || echo false)"
check "T28: apply exports the flag before any Hermes deploy" \
    "$(grep -q '^export AGENTSHROUD_HERMES_DISABLE_TELEGRAM="\$(sunday_hermes_telegram_flag)"' "$APPLY_SH" && echo true || echo false)"
check "T28: stack start and rollback use the same rule" \
    "$([ "$(grep -c 'AGENTSHROUD_HERMES_DISABLE_TELEGRAM="\$(sunday_hermes_telegram_flag)"' "$LIB")" -ge 2 ] && echo true || echo false)"

# ── T29: hermes doctor self-check budget (2026-11-08) ────────────────────────
# `hermes doctor` takes ~98s on 0.23.0; the 120s default failed attempt 4 of a
# good upgrade. Default 300s; SUNDAY_SELFCHECK_TIMEOUT still overrides.
check "T29: self-check timeout defaults to 300s" \
    "$(grep -q 'tmo="\${SUNDAY_SELFCHECK_TIMEOUT:-300}"' "$APPLY_SH" && echo true || echo false)"

# ── T30: prod is judged on what RUNS (2026-11-09) ───────────────────────────
# Prod fast-forwards to main before applying, so the merge-base "before" was
# HEAD and equalled "after": the 2026.10.6 -> 2026.11.1 promotion of dev's
# 11-08 PASS would have exited 25 (2026.11.2 was out) and never been marked
# promoted. Each running image carries the commit it was built from;
# versions.env at that commit is what prod runs, before AND after verify.
G30="$TMPROOT/t30"; mkdir -p "$G30/docker" && git -C "$G30" init -q -b main . 2>/dev/null
printf 'OPENCLAW_VERSION=2026.10.6\nHERMES_VERSION=0.22.5\nHERMES_IMAGE=nousresearch/hermes-agent@sha256:old\n' > "$G30/docker/versions.env"
git -C "$G30" add -A; git -C "$G30" -c user.email=t@t -c user.name=t commit -q -m old
rev30_old="$(git -C "$G30" rev-parse HEAD)"
printf 'OPENCLAW_VERSION=2026.11.1\nHERMES_VERSION=0.23.0\nHERMES_IMAGE=nousresearch/hermes-agent@sha256:new\n' > "$G30/docker/versions.env"
git -C "$G30" -c user.email=t@t -c user.name=t commit -q -am new
rev30_new="$(git -C "$G30" rev-parse HEAD)"
target30="$(grep -E '^(OPENCLAW_VERSION|HERMES_VERSION|HERMES_IMAGE)=' "$G30/docker/versions.env" | sort)"
# shellcheck disable=SC2016  # expands in the child shell, by design
lib30() { env -i PATH="/usr/bin:/bin:/opt/homebrew/bin" "$BASH_BIN" -c '. "$1"; shift; "$@"' _ "$LIB" "$@" 2>/dev/null; }
set +e
old30="$(lib30 sunday_live_pins "$G30" "$rev30_old" "$(printf '%.10s' "$rev30_old")")"; rc30a=$?
mixed30="$(lib30 sunday_live_pins "$G30" "$rev30_new" "$rev30_old")"
bad30=""
for r in HEAD origin/main 'HEAD~1' "${rev30_old}-dirty" unknown - '' --help deadbeefdeadbeef; do
  lib30 sunday_live_pins "$G30" "$r" "$rev30_old" >/dev/null && bad30="$bad30 [$r]"
done
set -e
check "T30: live pins = versions.env at each running image's revision (short sha too)" \
    "$([ "$rc30a" -eq 0 ] && printf '%s\n' "$old30" | grep -qx 'OPENCLAW_VERSION=2026.10.6' && printf '%s\n' "$old30" | grep -qx 'HERMES_VERSION=0.22.5' && echo true || echo false)" "rc=$rc30a got=$old30"
check "T30: OpenClaw and Hermes pins each come from their own container's revision" \
    "$(printf '%s\n' "$mixed30" | grep -qx 'OPENCLAW_VERSION=2026.11.1' && printf '%s\n' "$mixed30" | grep -qx 'HERMES_VERSION=0.22.5' && echo true || echo false)" "got=$mixed30"
check "T30: labels that are not a plain known commit (HEAD, origin/main, HEAD~1, -dirty, unknown, -, empty, an option, unknown sha) are refused" \
    "$([ -z "$bad30" ] && echo true || echo false)" "accepted:$bad30"

# The labels are read through docker inspect: fake it with the 11-09 state.
BIN30="$TMPROOT/t30bin"
write_fake "$BIN30" docker 'for a; do c="$a"; done; case "$c" in *openclaw*) echo "${FAKE_RUNNING:-true} ${FAKE_OC_REV:-}";; *hermes*) echo "${FAKE_RUNNING:-true} ${FAKE_H_REV:-}";; *) exit 1;; esac'
# shellcheck disable=SC2016
revs30() { env -i PATH="${BIN30}:/usr/bin:/bin" FAKE_OC_REV="$1" FAKE_H_REV="$2" "$BASH_BIN" -c '. "$1"; sunday_live_revs agentshroud-gateway agentshroud-openclaw agentshroud-hermes-v2' _ "$LIB" 2>/dev/null; }
check "T30: sunday_live_revs reads each container's revision label" \
    "$([ "$(revs30 "$rev30_old" abc1234)" = "$rev30_old abc1234" ] && echo true || echo false)" "got=$(revs30 "$rev30_old" abc1234)"
check "T30: a missing label reads as '-' (refused downstream), never as empty-and-shifted" \
    "$([ "$(revs30 '' abc1234)" = "- abc1234" ] && echo true || echo false)" "got=$(revs30 '' abc1234)"
# shellcheck disable=SC2016
stopped30="$(env -i PATH="${BIN30}:/usr/bin:/bin" FAKE_RUNNING=false FAKE_OC_REV="$rev30_new" FAKE_H_REV="$rev30_new" "$BASH_BIN" -c '. "$1"; sunday_live_revs agentshroud-openclaw agentshroud-hermes-v2' _ "$LIB" 2>/dev/null)"
check "T30: a stopped container's label is not what runs -> '-'" \
    "$([ "$stopped30" = "- -" ] && echo true || echo false)" "got=$stopped30"

# The outcome, end to end through the same functions apply calls.
# shellcheck disable=SC2016
outcome30() { # <oc_before> <h_before> <oc_after> <h_after>
  env -i PATH="${BIN30}:/usr/bin:/bin:/opt/homebrew/bin" REPO30="$G30" T30="$target30" \
    B1="$1" B2="$2" A1="$3" A2="$4" "$BASH_BIN" -c '. "$1"
    read -r o h <<< "$(FAKE_OC_REV="$B1" FAKE_H_REV="$B2" sunday_live_revs x-openclaw x-hermes)"
    before="$(sunday_live_pins "$REPO30" "$o" "$h" || true)"
    read -r o h <<< "$(FAKE_OC_REV="$A1" FAKE_H_REV="$A2" sunday_live_revs x-openclaw x-hermes)"
    after="$(sunday_live_pins "$REPO30" "$o" "$h" || true)"
    sunday_prod_outcome "$before" "$after" "$T30"; echo "rc=$?"' _ "$LIB" 2>/dev/null
}
check "T30: 2026.10.6 running -> 2026.11.1 running after verify (2026.11.2 upstream irrelevant) -> PROMOTED" \
    "$([ "$(outcome30 "$rev30_old" "$rev30_old" "$rev30_new" "$rev30_new" | tr '\n' ' ')" = "PROMOTED rc=0 " ] && echo true || echo false)" "got=$(outcome30 "$rev30_old" "$rev30_old" "$rev30_new" "$rev30_new" | tr '\n' ' ')"
check "T30: already running the handoff (earlier run died before marking) -> ALREADY_LIVE, marked, no redeploy loop" \
    "$([ "$(outcome30 "$rev30_new" "$rev30_new" "$rev30_new" "$rev30_new" | tr '\n' ' ')" = "ALREADY_LIVE rc=0 " ] && echo true || echo false)"
check "T30: apply left the OLD containers running though verify passed -> NOT_LIVE, rc!=0" \
    "$([ "$(outcome30 "$rev30_old" "$rev30_old" "$rev30_old" "$rev30_old" | tr '\n' ' ')" = "NOT_LIVE rc=1 " ] && echo true || echo false)"
check "T30: only one of the two images was replaced -> NOT_LIVE" \
    "$([ "$(outcome30 "$rev30_old" "$rev30_old" "$rev30_new" "$rev30_old" | tr '\n' ' ')" = "NOT_LIVE rc=1 " ] && echo true || echo false)"
check "T30: -dirty label after verify -> UNPROVEN, never guessed from the checkout" \
    "$([ "$(outcome30 "$rev30_old" "$rev30_old" "${rev30_new}-dirty" "$rev30_new" | tr '\n' ' ')" = "UNPROVEN rc=1 " ] && echo true || echo false)"
check "T30: unknown 'before' but the handoff runs after -> PROMOTED_FROM_UNKNOWN (no merge-base fallback)" \
    "$([ "$(outcome30 unknown "$rev30_old" "$rev30_new" "$rev30_new" | tr '\n' ' ')" = "PROMOTED_FROM_UNKNOWN rc=0 " ] && echo true || echo false)"
check "T30: apply wires it: prod re-reads live labels after verify, exits 26 otherwise, marks only on a prod outcome" \
    "$(grep -q 'PROD_OUTCOME="$(sunday_prod_outcome' "$APPLY_SH" && grep -q 'exit 26' "$APPLY_SH" && grep -q '\[ -n "\${PROD_OUTCOME:-}" \] && _mutating' "$APPLY_SH" && echo true || echo false)"

# ── T32: the image revision label ignores graphify-out/ and reports/ ─────────
# The graph refresh required before every prod rebuild leaves graphify-out/
# modified; the label said <sha>-dirty, prod's gate refused it and the run
# exited 26 UNPROVEN. No Dockerfile copies graphify-out/ or reports/.
G32="$TMPROOT/t32"; mkdir -p "$G32/graphify-out" "$G32/reports" "$G32/gateway" && git -C "$G32" init -q -b main . 2>/dev/null
echo a > "$G32/graphify-out/graph.json"; echo a > "$G32/reports/r.md"; echo a > "$G32/gateway/x.py"
git -C "$G32" add -A; git -C "$G32" -c user.email=t@t -c user.name=t commit -q -m base
sha32="$(git -C "$G32" rev-parse HEAD)"
# shellcheck disable=SC2016
lbl32() { env -i PATH="/usr/bin:/bin:/opt/homebrew/bin" "$BASH_BIN" -c '. "$1"; sunday_build_revision "$2"' _ "$LIB" "$G32" 2>/dev/null; }
check "T32: clean tree -> plain sha" "$([ "$(lbl32)" = "$sha32" ] && echo true || echo false)" "got=$(lbl32)"
echo b > "$G32/graphify-out/graph.json"; echo b > "$G32/reports/r.md"
check "T32: only graphify-out/ and reports/ modified -> still the plain sha" "$([ "$(lbl32)" = "$sha32" ] && echo true || echo false)" "got=$(lbl32)"
echo b > "$G32/gateway/x.py"
check "T32: a file an image can contain modified -> <sha>-dirty" "$([ "$(lbl32)" = "${sha32}-dirty" ] && echo true || echo false)" "got=$(lbl32)"
check "T32: apply stamps with sunday_build_revision; asb uses the same exclusions" \
    "$(grep -q 'AGENTSHROUD_GIT_SHA="$(sunday_build_revision "$REPO")"' "$APPLY_SH" && grep -qF "diff --quiet HEAD -- . ':(exclude)graphify-out' ':(exclude)reports'" "$REPO/scripts/asb" && echo true || echo false)"

# ── T31: Trivy's DB cache defaults to a Colima-mounted path ─────────────────
# ~/.cache/trivy is not mounted into the Colima VM, so the container DB refresh
# wrote into the VM and host trivy timed out pulling the DB itself (prod,
# 2026-10-26 attempt 1). ~/.agentshroud is mounted.
# shellcheck disable=SC2016
tc31() { env -i PATH="/usr/bin:/bin" HOME="$1" "$BASH_BIN" -c '. "$1"; sunday_default_trivy_cache' _ "$LIB"; }
H31="$TMPROOT/t31"; mkdir -p "$H31/a/.agentshroud" "$H31/b"
check "T31: ~/.agentshroud exists -> cache under it" \
    "$([ "$(tc31 "$H31/a")" = "$H31/a/.agentshroud/trivy-cache" ] && echo true || echo false)" "got=$(tc31 "$H31/a")"
check "T31: no ~/.agentshroud -> ~/.cache/trivy" \
    "$([ "$(tc31 "$H31/b")" = "$H31/b/.cache/trivy" ] && echo true || echo false)" "got=$(tc31 "$H31/b")"
check "T31: the refresh uses that default and SUNDAY_TRIVY_CACHE still overrides" \
    "$(grep -q 'cache="\${SUNDAY_TRIVY_CACHE:-\$(sunday_default_trivy_cache)}"' "$LIB" && echo true || echo false)"

set +e
# ── T33: a blocking Claude Code dialog at boot is detected (2026-11-29) ─────
# All five dev fires on 2026-11-29 sat 170 minutes each on Claude Code
# 2.1.326's per-session folder-trust dialog for --add-dir, and nothing noticed
# until the watch timeout. FIX33_TRUST is that dialog byte-for-byte from the
# run's raw tmux log (reports/upgrade-run-2026-11-29.log), only its 80-wide
# rule shortened.
FIX33_TRUST=$'\033[?25l\033[?2004h\033[?2031h\033[?1004h\033[<u\033[>5u\033[>4;2m\r\r\n'
FIX33_TRUST+=$'\033[38;5;220m────────\033[39m\r\r\n'
FIX33_TRUST+=$'\033[2G\033[38;5;220m\033[1mAdding\033[9Ga\033[11Gnew\033[15Gdirectory:\033[22m\033[39m\r\r\n'
FIX33_TRUST+=$'\033[2G\033[1m/Users/Shared/agentshroud-sunday\033[22m\r\r\n'
FIX33_TRUST+=$'\033[2GThis\033[7Gsession\033[15Ghasn\'t\033[22Gworked\033[29Ghere\033[34Gbefore.\033[42GIs\033[45Gthis\033[50Ga\033[52Gdirectory\033[62Gyou\033[66Gcreated\033[74Gor\033[77Gone\r\r\n'
FIX33_TRUST+=$'\033[2Gyou\033[6Gtrust?\r\r\n'
FIX33_TRUST+=$'\033[2GClaude\033[9GCode\'ll\033[17Gbe\033[20Gable\033[25Gto\033[28Gread,\033[34Gedit,\033[40Gand\033[44Gexecute\033[52Gfiles\033[58Ghere.\033[64GIts\033[68Gskills,\r\r\n'
FIX33_TRUST+=$'\033[2Gcommands,\033[12Gand\033[16Gagents\033[23Gload\033[28Gand\033[32Gcan\033[36Grun\033[40Gcommands,\033[50Gand\033[54Gso\033[57Gcan\033[61Gthe\033[65Ggit\033[69Gsettings\033[78Gof\r\r\n'
FIX33_TRUST+=$'\033[2Gits\033[6Grepository.\033[18GYour\033[23Ganswer\033[30Gholds\033[36Gfor\033[40Gthis\033[45Gsession.\r\r\n'
FIX33_TRUST+=$'\033[2G\033]8;id=zaxmda;https://code.claude.com/docs/en/security\007\033[38;5;246mSecurity guide\033[39m\033]8;;\007\r\r\n'
FIX33_TRUST+=$'\033[4G\033[38;5;246mNo,\033[8Gexit\033[39m\r\r\n'
FIX33_TRUST+=$'\033[4G\033[38;5;246mYes,\033[9Gadd\033[13Git\033[39m\r\r\n'
FIX33_TRUST+=$'\033[2G\033[38;5;246mEnter\033[8Gto\033[11Gconfirm\033[19G·\033[21GEsc\033[25Gto\033[28Gcancel\033[39m\r\r\n'
FIX33_TRUST+=$'\033[>0q\033[?u\033]7501;?\007\033[c\033[?2026$p\033[c\r\033[1C\033[3A\033[38;5;153m❯\033[4GNo, exit\r\033[3C\033[1B\033[39mYes, add it'
# A session that is simply working: its own mission echo mentions trust and
# edits, but no modal footer is on screen (tmux capture-pane -p, 2026-11-30).
FIX33_WORKING=' ▐▛███▛█   Claude Code v2.1.326
❯ Run the Sunday upgrade. Never answer "Do you trust" or "Do you want to make this edit" prompts.
  Listing first entries of shared directory
✻ Blanching… (3s · ↓ 91 tokens)
  ⏵⏵ don'"'"'t ask on (shift+tab to cycle) · esc to interrupt · ← for agents'
FIX33_PERM=' Bash command
   rm -rf build/
 Do you want to proceed?
 ❯ 1. Yes
   2. No
 Esc to cancel · Tab to amend'
# shellcheck disable=SC2016
d33() { printf '%s' "$1" | env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_blocking_dialog' _ "$LIB"; }
o33a="$(d33 "$FIX33_TRUST")"; rc33a=$?
check "T33: the 2026-11-29 folder-trust dialog (raw tmux bytes) is blocking" \
    "$([ "$rc33a" -eq 0 ] && echo true || echo false)" "rc=$rc33a"
check "T33: the note quotes the dialog's first line, escapes stripped" \
    "$([ "$o33a" = "Adding a new directory:" ] && echo true || echo false)" "got=[$o33a]"
o33b="$(d33 "$FIX33_WORKING")"; rc33b=$?
check "T33: a working session is not blocking, even when its mission mentions prompts" \
    "$([ "$rc33b" -eq 1 ] && [ -z "$o33b" ] && echo true || echo false)" "rc=$rc33b out=[$o33b]"
o33c="$(d33 "$FIX33_PERM")"; rc33c=$?
check "T33: a tool permission prompt is blocking, noted by its question" \
    "$([ "$rc33c" -eq 0 ] && [ "$o33c" = "Do you want to proceed?" ] && echo true || echo false)" "rc=$rc33c out=[$o33c]"
o33d="$(d33 "")"; rc33d=$?
check "T33: an empty pane is not blocking" \
    "$([ "$rc33d" -eq 1 ] && echo true || echo false)" "rc=$rc33d"
# 2026-12-27: prod's 06:00 fire sat 170 minutes on the project-MCP approval
# dialog (#692 added two servers to .mcp.json). Its footer is lowercase
# "space to select · esc to reject all", which the Enter/Esc footer check
# missed. FIX33_MCP is that dialog from reports/upgrade-run-2026-12-27.log,
# only its 80-wide rule shortened (SCRUM-842).
FIX33_MCP=$'\0337\033[r\0338\033[?25h\033[?25l\033[?2004h\033[?2031h\033[?1004h\033[<u\033[>5u\033[>4;2m\r\r\n'
FIX33_MCP+=$'\033[38;5;220m────────\r\r\n'
FIX33_MCP+=$'  \033[1m2 new MCP servers found in this project\r\r\n'
FIX33_MCP+=$'  \033[0;38;5;248mSelect any you wish to enable.\r\r\n\r\n'
FIX33_MCP+=$'  \033[mMCP servers may execute code or access system resources. All tool calls\r\r\n'
FIX33_MCP+=$'  require approval. Learn more in the \033]8;id=c415zw;https://code.claude.com/docs/en/mcp\007MCP documentation\033]8;;\007.\r\r\n\r\n'
FIX33_MCP+=$'  \033[38;5;153m❯ \033[38;5;114m[✔] \033[38;5;153mgithub-labs\r\r\n'
FIX33_MCP+=$'    \033[38;5;114m[✔] \033[matlassian-labs\r\r\n'
FIX33_MCP+=$'\033[8G\033[1mEnable selected\r\r\n\r\n'
FIX33_MCP+=$'  \033[0;38;5;248mspace to select · esc to reject all\r\r\n'
FIX33_MCP+=$'\033[m\033[3G\033[5A\033[>0q\033[?u\033]7501;?\007\033[c\033[?2026$p\033[c\n'
o33e="$(d33 "$FIX33_MCP")"; rc33e=$?
check "T33: the 2026-12-27 project-MCP approval dialog (raw tmux bytes) is blocking" \
    "$([ "$rc33e" -eq 0 ] && echo true || echo false)" "rc=$rc33e"
check "T33: the MCP dialog's note names it" \
    "$([ "$o33e" = "2 new MCP servers found in this project" ] && echo true || echo false)" "got=[$o33e]"

# ── T34: the launcher wiring for the dialog check and the handoff dir ───────
_l34="$(grep -v '^[[:space:]]*#' "$LAUNCHER")"
# --add-dir stays (prod's 2026-10-28 probe: only it makes the dir readable under
# blockReadsOutsideWorkingDirectories); the account trusts the dir instead.
check "T34: the session still gets the handoff dir with --add-dir" \
    "$(printf '%s\n' "$_l34" | grep -q -- '--add-dir' && echo true || echo false)"
check "T34: the handoff dir stays readable via the committed additionalDirectories" \
    "$(python3 -I -c 'import json,sys; p=json.load(open(sys.argv[1]))["permissions"]; assert "/Users/Shared/agentshroud-sunday" in p["additionalDirectories"]' "$REPO/.claude/settings.json" && echo true || echo false)"
check "T34: the pane is checked for a dialog at boot and again later" \
    "$([ "$(printf '%s\n' "$_l34" | grep -c '_check_dialog "')" -ge 2 ] && echo true || echo false)"
check "T34: a dialog ends the run with stage blocked-dialog and exit 10, no sentinel" \
    "$(printf '%s\n' "$_l34" | grep -q 'LAUNCHER_STAGE=blocked-dialog' && printf '%s\n' "$_l34" | grep -q 'exit 10' && echo true || echo false)"  # pragma: allowlist secret

# ── T35: the session's finish status decides stage, exit and sentinel ───────
# 2026-11-29 prod: the session reported "BLOCKED (dev handoff gate)" and the
# launcher recorded stage done, exit 0 and wrote the sentinel.
# shellcheck disable=SC2016
fo35() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_finish_outcome "$2"' _ "$LIB" "$1"; }
check "T35: ALL GREEN -> done 0 sentinel" "$([ "$(fo35 'ALL GREEN')" = "done 0 1" ] && echo true || echo false)" "got=$(fo35 'ALL GREEN')"
check "T35: PARTIAL -> done 0 sentinel" "$([ "$(fo35 'PARTIAL (2 components failed/blocked)')" = "done 0 1" ] && echo true || echo false)"
check "T35: ROLLED BACK -> done 0 sentinel" "$([ "$(fo35 'ROLLED BACK')" = "done 0 1" ] && echo true || echo false)"
check "T35: BLOCKED -> blocked 9, no sentinel (a later fire retries)" \
    "$([ "$(fo35 'BLOCKED (dev handoff gate)')" = "blocked 9 0" ] && echo true || echo false)" "got=$(fo35 'BLOCKED (dev handoff gate)')"
check "T35: ABORTED -> incomplete 8, no sentinel" "$([ "$(fo35 'ABORTED (preflight)')" = "incomplete 8 0" ] && echo true || echo false)"
check "T35: no status -> incomplete 8, no sentinel" "$([ "$(fo35 '')" = "incomplete 8 0" ] && echo true || echo false)"
check "T35: an unknown status is not a success" "$([ "$(fo35 'LOOKS FINE')" = "incomplete 8 0" ] && echo true || echo false)"
check "T35: the launcher uses sunday_finish_outcome" \
    "$(grep -q 'sunday_finish_outcome "\$FINISH_STATUS"' "$LAUNCHER" && echo true || echo false)"
# shellcheck disable=SC2016
sum35() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_run_summary "$2" STACK_OK 1 0 "$3"' _ "$LIB" "$1" "$2"; }
check "T35: the owner notice names BLOCKED (exit 9)" \
    "$(grep -q 'BLOCKED (exit 9).*BLOCKED (dev handoff gate)' <<<"$(sum35 9 'BLOCKED (dev handoff gate)')" && echo true || echo false)" "got=$(sum35 9 'BLOCKED (dev handoff gate)' | head -1)"
check "T35: the owner notice names a blocking dialog (exit 10)" \
    "$(grep -q 'BLOCKED BY A DIALOG (exit 10)' <<<"$(sum35 10 '')" && echo true || echo false)" "got=$(sum35 10 '' | head -1)"
check "T35: sunday_run_summary has exactly one case per exit code" \
    "$([ "$(sed -n '/^sunday_run_summary()/,/^}/p' "$LIB" | grep -cE '^[[:space:]]+8\)')" -eq 1 ] && echo true || echo false)"

# ── T36: dev and prod write different report files ──────────────────────────
# Both wrote reports/upgrade-<date>.md, so prod's 11-22 run overwrote dev's.
# shellcheck disable=SC2016
rp36() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_report_path "$2" "$3" "$4"' _ "$LIB" "$@"; }
check "T36: the dev account writes upgrade-<date>-dev.md" \
    "$([ "$(rp36 /r 2026-12-06 agentshroud-bot)" = "/r/reports/upgrade-2026-12-06-dev.md" ] && echo true || echo false)" "got=$(rp36 /r 2026-12-06 agentshroud-bot)"
check "T36: any other account writes upgrade-<date>-prod.md" \
    "$([ "$(rp36 /r 2026-12-06 ijefferson.admin)" = "/r/reports/upgrade-2026-12-06-prod.md" ] && echo true || echo false)"
check "T36: the launcher's REPORT_MD comes from sunday_report_path" \
    "$(grep -q 'REPORT_MD="$(sunday_report_path ' "$LAUNCHER" && echo true || echo false)"
check "T36: the mission is told its exact report path" \
    "$(grep -q 'Report file for this run' "$LAUNCHER" && echo true || echo false)"
check "T36: approve reads dev's report (the PR is dev's), legacy name as fallback" \
    "$(grep -q 'upgrade-${DATE}-dev.md' "$REPO/scripts/sunday-upgrade-approve.sh" && echo true || echo false)"
check "T36: the prompt no longer names the shared report file" \
    "$(! grep -q 'reports/upgrade-YYYY-MM-DD\.md' "$REPO/prompts/sunday-upgrade.md" && grep -q 'reports/upgrade-YYYY-MM-DD-<env>\.md' "$REPO/prompts/sunday-upgrade.md" && echo true || echo false)"

# ── T37: the launcher, not the agent, publishes dev's merge signal ──────────
# Without --add-dir the session's write into the shared dir is not something to
# depend on; the launcher publishes merge-commit.txt after checking the SHA is
# on origin/main, the same check the prompt asked the session to make.
G37="$TMPROOT/t37"; H37="$TMPROOT/t37h"; mkdir -p "$G37" "$H37"
git -C "$G37" init -q -b main 2>/dev/null || git -C "$G37" init -q
git -C "$G37" -c user.email=t@t -c user.name=t commit -q --allow-empty -m on-main
on37="$(git -C "$G37" rev-parse HEAD)"
git -C "$G37" update-ref refs/remotes/origin/main "$on37"
git -C "$G37" -c user.email=t@t -c user.name=t commit -q --allow-empty -m local-only
off37="$(git -C "$G37" rev-parse HEAD)"
# shellcheck disable=SC2016
pub37() { env -i PATH="/usr/bin:/bin:/opt/homebrew/bin" "$BASH_BIN" -c '. "$1"; sunday_publish_dev_merge_signal "$2" "$3" 2026-12-06' _ "$LIB" "$G37" "$H37"; }
o37a="$(pub37)"; rc37a=$?
check "T37: no merge-commit.txt -> nothing published" \
    "$([ "$rc37a" -ne 0 ] && [ ! -e "$H37/dev-merge-commit-2026-12-06.txt" ] && echo true || echo false)" "rc=$rc37a out=$o37a"
mkdir -p "$G37/reports/sunday/2026-12-06"; echo "$off37" > "$G37/reports/sunday/2026-12-06/merge-commit.txt"
o37b="$(pub37)"; rc37b=$?
check "T37: a SHA not on origin/main is never published" \
    "$([ "$rc37b" -ne 0 ] && [ ! -e "$H37/dev-merge-commit-2026-12-06.txt" ] && echo true || echo false)" "rc=$rc37b out=$o37b"
echo "$on37" > "$G37/reports/sunday/2026-12-06/merge-commit.txt"
o37c="$(pub37)"; rc37c=$?
check "T37: a SHA on origin/main is published as dev-merge-commit-<date>.txt" \
    "$([ "$rc37c" -eq 0 ] && [ "$(cat "$H37/dev-merge-commit-2026-12-06.txt" 2>/dev/null)" = "$on37" ] && echo true || echo false)" "rc=$rc37c out=$o37c"
echo keep > "$H37/dev-merge-commit-2026-12-06.txt"
pub37 >/dev/null; rc37d=$?
check "T37: an existing signal is left alone" \
    "$([ "$rc37d" -eq 0 ] && [ "$(cat "$H37/dev-merge-commit-2026-12-06.txt")" = keep ] && echo true || echo false)" "rc=$rc37d"
check "T37: the launcher publishes it after the session, on dev only" \
    "$(grep -q 'sunday_publish_dev_merge_signal "\$REPO" "\$HANDOFF_DIR" "\$TODAY"' "$LAUNCHER" && echo true || echo false)"


# ── T38: the apply records how far it got, in its run lock ──────────────────
# 2026-12-01 attempt 3: deployed, post-deploy-check 15/15, then the 07:20 cutoff
# killed it before verify/soak/promote. The launcher could not tell "still
# building, old stack serving" (safe to stop) from "new stack live, verifying"
# (stopping leaves it unverified and unpromoted). The phase file tells it.
L38="$TMPROOT/t38/apply-running.lock.d"; mkdir -p "$(dirname "$L38")"
sleep 0 & dead38=$!; wait "$dead38" 2>/dev/null || true
# shellcheck disable=SC2016
past38() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_apply_past_deploy "$2"' _ "$LIB" "$L38"; }
# shellcheck disable=SC2016
mark38() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_apply_phase_mark "$2" "$3"' _ "$LIB" "$L38" "$1"; }
past38; rc38a=$?
check "T38: no run lock -> not past deploy" "$([ "$rc38a" -ne 0 ] && echo true || echo false)" "rc=$rc38a"
mkdir -p "$L38"; echo "$$" > "$L38/pid"; mark38 apply
past38; rc38b=$?
check "T38: live apply still building -> not past deploy" "$([ "$rc38b" -ne 0 ] && [ "$(cat "$L38/phase")" = apply ] && echo true || echo false)" "rc=$rc38b phase=$(cat "$L38/phase" 2>/dev/null)"
mark38 deployed; past38; rc38c=$?
check "T38: live apply that has deployed -> past deploy" "$([ "$rc38c" -eq 0 ] && echo true || echo false)" "rc=$rc38c"
mark38 verify; past38; rc38d=$?
check "T38: live apply verifying -> past deploy" "$([ "$rc38d" -eq 0 ] && echo true || echo false)" "rc=$rc38d"
echo "$dead38" > "$L38/pid"; past38; rc38e=$?
check "T38: dead apply pid -> not past deploy (nothing to wait for)" "$([ "$rc38e" -ne 0 ] && echo true || echo false)" "rc=$rc38e"
mark38 'x;rm -rf /' 2>/dev/null; rc38f=$?
check "T38: an unknown phase name is refused, not written" "$([ "$rc38f" -ne 0 ] && [ "$(cat "$L38/phase")" = verify ] && echo true || echo false)" "rc=$rc38f phase=$(cat "$L38/phase")"

# ── T39: at the cutoff, a deployed apply gets a bounded grace period ────────
echo "$$" > "$L38/pid"; echo verify > "$L38/phase"
# shellcheck disable=SC2016
act39() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_cutoff_action "$2" "$3" "$4"' _ "$LIB" "$L38" "$1" "$2"; }
check "T39: deployed apply, inside grace -> wait" "$([ "$(act39 1000 2000)" = wait ] && echo true || echo false)" "got=$(act39 1000 2000)"
check "T39: deployed apply, grace used up -> stop" "$([ "$(act39 2000 2000)" = stop ] && echo true || echo false)" "got=$(act39 2000 2000)"
echo apply > "$L38/phase"
check "T39: apply still building -> stop at once (old stack is serving)" "$([ "$(act39 1000 2000)" = stop ] && echo true || echo false)" "got=$(act39 1000 2000)"
rm -rf "$L38"
check "T39: no apply at all -> stop" "$([ "$(act39 1000 2000)" = stop ] && echo true || echo false)" "got=$(act39 1000 2000)"
check "T39: both launcher stop paths consult sunday_cutoff_action" \
    "$([ "$(grep -c 'sunday_cutoff_action "\$APPLY_LOCK_DIR"' "$LAUNCHER")" -ge 2 ] && echo true || echo false)" "count=$(grep -c 'sunday_cutoff_action' "$LAUNCHER")"

# ── T40: a launcher that died mid-run reads as stale, not as its last stage ─
# 2026-12-01: tmux restarted at 05:33, the launcher died, and its record said
# stage "start" for the rest of the day.
H40="$TMPROOT/t40"; mkdir -p "$H40"
# shellcheck disable=SC2016
w40() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_write_launcher_status "$2" 2026-12-06 "$3" 0 note "$4"' _ "$LIB" "$H40" "$1" "$2"; }
# shellcheck disable=SC2016
st40() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_launcher_state "$2"' _ "$LIB" "$1"; }
w40 session 0; f40="$(ls "$H40"/launcher-*-2026-12-06.json)"
check "T40: the record carries the launcher pid and final=false mid-run" \
    "$(grep -q '"pid": [0-9]' "$f40" && grep -q '"final": false' "$f40" && echo true || echo false)" "$(tr -d '\n' < "$f40")"
check "T40: writer's pid is dead (it exited) and not final -> stale" "$([ "$(st40 "$f40")" = stale ] && echo true || echo false)" "got=$(st40 "$f40")"
w40 done 1
check "T40: a final record keeps its stage" "$([ "$(st40 "$f40")" = done ] && echo true || echo false)" "got=$(st40 "$f40")"
sed -i.bak -e 's/"final": true/"final": false/' -e "s/\"pid\": [0-9]*/\"pid\": $$/" "$f40"
check "T40: a live launcher mid-run keeps its stage" "$([ "$(st40 "$f40")" = done ] && echo true || echo false)" "got=$(st40 "$f40")"
printf '{\n  "stage": "start",\n  "exit_code": 0\n}\n' > "$H40/old.json"
check "T40: an old record without pid is reported as-is" "$([ "$(st40 "$H40/old.json")" = start ] && echo true || echo false)" "got=$(st40 "$H40/old.json")"
check "T40: the exit trap writes the final record" \
    "$(grep -q 'sunday_write_launcher_status "\$HANDOFF_DIR" "\$TODAY" "\${LAUNCHER_STAGE:-unknown}" "\$rc" "\${LAUNCHER_NOTE:-}" 1' "$LAUNCHER" && echo true || echo false)"
check "T40: the launcher reports a stale earlier record before overwriting it" \
    "$(grep -q 'sunday_launcher_state' "$LAUNCHER" && echo true || echo false)"

# ── T41: both scripts keep their own log, whoever started them ──────────────
# 2026-12-01: the launcher ran in tmux, so its output died with tmux; and a
# refused duplicate apply's `> attempt4.log` truncated the live run's log.
check "T41: the launcher appends its own output to a per-day log" \
    "$(grep -q 'exec > >(tee -a "\$LAUNCHER_LOG") 2>&1' "$LAUNCHER" && echo true || echo false)"
check "T41: the apply appends its own output to a per-day log before taking the lock" \
    "$(awk '/exec > >\(tee -a "\$APPLY_SELF_LOG"\) 2>&1/{t=NR} /_take_apply_lock \|\| exit 10/{l=NR} END{exit !(t && l && t<l)}' "$APPLY_SH" && echo true || echo false)"
check "T41: the apply marks 'deployed' right after compose up succeeds" \
    "$(grep -q '_mark_phase deployed' "$APPLY_SH" && echo true || echo false)"


# ── T42: the deploy is gated on a scan of the images it deploys (2026-12-01) ─
# phase_scan ran BEFORE the build, so it scanned the previous :1.7.0 images and
# the run deployed images nothing had scanned. The post-build gate scans each
# freshly built image BY IMAGE ID and proves trivy reported on that ID.
BIN42="$TMPROOT/t42/bin"; LOG42="$TMPROOT/t42/trivy-args.log"; mkdir -p "$TMPROOT/t42"
# shellcheck disable=SC2016
write_fake "$BIN42" docker '
case "$1" in
  image)
    ref="${*: -1}"
    case "$ref" in *missing*) exit 1 ;; esac
    printf "sha256:id-%s\n" "$(printf %s "$ref" | tr -c "a-z0-9" "-")" ;;
  *) exit 0 ;;
esac
'
# shellcheck disable=SC2016
write_fake "$BIN42" trivy '
case "$1" in
  --version) echo "Version: 0.0.0-fake" ;;
  image)
    t="${*: -1}"; echo "$t" >> "'"$LOG42"'"
    case "$t" in *"${FAKE_FAIL:-@@none@@}"*) echo "boom" >&2; exit 1 ;; esac
    rid="$t"; [ -n "${FAKE_WRONG_ID:-}" ] && rid="sha256:somethingelse"
    v=""
    case "$t" in *"${FAKE_CRIT:-@@none@@}"*) v="{\"Severity\": \"CRITICAL\"}" ;; esac
    printf "{\"ArtifactName\": \"%s\", \"Metadata\": {\"ImageID\": \"%s\"}, \"Results\": [{\"Vulnerabilities\": [%s]}]}\n" "$t" "$rid" "$v" ;;
esac
'
# Args: <scan-json> <max-critical> <image>...   (FAKE_* pass through)
bgate42() {
    local j="$1" m="$2"; shift 2
    env -i PATH="$BIN42:/usr/bin:/bin" HOME="$HOME" SUNDAY_SCAN_RETRY_SLEEP=0 \
        SUNDAY_TRIVY_CACHE="$TMPROOT/t42/cache" SUNDAY_IGNORE_FILE="$TMPROOT/t42/none.yaml" \
        FAKE_FAIL="${FAKE_FAIL:-}" FAKE_CRIT="${FAKE_CRIT:-}" FAKE_WRONG_ID="${FAKE_WRONG_ID:-}" \
        "$BASH_BIN" -c '. "$1"; j="$2"; m="$3"; shift 3; sunday_run_built_image_gate "$j" "$m" "$@"' \
        _ "$LIB" "$j" "$m" "$@"
}
: > "$LOG42"
o42a="$(bgate42 "$TMPROOT/t42/a.json" "" agentshroud-gateway:1.8.0 agentshroud/hermes:1.8.0 2>&1)"; rc42a=$?
check "T42: clean freshly built images -> post-build gate passes" \
    "$([ "$rc42a" -eq 0 ] && grep -q 'post-build scan: PASS' <<<"$o42a" && echo true || echo false)" "rc=$rc42a out=$o42a"
check "T42: trivy is pointed at the IMAGE ID, never at a tag that can move" \
    "$([ "$(grep -c '^sha256:id-' "$LOG42" 2>/dev/null)" -eq 2 ] && ! grep -q ':1.8.0$' "$LOG42" && echo true || echo false)" "args=$(tr '\n' ' ' < "$LOG42" 2>/dev/null)"
check "T42: scan.json records each image ID, and is valid JSON" \
    "$(python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); ids=[v["image_id"] for v in d["images"].values()]; assert d["phase"]=="post-build" and len(ids)==2 and all(i.startswith("sha256:id-") for i in ids) and d["scanned"]==2 and d["failed"]==0' "$TMPROOT/t42/a.json" 2>/dev/null && echo true || echo false)" "json=$(cat "$TMPROOT/t42/a.json" 2>/dev/null)"
o42b="$(FAKE_CRIT=hermes bgate42 "$TMPROOT/t42/b.json" "" agentshroud-gateway:1.8.0 agentshroud/hermes:1.8.0 2>&1)"; rc42b=$?
check "T42: one unaccepted CRITICAL in a built image -> gate fails (no --max-critical needed)" \
    "$([ "$rc42b" -ne 0 ] && ! grep -q 'post-build scan: PASS' <<<"$o42b" && echo true || echo false)" "rc=$rc42b"
o42c="$(FAKE_CRIT=hermes bgate42 "$TMPROOT/t42/c.json" 1 agentshroud-gateway:1.8.0 agentshroud/hermes:1.8.0 2>&1)"; rc42c=$?
check "T42: --max-critical still sets the allowance (1 CRITICAL, --max-critical 1 -> pass)" \
    "$([ "$rc42c" -eq 0 ] && echo true || echo false)" "rc=$rc42c out=$o42c"
o42d="$(FAKE_FAIL=hermes bgate42 "$TMPROOT/t42/d.json" "" agentshroud-gateway:1.8.0 agentshroud/hermes:1.8.0 2>&1)"; rc42d=$?
check "T42: an image scan that ERRORED fails the gate, never PASS" \
    "$([ "$rc42d" -ne 0 ] && ! grep -q 'scan: PASS' <<<"$o42d" && grep -q '"failed": 1' "$TMPROOT/t42/d.json" && echo true || echo false)" "rc=$rc42d out=$o42d"
o42e="$(bgate42 "$TMPROOT/t42/e.json" "" agentshroud-gateway:1.8.0 agentshroud-missing:1.8.0 2>&1)"; rc42e=$?
check "T42: a built image that does not exist is a failure, never a fallback to an older tag" \
    "$([ "$rc42e" -ne 0 ] && echo true || echo false)" "rc=$rc42e out=$o42e"
o42f="$(FAKE_WRONG_ID=1 bgate42 "$TMPROOT/t42/f.json" "" agentshroud-gateway:1.8.0 2>&1)"; rc42f=$?
check "T42: a report on some other image ID is not a scan of this one" \
    "$([ "$rc42f" -ne 0 ] && echo true || echo false)" "rc=$rc42f out=$o42f"
_pa42="$(sed -n '/^phase_apply() {/,/^}/p' "$APPLY_SH")"
check "T42: apply runs the post-build gate after the builds and before compose up" \
    "$(awk '/for svc in \$build_list; do/{b=NR} /sunday_run_built_image_gate/{g=NR} /if ! \$COMPOSE_CMD up -d \$up_services/{u=NR} END{exit !(b && g && u && b<g && g<u)}' <<<"$_pa42" && echo true || echo false)"
check "T42: a failed post-build gate rolls back and exits 35 (documented in the header)" \
    "$(awk '/sunday_run_built_image_gate/{g=NR} g && NR>g && NR<=g+8 && /_attempt_rollback/{r=NR} g && r && NR>r && NR<=r+3 && /exit 35/{e=1} END{exit !e}' <<<"$_pa42" && grep -qE '^#   35 ' "$APPLY_SH" && echo true || echo false)"
# The gate's image list comes from the normalized compose config: every service
# with a build context, by the tag its build writes.
FX42="$TMPROOT/t42/config.yml"
printf 'name: x\nservices:\n  gateway:\n    build:\n      context: /r\n    image: agentshroud-gateway:1.8.0\n  wazuh-manager:\n    image: wazuh/wazuh-manager:4\n  hermes:\n    image: agentshroud/hermes:1.8.0\n    build:\n      context: /r\n  voice-gateway:\n    build:\n      context: /r\nvolumes:\n  v:\n    build: x\n' > "$FX42"
write_fake "$BIN42" fakecompose "cat '$FX42'"
_fn42="$(sed -n '/^_buildable_service_images() {/,/^}/p' "$APPLY_SH")"
# shellcheck disable=SC2016
si42="$(env -i PATH="$BIN42:/usr/bin:/bin" COMPOSE_CMD=fakecompose PROJECT=agentshroud "$BASH_BIN" -c "$_fn42"$'\n_buildable_service_images' 2>/dev/null | tr '\n' ' ')"
check "T42: built services map to the tags their builds write (pulled-only services excluded)" \
    "$([ "$si42" = "gateway=agentshroud-gateway:1.8.0 hermes=agentshroud/hermes:1.8.0 voice-gateway=agentshroud-voice-gateway " ] && echo true || echo false)" "got=$si42"
check "T42: in a full run the pre-build scan is only the 'before' baseline (scan-before.json)" \
    "$(grep -q 'scan-before.json' "$APPLY_SH" && echo true || echo false)"

# ── T43: a scan that errored is never reported as PASS (2026-12-01 attempt 4) ─
# Attempt 4 printed "scan: PASS (3 image(s) scanned)" while the hermes scan had
# failed. Dev does not die on it, but it must not say PASS.
BIN43="$TMPROOT/t43/bin"
# shellcheck disable=SC2016
write_fake "$BIN43" docker '
case "$1" in
  image) case "$3" in *:1.6.0) exit 0 ;; *) exit 1 ;; esac ;;
  images) repo="${4:-}"; printf "%s:1.6.0\n" "$repo" ;;
  *) exit 0 ;;
esac
'
# shellcheck disable=SC2016
write_fake "$BIN43" trivy '
case "$1" in
  --version) echo "Version: 0.0.0-fake" ;;
  image) case "${*: -1}" in *hermes*) echo "scan error" >&2; exit 1 ;; esac
         echo "{\"Results\":[{\"Vulnerabilities\":[]}]}" ;;
esac
'
set +e
SUNDAY_SCAN_RETRY_SLEEP=0 run_gate "$BIN43" "$TMPROOT/t43/scan.json" "" "agentshroud-gateway:9.9.9" "agentshroud/hermes:9.9.9" >"$TMPROOT/t43/out" 2>"$TMPROOT/t43/err"; rc43=$?
check "T43: dev, one of two scans errored -> no 'scan: PASS', says INCOMPLETE" \
    "$([ "$rc43" -eq 0 ] && ! grep -q 'scan: PASS' "$TMPROOT/t43/out" && grep -q 'scan: INCOMPLETE' "$TMPROOT/t43/out" && echo true || echo false)" \
    "rc=$rc43 out=$(cat "$TMPROOT/t43/out")"

# ── T44: rollback anchors: today's set and the last promoted set, nothing else ─
H44="$TMPROOT/t44/h"; mkdir -p "$H44"
# shellcheck disable=SC2016
keep44() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_rollback_keep_date "$2" "$3"' _ "$LIB" "$1" "$H44" 2>/dev/null; }
check "T44: prod, no prod-promoted file -> no promoted date (nothing assumed)" \
    "$([ -z "$(keep44 prod)" ] && echo true || echo false)" "got=$(keep44 prod)"
printf '{\n  "dev_handoff": "2026-11-08",\n  "promoted_on": "2026-11-09"\n}\n' > "$H44/prod-promoted-2026-11-08.json"
printf '{\n  "dev_handoff": "2026-11-15",\n  "promoted_on": "2026-11-17"\n}\n' > "$H44/prod-promoted-2026-11-15.json"
check "T44: prod keeps the date in the newest prod-promoted-*.json" \
    "$([ "$(keep44 prod)" = 2026-11-17 ] && echo true || echo false)" "got=$(keep44 prod)"
printf '{\n  "date": "2026-11-28",\n  "status": "PASS"\n}\n' > "$H44/dev-result-2026-11-28.json"
printf '{\n  "date": "2026-11-30",\n  "status": "FAIL"\n}\n' > "$H44/dev-result-2026-11-30.json"
check "T44: dev keeps the newest dev-result PASS date (a later FAIL does not count)" \
    "$([ "$(keep44 dev)" = 2026-11-28 ] && echo true || echo false)" "got=$(keep44 dev)"
BIN44="$TMPROOT/t44/bin"; RM44="$TMPROOT/t44/rmi.log"; : > "$RM44"
# shellcheck disable=SC2016
write_fake "$BIN44" docker '
case "$1" in
  images) printf "%s\n" agentshroud-rollback/agentshroud-gateway:2026-11-17 agentshroud-rollback/agentshroud-gateway:2026-11-24 \
            agentshroud-rollback/agentshroud-gateway:2026-11-30 agentshroud-rollback/agentshroud-gateway:2026-12-01 \
            agentshroud-rollback/agentshroud-dev-openclaw:2026-11-22 agentshroud-rollback/agentshroud-dev-openclaw:2026-12-01 \
            agentshroud-gateway:1.8.0 alpine:3 ;;
  rmi|image) echo "$*" >> "'"$RM44"'" ;;
  *) exit 0 ;;
esac
'
# shellcheck disable=SC2016
env -i PATH="$BIN44:/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_prune_rollback_anchors 2026-12-01 2026-11-17' _ "$LIB" >/dev/null 2>&1
check "T44: every other agentshroud-rollback/* tag is removed" \
    "$(for t in agentshroud-gateway:2026-11-24 agentshroud-gateway:2026-11-30 agentshroud-dev-openclaw:2026-11-22; do grep -q "agentshroud-rollback/$t" "$RM44" || exit 1; done && echo true || echo false)" "rmi=$(tr '\n' ';' < "$RM44")"
check "T44: today's and the promoted set are kept; non-rollback images are never touched; never -f" \
    "$(! grep -qE '2026-12-01|2026-11-17|agentshroud-gateway:1\.8\.0|alpine| -f' "$RM44" && [ "$(wc -l < "$RM44" | tr -d ' ')" -eq 3 ] && echo true || echo false)" "rmi=$(tr '\n' ';' < "$RM44")"
P44="$TMPROOT/t44/passed.txt"; printf 'agentshroud-gateway sha256:verified\n' > "$P44"
# shellcheck disable=SC2016
act44() { env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; shift; sunday_anchor_action "$@"' _ "$LIB" "$@" 2>/dev/null; }
check "T44: no anchor for today yet -> tag" "$([ "$(act44 '' sha256:run "$P44" agentshroud-gateway)" = tag ] && echo true || echo false)"
check "T44: anchor already is the running image -> same" "$([ "$(act44 sha256:run sha256:run "$P44" agentshroud-gateway)" = same ] && echo true || echo false)"
check "T44: running image differs and never passed the gate -> keep the existing anchor (attempt 4)" \
    "$([ "$(act44 sha256:old sha256:unverified "$P44" agentshroud-gateway)" = keep ] && echo true || echo false)" "got=$(act44 sha256:old sha256:unverified "$P44" agentshroud-gateway)"
check "T44: running image differs but passed the gate today -> re-anchor" \
    "$([ "$(act44 sha256:old sha256:verified "$P44" agentshroud-gateway)" = tag ] && echo true || echo false)"
BIN44b="$TMPROOT/t44/binb"
# shellcheck disable=SC2016
write_fake "$BIN44b" docker 'case "$1" in inspect) echo "sha256:img-${*: -1}" ;; *) exit 0 ;; esac'
# shellcheck disable=SC2016
env -i PATH="$BIN44b:/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_record_gate_passed "$2" c1 c2' _ "$LIB" "$TMPROOT/t44/rec.txt" >/dev/null 2>&1
check "T44: the gate-passed record lists each container's running image ID" \
    "$([ "$(cat "$TMPROOT/t44/rec.txt" 2>/dev/null)" = "$(printf 'c1 sha256:img-c1\nc2 sha256:img-c2')" ] && echo true || echo false)" "got=$(cat "$TMPROOT/t44/rec.txt" 2>/dev/null)"
_pb44="$(sed -n '/^phase_baseline() {/,/^}/p' "$APPLY_SH")"
check "T44: baseline decides each anchor with sunday_anchor_action and prunes old anchors" \
    "$(grep -q 'sunday_anchor_action' <<<"$_pb44" && grep -q 'sunday_prune_rollback_anchors' <<<"$_pb44" && echo true || echo false)"
check "T44: a passing full run records its images as gate-passed" \
    "$(grep -q 'sunday_record_gate_passed "\$GATE_PASSED_FILE"' "$APPLY_SH" && echo true || echo false)"

# ── T45: disk headroom is estimated up front, before anything mutates ───────
# Attempt 4 failed the per-build 25GiB guard 105 minutes in, before openclaw.
BIN45="$TMPROOT/t45/bin"
# shellcheck disable=SC2016
write_fake "$BIN45" docker '
case "${*: -1}" in
  agentshroud-gateway:*) echo 3758096384 ;;
  agentshroud-openclaw:*) echo 6442450944 ;;
  *) exit 1 ;;
esac
'
# shellcheck disable=SC2016
need45() { env -i PATH="$BIN45:/usr/bin:/bin" SUNDAY_BUILD_ESTIMATE_GB_OPENCLAW="${OV45:-}" "$BASH_BIN" -c '. "$1"; shift; sunday_build_space_needed_gb "$@"' _ "$LIB" "$@" 2>/dev/null; }
check "T45: needed = current image sizes (3.5 + 6), default for an absent image (8), plus margin (10)" \
    "$([ "$(need45 10 8 gateway=agentshroud-gateway:1.8.0 openclaw=agentshroud-openclaw:1.8.0 hermes=agentshroud/hermes:1.8.0)" = 28 ] && echo true || echo false)" \
    "got=$(need45 10 8 gateway=agentshroud-gateway:1.8.0 openclaw=agentshroud-openclaw:1.8.0 hermes=agentshroud/hermes:1.8.0)"
check "T45: a configured per-service estimate wins over the image size" \
    "$([ "$(OV45=2 need45 10 8 gateway=agentshroud-gateway:1.8.0 openclaw=agentshroud-openclaw:1.8.0 hermes=agentshroud/hermes:1.8.0)" = 24 ] && echo true || echo false)" \
    "got=$(OV45=2 need45 10 8 gateway=agentshroud-gateway:1.8.0 openclaw=agentshroud-openclaw:1.8.0 hermes=agentshroud/hermes:1.8.0)"
_pp45="$(sed -n '/^phase_preflight() {/,/^}/p' "$APPLY_SH")"
check "T45: preflight refuses on the estimate (exit 10) before edge-ensure mutates anything" \
    "$(awk '/sunday_build_space_needed_gb/{n=NR} /die 10 .*build headroom/{d=NR} /edge-ensure \\/{e=NR} END{exit !(n && d && e && n<e && d<e)}' <<<"$_pp45" && echo true || echo false)"
check "T45: the per-build guard is still there" \
    "$(grep -q '_ensure_build_space "\$svc"' "$APPLY_SH" && echo true || echo false)"

# ── T45b: the estimate reads the size on disk, not the compressed size ──────
# 2026-12-29: with the containerd image store `docker image inspect .Size` is
# the compressed content size (gateway 0.69GB, 2.78GB on disk). Six images
# summed to ~5GiB, the estimate said 15GiB with 37-42GiB free, and the run
# then refused the hermes build 20 minutes in (SCRUM-842).
BIN45b="$TMPROOT/t45b/bin"
# shellcheck disable=SC2016
write_fake "$BIN45b" docker '
if [ "$1 $2" = "image ls" ]; then
  case "${*: -1}" in
    agentshroud-gateway:*) echo 2.78GB ;;
    agentshroud/hermes:*) echo 5.68GB ;;
    agentshroud-mcp-edge:*) echo 268MB ;;
    *) exit 0 ;;
  esac
  exit 0
fi
case "${*: -1}" in
  agentshroud-gateway:*) echo 687659029 ;;
  agentshroud/hermes:*) echo 1423368530 ;;
  agentshroud-mcp-edge:*) echo 58331082 ;;
  agentshroud-openclaw:*) echo 1168820760 ;;
  *) exit 1 ;;
esac
'
# shellcheck disable=SC2016
need45b() { env -i PATH="$BIN45b:/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; shift; sunday_build_space_needed_gb "$@"' _ "$LIB" "$@" 2>/dev/null; }
check "T45b: on-disk sizes 2.78GB + 5.68GB + 268MB (=9GiB) plus margin 10 -> 19, not the compressed 13" \
    "$([ "$(need45b 10 8 gateway=agentshroud-gateway:1.7.0 hermes=agentshroud/hermes:1.7.0 agentshroud-mcp-edge=agentshroud-mcp-edge:1.7.0)" = 19 ] && echo true || echo false)" \
    "got=$(need45b 10 8 gateway=agentshroud-gateway:1.7.0 hermes=agentshroud/hermes:1.7.0 agentshroud-mcp-edge=agentshroud-mcp-edge:1.7.0)"
check "T45b: an image ls gives no size for -> falls back to inspect (1168820760 B = 2GiB rounded up with margin)" \
    "$([ "$(need45b 10 8 openclaw=agentshroud-openclaw:1.7.0)" = 12 ] && echo true || echo false)" \
    "got=$(need45b 10 8 openclaw=agentshroud-openclaw:1.7.0)"
_pp45b="$(sed -n '/^phase_preflight() {/,/^}/p' "$APPLY_SH")"
check "T45b: preflight empties the build cache and re-measures before refusing on the estimate" \
    "$(awk '/_empty_build_cache/{c=NR} /die 10 .*build headroom/{d=NR} END{exit !(c && d && c<d)}' <<<"$_pp45b" && echo true || echo false)"

# ── T46: the restore waits for Docker before rolling back ───────────────────
# Attempt 4's rollback hit `docker.sock/_ping: EOF` and declared DEGRADED at once.
BIN46="$TMPROOT/t46/bin"; C46="$TMPROOT/t46/count"; echo 0 > "$C46"
# shellcheck disable=SC2016
write_fake "$BIN46" docker '
n=$(( $(cat "'"$C46"'") + 1 )); echo "$n" > "'"$C46"'"
[ "$n" -ge "${FAKE_UP_AT:-999}" ] || { echo "error during connect: Get \"http://docker.sock/_ping\": EOF" >&2; exit 1; }
echo 29.5.2
'
# shellcheck disable=SC2016
restore46() {
    env -i PATH="$BIN46:/usr/bin:/bin" FAKE_UP_AT="$1" SUNDAY_ROLLBACK_DOCKER_WAIT=20 SUNDAY_DOCKER_BACKOFF=1 SUNDAY_SLEEP_CMD=: \
        C46="$C46" R46="$TMPROOT/t46/rolled" "$BASH_BIN" -c '. "$1"
        sunday_stack_check() { [ -f "$R46" ]; }
        sunday_stack_start() { return 1; }
        sunday_stack_rollback() { cat "$C46" > "$R46"; }
        sunday_restore_stack "$2"' _ "$LIB" "$TMPROOT/t46/rollback.sh"
}
: > "$TMPROOT/t46/rollback.sh"; rm -f "$TMPROOT/t46/rolled"; echo 0 > "$C46"
s46a="$(restore46 3 2>/dev/null)"
check "T46: Docker answers on the 3rd try -> rollback runs only after it answered" \
    "$([ "$s46a" = STACK_ROLLED_BACK ] && [ "$(cat "$TMPROOT/t46/rolled" 2>/dev/null || echo 0)" -ge 3 ] && echo true || echo false)" "state=$s46a count_at_rollback=$(cat "$TMPROOT/t46/rolled" 2>/dev/null)"
rm -f "$TMPROOT/t46/rolled"; echo 0 > "$C46"
s46b="$(restore46 999 2>"$TMPROOT/t46/err")"
check "T46: Docker never answers within the budget -> DEGRADED, rollback not attempted, says why" \
    "$([ "$s46b" = STACK_DEGRADED ] && [ ! -f "$TMPROOT/t46/rolled" ] && grep -qi 'docker' "$TMPROOT/t46/err" && [ "$(cat "$C46")" -gt 1 ] && echo true || echo false)" "state=$s46b tries=$(cat "$C46") err=$(tr '\n' ' ' < "$TMPROOT/t46/err")"

# ── T47: the sandbox reaper's over-cap removal actually removes (prod 12-01) ─
# CreatedAt has spaces ("2026-12-01 10:25:53 +0000 UTC"), so reading it as one
# field put a time string in _cid, and the image filter named :latest while the
# MCP image is pinned (v2.0.2 / @sha256). Prod had 41-49 github-mcp-server
# containers against a cap of 8.
START47="$REPO/docker/scripts/start-agentshroud.sh"
BIN47="$TMPROOT/t47/bin"; FX47="$TMPROOT/t47/containers"; RM47="$TMPROOT/t47/rm.log"; mkdir -p "$TMPROOT/t47"
# Fixture: id|name|image|created|procs
{
  for i in 01 02 03 04 05 06 07 08 09 10 11 12; do
    img="ghcr.io/github/github-mcp-server:v2.0.2"; [ "$i" = 05 ] && img="ghcr.io/github/github-mcp-server@sha256:abc"
    printf 'mcp%s|openclaw-mcp-github-mcp%s|%s|2026-11-30 %s:00:00 +0000 UTC|1\n' "$i" "$i" "$img" "$i"
  done
  for i in 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22; do
    p=1; [ "$i" = 01 ] && p=6
    printf 'sbx%s|openclaw-sbx-%s|openclaw-sandbox:1|2026-12-01 %s:10:00 +0000 UTC|%s\n' "$i" "$i" "$i" "$p"
  done
} > "$FX47"
# shellcheck disable=SC2016
write_fake "$BIN47" docker '
FX="'"$FX47"'"; RM="'"$RM47"'"
case "$1" in
  ps)
    shift; filt=""; fmt=""
    while [ $# -gt 0 ]; do case "$1" in --filter) filt="$filt $2"; shift 2 ;; --format) fmt="$2"; shift 2 ;; *) shift ;; esac; done
    while IFS="|" read -r id name img created procs; do
      grep -qx "$id" "$RM" 2>/dev/null && continue
      ok=1
      for f in $filt; do
        case "$f" in
          name=^/*) case "$name" in "${f#name=^/}"*) ;; *) ok=0 ;; esac ;;
          ancestor=*) [ "$img" = "${f#ancestor=}" ] || ok=0 ;;
          status=exited) ok=0 ;;
        esac
      done
      [ "$ok" = 1 ] || continue
      line="$fmt"
      line="${line//\{\{.ID\}\}/$id}"; line="${line//\{\{.Names\}\}/$name}"
      line="${line//\{\{.Image\}\}/$img}"; line="${line//\{\{.CreatedAt\}\}/$created}"
      line="${line//\\t/	}"
      printf "%s\n" "$line"
    done < "$FX" ;;
  top)
    procs="$(awk -F"|" -v id="$2" "\$1==id {print \$5}" "$FX")"
    [ -n "$procs" ] || exit 1
    echo "UID PID CMD"; i=0; while [ "$i" -lt "$procs" ]; do echo "x $i y"; i=$((i+1)); done ;;
  rm) echo "${*: -1}" >> "$RM" ;;
  *) exit 0 ;;
esac
'
# The reaper's helpers, as the file defines them: from the first helper to the
# first call of the rename pass.
_h47="$(awk '/^    _container_age_seconds\(\) \{/{p=1} /^    _rename_to_meaningful "/{exit} p' "$START47")"
_mcpcall47="$(grep -m1 -E '^[[:space:]]*_enforce_sandbox_cap .*(github-mcp|mcp-github)' "$START47" | sed 's/^[[:space:]]*//')"
_sbxcall47="$(grep -m1 -E '^[[:space:]]*_enforce_sandbox_cap "name=\^/openclaw-sbx-"' "$START47" | sed 's/^[[:space:]]*//')"
reap47() { : > "$RM47"; env -i PATH="$BIN47:/usr/bin:/bin" "$BASH_BIN" -c "$_h47"$'\n'"$1" >/dev/null 2>&1; }
reap47 "$_mcpcall47"
check "T47: 12 pinned github-mcp-server containers, cap 8 -> the 4 oldest are removed by ID" \
    "$([ "$(sort "$RM47" | tr '\n' ' ')" = "mcp01 mcp02 mcp03 mcp04 " ] && echo true || echo false)" "removed=$(tr '\n' ' ' < "$RM47") call=$_mcpcall47"
reap47 "$_sbxcall47"
check "T47: 22 sandboxes, cap 20 -> the 2 oldest IDLE ones go, a busy one is spared" \
    "$([ "$(sort "$RM47" | tr '\n' ' ')" = "sbx02 sbx03 " ] && echo true || echo false)" "removed=$(tr '\n' ' ' < "$RM47")"
check "T47: no reaper pass selects github-mcp-server by the :latest tag any more" \
    "$(! grep -q 'ancestor=ghcr.io/github/github-mcp-server:latest' "$START47" && echo true || echo false)"

# ── T47b: the reaper never touches the operator's own GitHub MCP containers ──
# 2026-12-18: the host's Claude Code MCP wrappers start the same image as
# `docker run --name github-mcp-<account>-<pid>` on the same daemon. Selecting by
# image alone made OpenClaw rename them openclaw-mcp-github-* and stop the oldest
# over the cap, cutting live operator sessions off from GitHub.
FX47B="$TMPROOT/t47/containers-b"
{
  printf 'host1|github-mcp-labs-60016|ghcr.io/github/github-mcp-server:latest|2026-11-29 01:00:00 +0000 UTC|1\n'
  printf 'host2|github-mcp-agentshroud-711|ghcr.io/github/github-mcp-server:v2.0.2|2026-11-29 02:00:00 +0000 UTC|1\n'
  for i in 01 02 03 04 05 06 07 08 09 10; do
    printf 'mcp%s|openclaw-mcp-github-mcp%s|ghcr.io/github/github-mcp-server:v2.0.2|2026-11-30 %s:00:00 +0000 UTC|1\n' "$i" "$i" "$i"
  done
  printf 'rnd1|eager_turing|ghcr.io/github/github-mcp-server:v2.0.2|2026-11-30 11:00:00 +0000 UTC|1\n'
} > "$FX47B"
cp "$FX47" "$FX47.a" && cp "$FX47B" "$FX47"
reap47 "$_mcpcall47"
check "T47b: host github-mcp-<account>-<pid> containers are never removed; the cap still applies to the agent's own" \
    "$([ "$(sort "$RM47" | tr '\n' ' ')" = "mcp01 mcp02 mcp03 " ] && echo true || echo false)" "removed=$(tr '\n' ' ' < "$RM47")"
# The fake docker hides ids already in the rm log, so start from an empty one.
: > "$RM47"
_sel47b="$(env -i PATH="$BIN47:/usr/bin:/bin" "$BASH_BIN" -c "$_h47"$'\n''_ps_select mcp-github "{{.ID}} {{.Names}}"' 2>/dev/null | awk '{print $1}' | sort | tr '\n' ' ')"
check "T47b: the rename/reap selector skips host containers and keeps Docker-named and renamed agent ones" \
    "$(case " $_sel47b" in *" host1 "*|*" host2 "*) echo false ;; *" rnd1 "*) echo true ;; *) echo false ;; esac)" "selected=$_sel47b"
cp "$FX47.a" "$FX47"

# ── T48: verify asserts the RUNNING agent version equals the pin ─────────────
# 2026-12-06: the run reported PASS and merged "Hermes 0.23.6" while the healthy
# container still ran 0.23.5 (the new pin did not even build).
OC48='{"models":{"providers":{"openai-local":{}}},"agents":{"defaults":{"model":"openai-local/m"}}}'
T48_HERMES=0.23.5 t20_run stale_h '  ✓ No active security advisories' 0 0 '{"ok":true}' "$OC48" >/dev/null 2>&1
check "T48: a healthy Hermes running the OLD version fails verify" \
    "$(grep -q "running version 0.23.5 != pinned 0.23.6" "$T20/stale_h/out" && grep -q ROLLBACK "$T20/stale_h/out" && echo true || echo false)" \
    "out=$(tail -4 "$T20/stale_h/out")"
T48_OPENCLAW=2026.11.12 t20_run stale_o '  ✓ No active security advisories' 0 0 '{"ok":true}' "$OC48" >/dev/null 2>&1
check "T48: a healthy OpenClaw running the OLD version fails verify" \
    "$(grep -q "running version 2026.11.12 != pinned 2026.12.3" "$T20/stale_o/out" && echo true || echo false)" \
    "out=$(tail -4 "$T20/stale_o/out")"
t20_run current '  ✓ No active security advisories' 0 0 '{"ok":true}' "$OC48" >/dev/null 2>&1
check "T48: matching versions pass verify" \
    "$(grep -q 'verify: PASS' "$T20/current/out" && echo true || echo false)" "out=$(tail -4 "$T20/current/out")"

# ── T49: `asb up` must not exit 0 on a failed post-deploy check ──────────────
mkdir -p "$TMPROOT/t49/scripts"
echo 'exit 7' > "$TMPROOT/t49/scripts/post-deploy-check.sh"
{ echo 'case up in'; sed -n '/^  up)$/,/^  down)$/p' "$REPO/scripts/asb" | sed '$d'; echo 'esac'; } > "$TMPROOT/t49/up.sh"
rc49=0
env -i PATH=/usr/bin:/bin "$BASH_BIN" -c "
    set -euo pipefail
    _deployment_setup() { :; }; setup_ephemeral_secrets() { :; }; _ensure_sandbox_image() { :; }
    _hermes_up() { :; }; _prune_docker() { echo PRUNED; }
    COMPOSE=true; _DEPLOY_PROFILE=''; _DEPLOY_UP=''; REPO_DIR='$TMPROOT/t49'
    . '$TMPROOT/t49/up.sh'" > "$TMPROOT/t49/out" 2>&1 || rc49=$?
check "T49: asb up propagates a failed post-deploy check, after pruning" \
    "$([ "$rc49" = 7 ] && grep -q PRUNED "$TMPROOT/t49/out" && echo true || echo false)" "rc=$rc49"
rc49h=0
env -i PATH=/usr/bin:/bin "$BASH_BIN" -c "
    set -euo pipefail
    _deployment_setup() { :; }; setup_ephemeral_secrets() { :; }; _ensure_sandbox_image() { :; }
    _hermes_up() { :; }; _prune_docker() { :; }
    COMPOSE=true; _DEPLOY_PROFILE=''; _DEPLOY_UP=''; REPO_DIR='$TMPROOT/t49'
    . '$TMPROOT/t49/up.sh'" asb up hermes > "$TMPROOT/t49/outh" 2>&1 || rc49h=$?
check "T49: asb up hermes reports the failure but stays advisory for the Sunday caller" \
    "$([ "$rc49h" = 0 ] && grep -q 'post-deploy-check failed' "$TMPROOT/t49/outh" && echo true || echo false)" "rc=$rc49h"

# ── T50: the Hermes API probe waits for a slow start ─────────────────────────
# 2026-12-07: one probe fired before 0.23.6's API was listening.
B50="$TMPROOT/t50/bin"
# shellcheck disable=SC2016
write_fake "$B50" docker '
n=$(( $(cat "$T50_N" 2>/dev/null || echo 0) + 1 )); echo "$n" > "$T50_N"
[ "$n" -ge 3 ]
'
sed -n '/^    hermes_api_ok=false$/,/Hermes API :8642 reachable/{p;}' "$REPO/scripts/post-deploy-check.sh" > "$TMPROOT/t50/probe.sh"
echo '        "$hermes_api_ok"' >> "$TMPROOT/t50/probe.sh"
env -i PATH="$B50:/usr/bin:/bin" T50_N="$TMPROOT/t50/n" "$BASH_BIN" -c "
    check() { echo \"\$1=\$2\"; }; HERMES_CONTAINER=h; WAIT_SECS=30; HERMES_API_POLL_SECS=0
    . '$TMPROOT/t50/probe.sh'" > "$TMPROOT/t50/out" 2>&1 || true
check "T50: the :8642 probe retries until the API answers" \
    "$(grep -q 'reachable=true' "$TMPROOT/t50/out" && echo true || echo false)" "out=$(cat "$TMPROOT/t50/out")"

# ── T51-T55: a run leaves no Claude transcript behind (2026-12-16) ─────────
# Every run left a "Sunday Maintenance Run" transcript in ~/.claude/projects, so
# `claude-sessions -l` filled up (17 on dev, 20 on prod). The launcher now starts
# the session with a known id, records it, and archives that transcript on exit,
# in every outcome, the way `claude-sessions --archive` does (restorable).
T51="$TMPROOT/t51"; mkdir -p "$T51"
s51a="$(env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_new_session_id' _ "$LIB")"
s51b="$(env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_new_session_id' _ "$LIB")"
check "T51: session ids are lowercase UUIDs and unique" \
    "$([[ "$s51a" =~ ^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$ && "$s51a" != "$s51b" ]] && echo true || echo false)" "a=$s51a b=$s51b"

CH="$T51/claude"; SLUG="-Users-x-Development-agentshroud"
mkdir -p "$CH/projects/$SLUG/$s51a/subagents"
echo '{}' > "$CH/projects/$SLUG/$s51a.jsonl"; echo '{}' > "$CH/projects/$SLUG/$s51b.jsonl"
o52="$(env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_archive_session "$2" "$3"' _ "$LIB" "$CH" "$s51a")"
check "T52: the run's transcript and its folder move to archive/<project>/" \
    "$([[ "$o52" == archived* && -f "$CH/archive/$SLUG/$s51a.jsonl" && -d "$CH/archive/$SLUG/$s51a/subagents" && ! -e "$CH/projects/$SLUG/$s51a.jsonl" && ! -e "$CH/projects/$SLUG/$s51a" ]] && echo true || echo false)" "out=$o52"
check "T52: other sessions are untouched" \
    "$([[ -f "$CH/projects/$SLUG/$s51b.jsonl" ]] && echo true || echo false)"
o53="$(env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_archive_session "$2" "$3"' _ "$LIB" "$CH" '../../etc/x')"
check "T53: a malformed id is refused and nothing moves" \
    "$([[ "$o53" == invalid* && -f "$CH/projects/$SLUG/$s51b.jsonl" ]] && echo true || echo false)" "out=$o53"
o54="$(env -i PATH="/usr/bin:/bin" "$BASH_BIN" -c '. "$1"; sunday_archive_session "$2" "$3"' _ "$LIB" "$CH" "00000000-0000-4000-8000-000000000000")"
check "T54: no transcript (run ended before launch) -> none" "$([[ "$o54" == none* ]] && echo true || echo false)" "out=$o54"

H55="$T51/handoff"; mkdir -p "$H55"
env -i PATH="/usr/bin:/bin" SUNDAY_SESSION_ID="$s51b" "$BASH_BIN" -c '. "$1"; sunday_write_launcher_status "$2" 2026-12-20 done 0 "" 1' _ "$LIB" "$H55"
check "T55: the launcher record names the session id (restorable for review)" \
    "$(grep -q "\"session_id\": \"$s51b\"" "$H55"/launcher-*-2026-12-20.json && echo true || echo false)" "$(cat "$H55"/launcher-*-2026-12-20.json 2>/dev/null)"
check "T55: the launcher starts claude with that id and archives it on exit" \
    "$(grep -q -- "--session-id '\$SESSION_ID'" "$LAUNCHER" && awk '/^_notify_on_exit\(\) \{/,/^}/' "$LAUNCHER" | grep -q 'sunday_archive_session' && echo true || echo false)"

set -e

# ── Summary ──────────────────────────────────────────────────────────────────
echo ""
total=$(( pass + fail ))
echo "  Tests: ${total}  Passed: ${pass}  Failed: ${fail}"
echo ""
[[ "$fail" -eq 0 ]]
