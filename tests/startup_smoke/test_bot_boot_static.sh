#!/usr/bin/env bash
# tests/startup_smoke/test_bot_boot_static.sh
#
# Static (no Docker required) assertions on the key assembly files.
# Each assertion catches a specific bug from the 2026-04-10 session.
# Runs in seconds; safe for all CI runners.
#
# Assertions:
#   S1. start-agentshroud.sh uses --stack-size=65536 (ARM64 V8 stack fix)
#   S2. apply-patches.js sets channels.telegram.apiRoot (photo download fix)
#   S3. apply-patches.js validates xoxb-/xapp- prefixes (Slack crash-loop fix)
#   S4. apply-patches.js primary file is the one COPY'd by Dockerfile
#   S5. docker-compose.yml does NOT bind to 0.0.0.0 on sensitive ports
#   S6. setup-secrets.sh routes display output to /dev/tty (garbled secret fix)
#   S8. no raw ssh/ping/*.ts.net/agentshroud-bot@ in baked bot config (2026-07-17 fix)
#   S9. init-openclaw-config.sh seeds ssh-exec rules into the live AGENTS.md (2026-07-29 fix)
#   S10. start-agentshroud.sh force-reconciles security-critical LIVE cron jobs
#        against known-dangerous patterns, independent of the file-level reseed
#        (2026-08-03 fix — file-level fixes never reached OpenClaw's already-
#        existing sqlite-backed live job)
#   S11. init-openclaw-config.sh seeds jira_dev_ticket.py into the live
#        workspace (2026-08-05 — Jira-ticket-per-dev-batch capability parity)
#   S12. init-config.sh (Hermes) seeds jira_dev_ticket.py into the live
#        workspace (2026-08-05 — same capability, Hermes side)
#
# Run: bash tests/startup_smoke/test_bot_boot_static.sh
# Exit 0 = pass. Exit 1 = fail.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$SCRIPT_DIR/../.." && pwd)"

pass=0
fail=0

check() {
    local name="$1" condition="$2" detail="${3:-}"
    if [[ "$condition" == "true" ]]; then
        echo "  PASS: $name"
        (( pass++ )) || true
    else
        echo "  FAIL: $name${detail:+ ($detail)}"
        (( fail++ )) || true
    fi
}

echo ""
echo "=== test_bot_boot_static.sh ==="
echo ""

# S1: --stack-size=65536 is in the openclaw launch command
start_sh="$REPO/docker/scripts/start-agentshroud.sh"
check "S1: start-agentshroud.sh: --stack-size=65536 present" \
    "$(grep -q -- '--stack-size=65536' "$start_sh" && echo true || echo false)" \
    "ARM64 V8 stack overflow fix missing"

# S2: apply-patches.js sets channels.telegram.apiRoot
apply_js="$REPO/docker/config/openclaw/apply-patches.js"
check "S2: apply-patches.js: channels.telegram.apiRoot assignment present" \
    "$(grep -q 'channels\.telegram\.apiRoot' "$apply_js" && echo true || echo false)" \
    "Telegram photo download via proxy requires apiRoot to be set"

# S3: apply-patches.js validates xoxb-/xapp- prefix before activating Slack
check "S3: apply-patches.js: Slack token format validation (startsWith) present" \
    "$(grep -q "startsWith('xoxb-')" "$apply_js" && grep -q "startsWith('xapp-')" "$apply_js" && echo true || echo false)" \
    "Missing token format guard — empty/invalid tokens cause invalid_auth crash loop"

# S4: The Dockerfile COPYs from docker/config/openclaw/, not docker/bots/openclaw/config/
dockerfile="$REPO/docker/bots/openclaw/Dockerfile"
if [[ ! -f "$dockerfile" ]]; then
    dockerfile="$REPO/docker/Dockerfile.openclaw"
fi
if [[ -f "$dockerfile" ]]; then
    # Should COPY from docker/config/openclaw/ (the primary file)
    check "S4: Dockerfile does not COPY from stale docker/bots/openclaw/config/ path" \
        "$(grep -v '^#' "$dockerfile" | grep -q 'COPY.*docker/config/openclaw' && echo true || echo false)" \
        "Dockerfile should COPY from docker/config/openclaw/"
else
    echo "  SKIP: S4 — Dockerfile not found at expected paths"
fi

# S5: docker-compose.yml does not expose gateway on 0.0.0.0
compose="$REPO/docker/docker-compose.yml"
check "S5: docker-compose.yml: no 0.0.0.0 binding on port 8080" \
    "$(! grep -qE '"0\.0\.0\.0:8080|^[[:space:]]*- 0\.0\.0\.0:8080' "$compose" && echo true || echo false)" \
    "Gateway must only bind to 127.0.0.1:8080, not 0.0.0.0"

# S6: setup-secrets.sh routes display output to /dev/tty in read_secret_masked
secrets_sh="$REPO/docker/setup-secrets.sh"
check "S6: setup-secrets.sh: read_secret_masked routes display to /dev/tty" \
    "$(grep -q '> /dev/tty' "$secrets_sh" && echo true || echo false)" \
    "Display output on stdout corrupts captured secret value (garbled token bug)"

# S7: apply-patches.js removes stale channels.slack block when tokens are absent
# Prevents invalid_auth crash loop when config volume has Slack block from a previous run.
check "S7: apply-patches.js: stale channels.slack block removed when no tokens" \
    "$(grep -q 'delete config.channels.slack' "$apply_js" && echo true || echo false)" \
    "Stale Slack block not removed — causes invalid_auth crash loop on restart"

# S8: no baked bot config (cron prompts, workspace docs) tells the model to use
# raw ssh/ping/Tailscale hostnames to reach lab hosts. Bots run in a sandboxed
# container with NO LAN route and NO Tailscale daemon — the ONLY way to reach a
# lab host is docker/scripts/agentshroud-ssh-exec.sh -> gateway /ssh/exec. Each
# prior fix (PRs #313/#314/#315) patched only the specific file it touched and
# left sibling copies (docker/bots/openclaw/config/cron/jobs.json) or untouched
# docs (workspace/SOUL.md) still instructing raw ssh — this is the repo-wide
# guard so that class of regression can't recur silently again.
# Three precise, non-overlapping signals (no exclusion filter — a prior version
# tried excluding by surrounding phrase and accidentally whitelisted the actual
# bug text, which happened to share innocuous wording with the fix's warning
# copy). Each signal below has no legitimate occurrence in bot-facing content:
#   (a) `ssh <host>` as a command (ssh immediately followed by the hostname —
#       matches command-style instructions like `ssh marvin asb build`, but not
#       prose like "SSH to marvin" or "SSH access to lab hosts")
#   (b) `agentshroud-bot@` — a raw ssh user@host construction; the wrapper never
#       needs to spell out the user, so this never appears legitimately
#   (c) a REAL Tailscale FQDN (`tail<hex>.ts.net`) — distinct from the generic
#       `*.ts.net` wildcard used in warning text ("NEVER use ... *.ts.net")
#
# One precise, literal exception (added 2026-08-05, NOT a surrounding-phrase
# filter like the one that caused the original regression): the i-sec-defense
# and i-sec-offense skills document `agentshroud-bot <agentshroud-bot@agentshroud.ai>`
# as the git commit-author identity to use — a fixed literal string, not a raw
# ssh user@host construction, and not derived from any surrounding wording that
# could coincidentally match real dangerous text.
s8_hit=""
for dir in "$REPO/docker/config/openclaw" "$REPO/docker/bots/openclaw/config" "$REPO/docker/config/hermes" "$REPO/docker/bots/hermes/config" "$REPO/docker/bots/openclaw/workspace/collaborator-workspace"; do
    [[ -d "$dir" ]] || continue
    match="$(grep -rnE '\bssh (marvin|raspberrypi|trillian|pi)\b|agentshroud-bot@|\btail[0-9a-f]+\.ts\.net\b' "$dir" 2>/dev/null | grep -v 'agentshroud-bot@agentshroud\.ai' || true)"
    if [[ -n "$match" ]]; then
        s8_hit="${s8_hit}${match}"$'\n'
    fi
done
check "S8: no raw ssh/ping/Tailscale-hostname instructions in baked bot config" \
    "$([[ -z "$s8_hit" ]] && echo true || echo false)" \
    "Found: ${s8_hit}"

# S9: init-openclaw-config.sh seeds explicit ssh-exec-only rules into the LIVE
# workspace AGENTS.md (vendor-scaffolded, distinct from docker/config/openclaw/AGENTS.md).
# AGENTS.md is the one file the project has confirmed local models (Qwen3, qwen2.5-coder,
# deepseek-r1) reliably obey for tool-use rules — workspace/SOUL.md's own "SSH Access"
# section is not reliably read once OpenClaw fails over to a local model, which let a
# freshly-scaffolded (or pre-2026-07-29) AGENTS.md try raw ssh/ping against lab hosts
# with zero guidance, even though S8 above was clean (the raw-ssh text was never baked
# in — the SSH-exec instruction was just entirely absent). This is a positive-presence
# check (S8 is negative-only) so a future edit that quietly drops the injection passes
# S8 but fails here.
init_sh="$REPO/docker/scripts/init-openclaw-config.sh"
check "S9: init-openclaw-config.sh: seeds agentshroud-ssh-exec.sh rules into live AGENTS.md" \
    "$(grep -q 'AGENTS_FILE' "$init_sh" && grep -q 'agentshroud-ssh-exec.sh' "$init_sh" && echo true || echo false)" \
    "Live workspace AGENTS.md never gets SSH-exec-only rules injected — local-model failover can silently regress raw-ssh lab-host access"

# S10: start-agentshroud.sh force-reconciles security-critical LIVE cron jobs.
# init-openclaw-config.sh's cron reseed (S8's subject) is a whole-file checksum
# gate against docker/config/openclaw/cron/jobs.json — it only ever touches the
# file on disk. OpenClaw's actual live cron store is sqlite-backed and, once a
# job with a given ID exists, is deliberately left alone by that reseed logic
# (to preserve real `openclaw cron edit` customizations). Confirmed 2026-08-03:
# this let the "AgentShroud Daily Check-in" job's LIVE payload keep raw
# `ssh ... host.docker.internal` / `raspberrypi.tail240ea8.ts.net` content for
# months, invisible to every prior file-level fix (S8 was clean the whole
# time — the bug was never in the file). This is a positive-presence check
# (S8 is negative-only over the seed file) so a future edit that removes the
# live-job reconciliation call passes S8 but fails here.
start_sh="$REPO/docker/scripts/start-agentshroud.sh"
check "S10: start-agentshroud.sh: force-reconciles security-critical live cron jobs from seed" \
    "$(grep -q '_reconcile_security_critical_cron' "$start_sh" \
        && grep -q '_SECURITY_CRITICAL_CRON_JOB_IDS' "$start_sh" \
        && grep -q 'openclaw cron edit' "$start_sh" \
        && echo true || echo false)" \
    "Live cron jobs are never force-corrected against known-dangerous raw-ssh/Tailscale-hostname patterns — a file-level fix can leave an already-existing live job broken indefinitely"

# S11: init-openclaw-config.sh seeds jira_dev_ticket.py (generalized Jira
# create/comment/transition helper) into the live workspace so the i-odev
# orchestration skill can create/update a real SCRUM ticket per dev batch.
# Positive-presence check — a future edit that drops the seed passes S8-style
# negative checks but would silently leave OpenClaw without the file at all.
check "S11: init-openclaw-config.sh: seeds jira_dev_ticket.py into live workspace" \
    "$(grep -q 'jira_dev_ticket.py' "$init_sh" && echo true || echo false)" \
    "Live workspace never gets jira_dev_ticket.py seeded — i-odev cannot create/update SCRUM tickets"

# S12: init-config.sh (Hermes) seeds jira_dev_ticket.py into the live
# workspace — same capability, Hermes side, so the two bots never drift.
hermes_init_sh="$REPO/docker/bots/hermes/init-config.sh"
check "S12: init-config.sh (Hermes): seeds jira_dev_ticket.py into live workspace" \
    "$(grep -q 'jira_dev_ticket.py' "$hermes_init_sh" && echo true || echo false)" \
    "Live workspace never gets jira_dev_ticket.py seeded — i-hdev cannot create/update SCRUM tickets"

# S13: start.sh (Hermes) expected-secrets banner accepts an env var in place
# of a mounted file. run-standalone.sh passes feedbin_email/feedbin_password
# as FEEDBIN_EMAIL/FEEDBIN_PASSWORD (its _feedbin_env_args), so before
# 2026-10-16 every prod boot flagged both as "missing" forever. Behavioral:
# extract the real loop from start.sh and run it with no /run/secrets files,
# the two feedbin env vars set, and nothing else — feedbin_* must NOT be
# reported missing, and a genuinely absent key still must be.
hermes_start_sh="$REPO/docker/bots/hermes/start.sh"
_s13_start="$(grep -n '^_hermes_missing_secrets=""$' "$hermes_start_sh" | head -1 | cut -d: -f1)"
_s13_end="$(tail -n "+${_s13_start:-1}" "$hermes_start_sh" | grep -n '^done$' | head -1 | cut -d: -f1)"
_s13_loop="$(sed -n "${_s13_start},$(( _s13_start + _s13_end - 1 ))p" "$hermes_start_sh")"
_s13_missing="$(
    _HERMES_EXPECTED_SECRETS="brave_api_key feedbin_email feedbin_password"  # pragma: allowlist secret -- names, not values
    # "nothing else": a BRAVE_API_KEY exported in the caller's shell (common on
    # the owner's Mac) would satisfy the check and make S13 fail locally only.
    unset BRAVE_API_KEY
    FEEDBIN_EMAIL="user@example.invalid" FEEDBIN_PASSWORD="x"  # pragma: allowlist secret -- test fixture
    export FEEDBIN_EMAIL FEEDBIN_PASSWORD
    eval "$_s13_loop" 2>/dev/null
    printf '%s' "$_hermes_missing_secrets"
)"
check "S13: start.sh (Hermes): env-provided feedbin secrets are not reported missing" \
    "$([[ -n "$_s13_loop" && "$_s13_missing" == "brave_api_key" ]] && echo true || echo false)" \
    "expected missing list 'brave_api_key', got '${_s13_missing}'"

# S14: run-standalone.sh (Hermes) resolves the image tag from
# docker/versions.env when AGENTSHROUD_VERSION is unset, instead of "latest"
# (no such image exists; 2026-10-16 prod: container removed, replacement
# failed to start, ~5 min outage). Behavioral: run the real fallback block
# extracted from the script with the variable unset.
hermes_run_sh="$REPO/docker/bots/hermes/run-standalone.sh"
_s14_block="$(sed -n '/^# BEGIN version fallback$/,/^# END version fallback$/p' "$hermes_run_sh")"
_s14_expected="$(sed -n 's/^AGENTSHROUD_VERSION=//p' "$REPO/docker/versions.env" | head -1)"
_s14_got="$(
    unset AGENTSHROUD_VERSION
    REPO_DIR="$REPO"
    eval "$_s14_block"
    printf '%s' "$VERSION"
)"
check "S14: run-standalone.sh (Hermes): image tag falls back to docker/versions.env, not 'latest'" \
    "$([[ -n "$_s14_block" && -n "$_s14_expected" && "$_s14_got" == "$_s14_expected" ]] && echo true || echo false)" \
    "expected '${_s14_expected}', got '${_s14_got}'"

# S15: asb's _preserve_nonempty_secrets carries non-empty values from the
# previous ephemeral secrets dir into the new one wherever the new copy is
# missing or empty, and never overwrites a non-empty new value. Behavioral:
# run the real function extracted from scripts/asb against two temp dirs.
asb_sh="$REPO/scripts/asb"
_s15_block="$(sed -n '/^# BEGIN preserve-nonempty-secrets$/,/^# END preserve-nonempty-secrets$/p' "$asb_sh")"
_s15_prev="$(mktemp -d)"; _s15_new="$(mktemp -d)"
printf 'old-url' > "$_s15_prev/hermes_healthchecks_url.txt"   # new copy is 0 bytes -> must be restored
printf 'old-key' > "$_s15_prev/podcastindex_api_key.txt"      # new copy is missing  -> must be restored
printf 'old-pat' > "$_s15_prev/github_pat.txt"                # new copy non-empty   -> must be kept
: > "$_s15_new/hermes_healthchecks_url.txt"
printf 'new-pat' > "$_s15_new/github_pat.txt"
_s15_got="$(
    eval "$_s15_block"
    _preserve_nonempty_secrets "$_s15_prev" "$_s15_new" >/dev/null
    printf '%s|%s|%s' "$(cat "$_s15_new/hermes_healthchecks_url.txt")" \
        "$(cat "$_s15_new/podcastindex_api_key.txt" 2>/dev/null)" "$(cat "$_s15_new/github_pat.txt")"
)"
check "S15: asb _preserve_nonempty_secrets restores empty/missing values, keeps new non-empty ones" \
    "$([[ -n "$_s15_block" && "$_s15_got" == "old-url|old-key|new-pat" ]] && echo true || echo false)" \
    "expected 'old-url|old-key|new-pat', got '${_s15_got}'"
rm -rf "$_s15_prev" "$_s15_new"

# S16: asb rebuild / clean-rebuild pass the profile flag to `compose build`.
# Without `--profile voice`, compose builds only un-profiled services, so
# `asb rebuild full` left voice-gateway on its old image (prod, 2026-10-16).
# $_DEPLOY_PROFILE (scripts/lib/deployment-mode.sh) adds the edge profile the same way.
_s16_count="$(grep -c '^\s*\$COMPOSE \$_PROFILE_FLAG \$_DEPLOY_PROFILE build --no-cache$' "$asb_sh" || true)"
_s16_bare="$(grep -c '^\s*\$COMPOSE build --no-cache$' "$asb_sh" || true)"
check "S16: asb rebuild/clean-rebuild build with \$_PROFILE_FLAG (voice-gateway included)" \
    "$([[ "$_s16_count" -ge 2 && "$_s16_bare" -le 1 ]] && echo true || echo false)" \
    "profiled build calls=${_s16_count} (need >=2), bare build calls=${_s16_bare} (only the plain 'build' command may be bare)"

# S17: run-standalone.sh (Hermes) resource caps: prod keeps 3g/1.5, dev gets
# 2g/1.0, explicit AGENTSHROUD_HERMES_MEMORY/CPUS override both. Behavioral:
# run the real block extracted from the script. Also confirms `docker run`
# consumes the variables rather than literals.
_s17_block="$(sed -n '/^# BEGIN hermes resource caps$/,/^# END hermes resource caps$/p' "$hermes_run_sh")"
_s17_prod="$(AGENTSHROUD_ENV=prod bash -c "$_s17_block"$'\n''printf "%s/%s" "$HERMES_MEMORY" "$HERMES_CPUS"')"
_s17_dev="$(AGENTSHROUD_ENV=dev bash -c "$_s17_block"$'\n''printf "%s/%s" "$HERMES_MEMORY" "$HERMES_CPUS"')"
_s17_ovr="$(AGENTSHROUD_ENV=dev AGENTSHROUD_HERMES_MEMORY=1500m AGENTSHROUD_HERMES_CPUS=0.75 bash -c "$_s17_block"$'\n''printf "%s/%s" "$HERMES_MEMORY" "$HERMES_CPUS"')"
_s17_uses_vars="$(grep -c -- '--memory "${HERMES_MEMORY}"' "$hermes_run_sh" || true)"
check "S17: run-standalone.sh (Hermes): caps prod 3g/1.5, dev 2g/1.0, env override honoured" \
    "$([[ -n "$_s17_block" && "$_s17_prod" == "3g/1.5" && "$_s17_dev" == "2g/1.0" && "$_s17_ovr" == "1500m/0.75" && "$_s17_uses_vars" -ge 1 ]] && echo true || echo false)" \
    "prod='${_s17_prod}' dev='${_s17_dev}' override='${_s17_ovr}' docker-run-uses-var=${_s17_uses_vars}"

# S18: `asb rebuild` exits with post-deploy-check's failure code (it used to
# `|| true` and report success on DEPLOY FAILED, 2026-10-17). Behavioral: run
# the real block against a stub check that fails with rc=3. `asb up` propagates
# too (2026-12-07), except `up hermes`, which sunday-upgrade-apply.sh calls and
# judges by container state (behaviour covered by T49 in test-sunday-upgrade-scan.sh).
_s18_block="$(sed -n '/^    _pdc_rc=0$/,/^    fi$/p' "$asb_sh")"
_s18_tmp="$(mktemp -d)"; mkdir -p "$_s18_tmp/scripts"
printf '#!/bin/bash\nexit 3\n' > "$_s18_tmp/scripts/post-deploy-check.sh"
_s18_rc=0; REPO_DIR="$_s18_tmp" bash -c "$_s18_block" >/dev/null 2>&1 || _s18_rc=$?
printf '#!/bin/bash\nexit 0\n' > "$_s18_tmp/scripts/post-deploy-check.sh"
_s18_ok_rc=0; REPO_DIR="$_s18_tmp" bash -c "$_s18_block" >/dev/null 2>&1 || _s18_ok_rc=$?
rm -rf "$_s18_tmp"
_s18_true="$(grep -c 'post-deploy-check.sh" || true' "$asb_sh" || true)"
check "S18: asb rebuild/up propagate a failed post-deploy-check" \
    "$([[ -n "$_s18_block" && "$_s18_rc" -eq 3 && "$_s18_ok_rc" -eq 0 && "$_s18_true" -eq 0 ]] && echo true || echo false)" \
    "fail-rc=${_s18_rc} (want 3) ok-rc=${_s18_ok_rc} (want 0) '|| true' calls left=${_s18_true} (want 0)"

# S19: post-deploy-check waits 600s for the bot by default (cold starts took
# 5 min dev / 7 min prod on 2026-10-17/18; 300s failed both healthy deploys).
_s19_wait="$(unset AGENTSHROUD_POST_DEPLOY_BOT_WAIT; bash -c "$(grep '^BOT_WAIT_SECS=' "$REPO/scripts/post-deploy-check.sh")"$'\n''echo "$BOT_WAIT_SECS"')"
check "S19: post-deploy-check default bot wait is 600s" \
    "$([[ "$_s19_wait" == "600" ]] && echo true || echo false)" "BOT_WAIT_SECS='${_s19_wait}'"

# S20: clamd runs under a restart loop in both containers (a memcg OOM kill
# left the gateway without clamd, 2026-10-18), and nothing probes the
# /var/run/clamav socket path that clamd.conf never uses.
_s20_sup=0
for _f in "$REPO/docker/scripts/gateway-start.sh" "$REPO/docker/scripts/start-agentshroud.sh"; do
    grep -q 'clamd --config-file=/etc/clamav/clamd.conf --foreground' "$_f" && grep -q 'while :; do' "$_f" && _s20_sup=$((_s20_sup + 1))
done
_s20_bad="$( { grep -rln 'run/clamav/clamd.ctl' "$REPO/gateway" "$REPO/docker/scripts" --include='*.py' --include='*.sh' 2>/dev/null || true; } | { grep -v '/tests/' || true; } | wc -l | tr -d ' ')"
check "S20: clamd supervised in gateway + bot; no /var/run/clamav socket probes" \
    "$([[ "$_s20_sup" -eq 2 && "$_s20_bad" -eq 0 ]] && echo true || echo false)" \
    "supervised=${_s20_sup}/2 files-probing-wrong-path=${_s20_bad}"

# S21: check-vendor-compat.sh bind-mounts the A2A-enabled /opt/data from a dir
# under $HOME. Colima shares only the home directory with its VM; from $TMPDIR
# (/var/folders/...) the container got an empty /opt/data, A2A was never
# enabled, and step 5 failed Hermes v0.22.2 (10-18) and v0.22.5 (10-23) although
# both answer GetTask once the config is visible.
_s21_cvc="$REPO/scripts/check-vendor-compat.sh"
_s21_dir="$(HOME=/Users/s21home TMPDIR=/var/folders/s21tmp bash -c "$(grep '^COMPAT_MOUNT_TMP=' "$_s21_cvc" || true)"$'\n''echo "${COMPAT_MOUNT_TMP:-}"')"
check "S21: compat gate mounts the candidate's /opt/data from under \$HOME, not \$TMPDIR" \
    "$([[ "$_s21_dir" == /Users/s21home/* ]] && grep -q 'a2a_data_dir="$COMPAT_MOUNT_TMP/' "$_s21_cvc" && ! grep -qE -- '-v "\$COMPAT_TMP' "$_s21_cvc" && echo true || echo false)" \
    "COMPAT_MOUNT_TMP='${_s21_dir}'"

# S22: both pre-gateway `openclaw doctor --fix` repairs trigger on OpenClaw
# 2026.10.6's actual pending-migration output, and run the image's own binary.
# 10.6's doctor prints "Doctor stopped because a state migration refused to
# continue" (agent DB schema 24 -> session-identity migration) and "Config
# unavailable" — neither matched the old pattern, so the repair never ran and
# the gateway exited on every boot (dev, 2026-10-25: 9 restarts, rollback).
# The runtime volume still holds the PREVIOUS release until init reseeds it
# (after these checks), so a bare `openclaw` ran the old binary's doctor.
_s22_ok=true _s22_detail=""
for _s22_f in "$REPO/docker/scripts/start-agentshroud.sh" "$REPO/docker/scripts/init-openclaw-config.sh"; do
    _s22_re="$(grep -o 'grep -qiE "[^"]*doctor --fix[^"]*"' "$_s22_f" | head -1 | sed -E 's/^grep -qiE "(.*)"$/\1/')"
    for _s22_msg in \
        'Doctor stopped because a state migration refused to continue. Resolve the reported migration failure before retrying.' \
        'Config warnings: /home/node/.openclaw/openclaw.json: Config unavailable; using environment and default agent directory settings.' \
        'Legacy session store requires migration'; do
        if [[ -z "$_s22_re" ]] || ! printf '%s' "$_s22_msg" | grep -qiE "$_s22_re"; then
            _s22_ok=false; _s22_detail+="$(basename "$_s22_f") misses: ${_s22_msg:0:40}…; "
        fi
    done
    if printf '%s' "Healthy. No issues found." | grep -qiE "${_s22_re:-.}"; then
        _s22_ok=false; _s22_detail+="$(basename "$_s22_f") fires on a clean doctor; "
    fi
    if grep -qE '\$\(openclaw doctor' "$_s22_f" || ! grep -q '_oc_image_bin="/usr/local/bin/openclaw"' "$_s22_f"; then
        _s22_ok=false; _s22_detail+="$(basename "$_s22_f") doctor not pinned to image binary; "
    fi
done
_s22_init="$REPO/docker/scripts/init-openclaw-config.sh"
_s22_seed="$(grep -n 'npm install -g "openclaw@' "$_s22_init" | head -1 | cut -d: -f1)"
_s22_cli="$(grep -nE '"\$\{?_oc_image_bin\}?" doctor|\$\{_openclaw_bin\}|openclaw config set' "$_s22_init" | head -1 | cut -d: -f1)"
if [[ -z "$_s22_seed" || -z "$_s22_cli" || "$_s22_seed" -ge "$_s22_cli" ]]; then
    _s22_ok=false; _s22_detail+="init reseeds runtime volume (line ${_s22_seed:-?}) after first CLI use (line ${_s22_cli:-?}); "
fi
check "S22: pre-gateway doctor repair detects 2026.10.6 migrations, uses image binary" \
    "$_s22_ok" "$_s22_detail"

# S23: wazuh-agent turns off agentd's own log rotation. The container is
# read_only and /var/ossec/logs/wazuh is not writable, so the first midnight
# rotation crashed agentd on dev AND prod (2026-10-27 00:00:10, "(1107): Could
# not create directory 'logs/wazuh/2026' ... Read-only file system"). The
# override must be (re)applied by the ENTRYPOINT, not baked into the image:
# local_internal_options.conf lives in the persistent wazuh-agent-etc volume,
# which an image change never reaches. Any earlier rotate_log line is dropped
# first so restarts never stack duplicates or keep a conflicting value.
_s23_df="$REPO/docker/wazuh-agent/Dockerfile"
_s23_ep="$(grep '^ENTRYPOINT' "$_s23_df" || true)"
_s23_ok=true; _s23_detail=""
case "$_s23_ep" in
    *"echo monitord.rotate_log=0"*) ;;
    *) _s23_ok=false; _s23_detail+="ENTRYPOINT does not write monitord.rotate_log=0; " ;;
esac
case "$_s23_ep" in
    *"/var/ossec/etc/local_internal_options.conf"*) ;;
    *) _s23_ok=false; _s23_detail+="ENTRYPOINT does not target the etc volume's local_internal_options.conf; " ;;
esac
case "$_s23_ep" in
    *"grep -v '^monitord.rotate_log='"*) ;;
    *) _s23_ok=false; _s23_detail+="ENTRYPOINT does not drop existing rotate_log lines; " ;;
esac
case "$_s23_ep" in
    *"rotate_log"*"exec /var/ossec/bin/wazuh-agentd"*) ;;
    *) _s23_ok=false; _s23_detail+="override not applied before agentd starts; " ;;
esac
check "S23: wazuh-agent ENTRYPOINT disables agentd log rotation in the etc volume" \
    "$_s23_ok" "$_s23_detail"

# S24: every build-time download (`curl -sSfL`) retries. 2026-11-08: GitHub's
# release-asset CDN returned 504 for the pinned cosign/trivy/syft assets, the
# gateway build died at its first fetch, and each of three apply attempts cost
# ~26 minutes of rebuilding before failing again. One failed request must not
# end a build. --retry-all-errors is needed because curl's default retries
# skip HTTP errors once -f has turned them into failures.
_s24_ok=true; _s24_detail=""
for _s24_df in gateway/Dockerfile docker/bots/openclaw/Dockerfile \
               docker/Dockerfile.agentshroud docker/wazuh-agent/Dockerfile; do
    _s24_bad="$(grep -n 'curl -sSfL' "$REPO/$_s24_df" | grep -v -- '--retry-all-errors' || true)"
    if [ -n "$_s24_bad" ]; then
        _s24_ok=false; _s24_detail+="${_s24_df}: $(printf '%s' "$_s24_bad" | cut -d: -f1 | tr '\n' ' '); "
    fi
done
check "S24: Dockerfile release downloads retry transient HTTP errors" \
    "$_s24_ok" "$_s24_detail"

# S25: the doctor-repair trigger must still fire when doctor prints a lot. Both
# scripts run under `set -o pipefail`; `printf ... | grep -q` exits on the first
# match, printf takes SIGPIPE and the `if` reads false. 2026.12.17's doctor
# printed ~87 KB, so the post-seed repair was silently skipped and every model
# call failed with AUTH_PROFILE_MIGRATION_REQUIRED (dev, 2026-12-21).
_s25_ok=true; _s25_detail=""
for _s25_f in "$REPO/docker/scripts/init-openclaw-config.sh" "$REPO/docker/scripts/start-agentshroud.sh"; do
    _s25_cond="$(grep -E '^[[:space:]]*if .*grep -qiE "[^"]*doctor --fix' "$_s25_f" | head -1 | sed -E 's/^[[:space:]]*if //; s/; then[[:space:]]*$//')"
    if [ -z "$_s25_cond" ] || ! bash -c '
        set -euo pipefail
        _doctor_status="requires legacy credential migration"$'"'"'\n'"'"'"$(head -c 300000 /dev/zero | tr "\0" x | fold -w 100)"
        _cfg_doctor_status="$_doctor_status"
        if eval "$1"; then exit 0; else exit 1; fi' _ "$_s25_cond"; then
        _s25_ok=false; _s25_detail+="$(basename "$_s25_f") misses a match in large doctor output; "
    fi
done
check "S25: doctor-repair trigger fires on large doctor output under pipefail" \
    "$_s25_ok" "$_s25_detail"

# S26: asb leaves the ephemeral secrets dir owner-only. It used to end with
# `chmod 755` on the dir and `chmod 644` on every file, so any local account
# could read every secret, and each asb up/update/Sunday run undid the owner's
# chmod 600 + per-user ACL (prod, 2026-12-23). Colima's virtiofs bind-mounts a
# 600 file fine for container uids 0/1001/10000/65534 (checked on dev the same
# day), so the relaxation is not needed. Behavioral: run the real function from
# scripts/asb on a temp dir, with an optional readers file naming this user.
_s26_block="$(sed -n '/^# BEGIN lock-down-secrets$/,/^# END lock-down-secrets$/p' "$asb_sh")"
_s26_mode() { stat -c '%a' "$1" 2>/dev/null || stat -f '%Lp' "$1"; }  # GNU first: GNU `stat -f` means filesystem status
_s26_seed() {  # a secrets dir with the old world-readable modes
    printf 'x' > "$1/gateway_password.txt"; chmod 644 "$1/gateway_password.txt"
    printf 'secrets: {}\n' > "$1/docker-compose.secrets-override.yml"; chmod 644 "$1/docker-compose.secrets-override.yml"
    chmod 755 "$1"
}
# (a) no readers file: plain owner-only modes.
_s26_dir="$(mktemp -d)"; _s26_home="$(mktemp -d)"; _s26_seed "$_s26_dir"
( eval "$_s26_block"; HOME="$_s26_home" ASB_SECRETS_READ_ACL_USER= _lock_ephemeral_secrets "$_s26_dir" ) >/dev/null 2>&1 || true
_s26_got="$(_s26_mode "$_s26_dir")|$(_s26_mode "$_s26_dir/gateway_password.txt")|$(_s26_mode "$_s26_dir/docker-compose.secrets-override.yml")"
_s26_ok=false
[[ -n "$_s26_block" && "$_s26_got" == "700|600|600" ]] && _s26_ok=true
check "S26: asb _lock_ephemeral_secrets makes the secrets dir 700 and its files 600" \
    "$_s26_ok" "expected '700|600|600', got '${_s26_got}'"
rm -rf "$_s26_dir" "$_s26_home"
# (b) readers file: grants read to the named, existing accounts only; invalid
# names and unknown users are reported and skipped, never applied. Group and
# everyone still get nothing. On Linux the ACL mask shows in the group bits, so
# check the group::/other:: entries rather than the mode.
_s26_dir="$(mktemp -d)"; _s26_home="$(mktemp -d)"; _s26_seed "$_s26_dir"
_s26_me="$(id -un)"
mkdir -p "$_s26_home/.agentshroud"
printf '# comment line\n\n%s\nnot a valid name!\nno-such-user-s26\n' "$_s26_me" > "$_s26_home/.agentshroud/secrets-readers"
_s26_out="$(
    eval "$_s26_block"
    HOME="$_s26_home" ASB_SECRETS_READ_ACL_USER= _lock_ephemeral_secrets "$_s26_dir" 2>&1
)" || true
_s26_acl=false; _s26_acl_detail=""
if [[ "$(uname -s)" == "Darwin" ]]; then
    ls -le "$_s26_dir/gateway_password.txt" | grep -q "user:${_s26_me} allow read" \
        && ls -led "$_s26_dir" | grep -q "user:${_s26_me} allow list,search" \
        && [[ "$(_s26_mode "$_s26_dir")|$(_s26_mode "$_s26_dir/gateway_password.txt")" == "700|600" ]] && _s26_acl=true
    _s26_acl_detail="no 'user:${_s26_me}' ACL on the file/dir, or modes not 700/600"
elif command -v getfacl >/dev/null 2>&1; then
    _s26_facl="$(getfacl -p "$_s26_dir/gateway_password.txt" 2>/dev/null)"
    grep -q "^user:${_s26_me}:r--" <<<"$_s26_facl" && grep -q '^group::---' <<<"$_s26_facl" \
        && grep -q '^other::---' <<<"$_s26_facl" && _s26_acl=true
    _s26_acl_detail="expected user:${_s26_me}:r--, group::---, other::--- in: ${_s26_facl//$'\n'/ }"
else
    grep -q 'WARN: setfacl not found' <<<"$_s26_out" && _s26_acl=true
    _s26_acl_detail="expected a 'setfacl not found' warning without getfacl/setfacl"
fi
grep -q "skipped invalid reader name" <<<"$_s26_out" && grep -q "skipped unknown reader 'no-such-user-s26'" <<<"$_s26_out" \
    || { _s26_acl=false; _s26_acl_detail+="; invalid/unknown readers not reported: ${_s26_out}"; }
check "S26: secrets-readers grants read to listed accounts only, skips invalid/unknown names" \
    "$_s26_acl" "$_s26_acl_detail"
chmod -R u+rwx "$_s26_dir" 2>/dev/null || true
rm -rf "$_s26_dir" "$_s26_home"

# S27: Hermes is started by run-standalone.sh (`docker run`), not compose, so
# compose's hermes environment never reaches it. config.yaml's image_gen block
# names key_env FLUX_API_KEY; without that variable in the container, Hermes's
# image plugin has no key and image generation fails (dev, 2026-12-28, after
# PR #694 set it only in docker-compose.yml).
_s27_tmpl_key="$(grep -E '^[[:space:]]*key_env:' "$REPO/docker/config/hermes/config.yaml.tmpl" | head -1 | sed -E 's/.*key_env:[[:space:]]*"?([A-Z_]+)"?.*/\1/')"
check "S27: run-standalone.sh (Hermes) passes the image_gen key_env (${_s27_tmpl_key:-none}) into the container" \
    "$([[ -n "$_s27_tmpl_key" ]] && grep -qE -- "-e ${_s27_tmpl_key}=" "$hermes_run_sh" && echo true || echo false)" \
    "no '-e ${_s27_tmpl_key}=' in run-standalone.sh"

# S28: the env-split cron pass (prod disables every OpenClaw cron job) waits
# long enough for a slow boot. 2026-12-28: a pending `openclaw doctor --fix`
# migration took ~6 min, the old 120 s wait gave up, and the pass changed
# nothing (SCRUM-857). The wait must cover at least 10 minutes.
_s28_limit="$(grep -E '_CRON_GW_WAIT_MAX=' "$start_sh" | head -1 | sed -E 's/.*_CRON_GW_WAIT_MAX="?\$\{[A-Z_]+:-([0-9]+)\}"?.*/\1/; s/.*_CRON_GW_WAIT_MAX="?([0-9]+)"?.*/\1/' || true)"
check "S28: start-agentshroud.sh cron pass waits >= 600 s for the gateway (got ${_s28_limit:-none})" \
    "$([[ "${_s28_limit:-0}" =~ ^[0-9]+$ ]] && (( _s28_limit >= 600 )) && grep -q '_gw_wait}" -lt "${_CRON_GW_WAIT_MAX}"' "$start_sh" && echo true || echo false)" \
    "cron gateway wait is missing, not wired, or under 600 s"

# S29: asb keeps the Colima docker.sock owner-only (SCRUM-882). It used to run
# `chmod g+rw` on it every time; on macOS the group is staff, so any local
# account could drive prod Docker. Behavioral: run the real function from
# scripts/asb on a real socket seeded with the old group-rw mode; a readers
# file grants named, existing accounts a per-user ACL, never group or everyone.
_s29_block="$(sed -n '/^# BEGIN lock-down-docker-sock$/,/^# END lock-down-docker-sock$/p' "$asb_sh")"
_s29_mode() { stat -c '%a' "$1" 2>/dev/null || stat -f '%Lp' "$1"; }
_s29_dir="$(mktemp -d)"; _s29_home="$(mktemp -d)"; _s29_sock="$_s29_dir/docker.sock"
python3 -c 'import socket,sys; socket.socket(socket.AF_UNIX).bind(sys.argv[1])' "$_s29_sock"
chmod 660 "$_s29_sock"
( eval "$_s29_block"; HOME="$_s29_home" _lock_colima_sock "$_s29_sock" ) >/dev/null 2>&1 || true
_s29_got="$(_s29_mode "$_s29_sock")"
check "S29: asb _lock_colima_sock makes docker.sock owner-only (600)" \
    "$([[ -n "$_s29_block" && -S "$_s29_sock" && "$_s29_got" == "600" ]] && echo true || echo false)" \
    "expected 600 on a socket, got '${_s29_got}' (block found: $([[ -n "$_s29_block" ]] && echo yes || echo no))"
check "S29: asb no longer widens docker.sock with chmod g+rw" \
    "$(grep -qE 'chmod[[:space:]]+g\+rw[^#]*docker\.sock|chmod[[:space:]]+g\+rw[[:space:]]+"\$_COLIMA_SOCK"' "$asb_sh" && echo false || echo true)" \
    "scripts/asb still runs chmod g+rw on the Colima socket"
# (b) readers file: per-user rw ACL for the named, existing account only.
_s29_me="$(id -un)"; mkdir -p "$_s29_home/.agentshroud"
printf '# comment\n%s\nnot a valid name!\nno-such-user-s29\n' "$_s29_me" > "$_s29_home/.agentshroud/docker-sock-readers"
_s29_out="$( eval "$_s29_block"; HOME="$_s29_home" _lock_colima_sock "$_s29_sock" 2>&1 )" || true
_s29_acl=false
if [[ "$(uname -s)" == "Darwin" ]]; then
    ls -le "$_s29_sock" | grep -q "user:${_s29_me} allow read,write" \
        && [[ "$(ls -le "$_s29_sock" | grep -c "user:${_s29_me} allow")" == "1" ]] \
        && [[ "$(_s29_mode "$_s29_sock")" == "600" ]] && _s29_acl=true
elif command -v getfacl >/dev/null 2>&1; then
    _s29_facl="$(getfacl -p "$_s29_sock" 2>/dev/null)"
    grep -q "^user:${_s29_me}:rw-" <<<"$_s29_facl" && grep -q '^group::---' <<<"$_s29_facl" \
        && grep -q '^other::---' <<<"$_s29_facl" && _s29_acl=true
else
    grep -q 'WARN: setfacl not found' <<<"$_s29_out" && _s29_acl=true
fi
grep -q "skipped invalid reader name" <<<"$_s29_out" && grep -q "skipped unknown reader 'no-such-user-s29'" <<<"$_s29_out" || _s29_acl=false
check "S29: docker-sock-readers grants a per-user ACL only to valid, existing accounts" \
    "$_s29_acl" "ACL missing/duplicated, socket not 600, or bad names not reported: ${_s29_out//$'\n'/ }"
rm -rf "$_s29_dir" "$_s29_home"

# ── Summary ────────────────────────────────────────────────────────────────
echo ""
total=$(( pass + fail ))
echo "${total} assertions: ${pass} passed, ${fail} failed"
echo ""

[[ "$fail" -eq 0 ]]
