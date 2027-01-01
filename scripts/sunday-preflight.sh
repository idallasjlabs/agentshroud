#!/usr/bin/env bash
# sunday-preflight.sh — every need of the unattended Sunday upgrade, checked in
# seconds, before the run spends a minute on anything (PM order
# 2026-12-30-agentshroud-sunday-ready, decision 99, SCRUM-842).
#
# Read-only: it writes nothing, starts nothing and reads no secret (the Claude
# credential is checked by its Keychain item NAME only). Safe for the PM to run
# any day: `bash scripts/sunday-preflight.sh`. The launcher runs it after the
# VM-network stage and stops with exit 11 on the first FAIL.
#
# One line per need: "PASS <need>: <evidence>" or "FAIL <need>: <what to do>".
# Exit 0 when every need passes; exit 1 after the first FAIL (later needs are
# not checked: the first failure is the one to fix).
#
# Options:
#   --repo DIR          checkout to check (default: this script's repo)
#   --handoff DIR       shared handoff dir (default: $SUNDAY_HANDOFF_DIR or
#                       /Users/Shared/agentshroud-sunday)
#   --claude-json FILE  Claude Code's per-user state (default: ~/.claude.json)
#   --skip-live         skip the checks that need Docker, Colima, the network
#                       or the Keychain (CI and tests use this)
#
# Why each check exists (the run that taught it):
#   guard hooks       2026-12-30: #757 wired fail-closed hooks whose files were
#                     gitignored; every Bash call in the session would be denied.
#   MCP approval      2026-12-27: an unapproved project MCP server opened a dialog
#                     and the session idled 170 minutes (exit 6).
#   folder trust      2026-11-29: the trust dialog held five dev fires 170 min.
#   impact marker     require_impact_analysis.sh blocks `git push`/`gh pr create`
#                     when .impact-analysis-required exists; the dev run pushes.
#   python3 rules     decision 87: without SUNDAY_UPGRADE_AUTON the session may
#                     run only the two committed python3 entry points.
#   report edit rules 2026-12-29: the session could not update its own report.
#   docker disk       2026-12-29 06:00: the 25 GiB storage guard blocked the build.

set -uo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
HANDOFF="${SUNDAY_HANDOFF_DIR:-/Users/Shared/agentshroud-sunday}"
CLAUDE_JSON="${HOME}/.claude.json"
SKIP_LIVE=0
MIN_DOCKER_GIB="${SUNDAY_PREFLIGHT_MIN_DOCKER_GIB:-25}"
MIN_HOST_GIB="${SUNDAY_PREFLIGHT_MIN_HOST_GIB:-10}"

while [ $# -gt 0 ]; do
  case "$1" in
    --repo)        REPO="$2"; shift 2 ;;
    --handoff)     HANDOFF="$2"; shift 2 ;;
    --claude-json) CLAUDE_JSON="$2"; shift 2 ;;
    --skip-live)   SKIP_LIVE=1; shift ;;
    -h|--help)     sed -n '2,30p' "$0"; exit 0 ;;
    *) echo "FAIL arguments: unknown option $1"; exit 2 ;;
  esac
done

pass() { printf 'PASS %s: %s\n' "$1" "$2"; }
fail() { printf 'FAIL %s: %s\n' "$1" "$2"; exit 1; }
_t() { if command -v timeout >/dev/null 2>&1; then timeout "$@"; else shift; "$@"; fi; }

cd "$REPO" 2>/dev/null || fail "checkout" "$REPO does not exist"

# 1. Tools the launcher and the session call.
missing=""
TOOLS="${SUNDAY_PREFLIGHT_TOOLS:-git jq tmux claude gh python3}"   # tests narrow this
for b in $TOOLS; do command -v "$b" >/dev/null 2>&1 || missing="$missing $b"; done
[ "$SKIP_LIVE" = 1 ] || for b in docker colima; do command -v "$b" >/dev/null 2>&1 || missing="$missing $b"; done
[ -z "$missing" ] || fail "tools" "not on PATH ($PATH):$missing"
pass "tools" "$TOOLS$([ "$SKIP_LIVE" = 1 ] || echo ' docker colima') found"

# 2. The checkout: a git repo on main, nothing tracked half-merged.
git rev-parse --git-dir >/dev/null 2>&1 || fail "checkout" "$REPO is not a git checkout"
br="$(git rev-parse --abbrev-ref HEAD)"
[ "$br" = main ] || fail "checkout" "on branch '$br'; the run needs main (git -C '$REPO' switch main)"
[ ! -e "$(git rev-parse --git-dir)/MERGE_HEAD" ] || fail "checkout" "a merge is in progress in $REPO"
pass "checkout" "$REPO on main at $(git rev-parse --short HEAD)"

# 3. Mission prompt and the run's own scripts.
for f in prompts/sunday-upgrade.md scripts/sunday-upgrade.sh scripts/sunday-upgrade-apply.sh scripts/lib/sunday-scan.sh; do
  [ -f "$f" ] || fail "run files" "$f is missing"
done
pass "run files" "prompt, launcher, apply script and library present"

# 4. Where the run writes: the handoff dir and reports/.
[ -d "$HANDOFF" ] && [ -w "$HANDOFF" ] || fail "handoff dir" "$HANDOFF missing or not writable by $(whoami)"
{ [ -d reports/sunday ] && [ -w reports/sunday ]; } || [ -w reports ] || fail "write paths" "reports/ is not writable by $(whoami)"
pass "write paths" "$HANDOFF and reports/ writable"

# 5. Guard hooks: every hook command in .claude/settings.json must point at a
#    file that exists, is executable and allows a harmless command. A missing
#    or crashing guard is wired fail-closed and denies every Bash call.
settings=".claude/settings.json"
[ -f "$settings" ] || fail "settings" "$settings is missing"
jq -e . "$settings" >/dev/null 2>&1 || fail "settings" "$settings is not valid JSON"
hooks="$(jq -r '.. | objects | .command? // empty' "$settings" | grep -oE 'claude-hooks/[A-Za-z0-9_.-]+\.sh' | sort -u)"
[ -n "$hooks" ] || fail "guard hooks" "no claude-hooks referenced in $settings"
probe='{"tool_name":"Bash","tool_input":{"command":"ls"}}'
for h in $hooks; do
  p=".claude/scripts/$h"
  [ -f "$p" ] || fail "guard hooks" "$p is wired in $settings but missing (re-run llm-init, then commit it)"
  [ -x "$p" ] || fail "guard hooks" "$p is not executable"
  printf '%s' "$probe" | CLAUDE_PROJECT_DIR="$REPO" bash "$p" >/dev/null 2>&1 \
    || fail "guard hooks" "$p refuses a harmless 'ls' (exit $?); every Bash call in the session would be denied"
done
grep -q 'guard_lib.sh' .claude/scripts/claude-hooks/*.sh 2>/dev/null && { [ -f .claude/scripts/claude-hooks/guard_lib.sh ] || fail "guard hooks" "guard_lib.sh is sourced but missing"; }
pass "guard hooks" "$(printf '%s\n' "$hooks" | wc -l | tr -d ' ') wired hooks present, executable, allow 'ls'"

# 6. Impact-analysis gate: would block the dev run's git push / gh pr create.
[ ! -e .impact-analysis-required ] || fail "impact gate" ".impact-analysis-required exists: require_impact_analysis.sh will block the run's git push and gh pr create"
pass "impact gate" "no .impact-analysis-required marker"

# 6b. Half-live credential wiring (SCRUM-869, 2026-12-30): the gateway sends
#     bots.openclaw.api_key_secret (live agentshroud.yaml) as the bearer to
#     OpenClaw's HTTP API; OpenClaw expects the secret file its compose
#     OPENCLAW_GATEWAY_PASSWORD_FILE names. If the two differ, the recreate the
#     run does breaks every gateway -> OpenClaw call. Checked when both exist.
compose_file="docker/docker-compose.yml"
live_yaml="${SUNDAY_PREFLIGHT_LIVE_YAML:-agentshroud.yaml}"
if [ -f "$compose_file" ] && [ -f "$live_yaml" ]; then
  oc_compose="$(sed -nE 's#^[[:space:]]*-?[[:space:]]*OPENCLAW_GATEWAY_PASSWORD_FILE[=:][[:space:]]*"?([^"[:space:]]+)"?.*#\1#p' "$compose_file" | head -1)"
  oc_compose="${oc_compose##*/}"
  oc_yaml="$(awk '
    /^[^[:space:]#]/ { inbots = ($0 ~ /^bots:/); inoc = 0; next }
    inbots && /^  [A-Za-z0-9_-]+:/ { inoc = ($0 ~ /^  openclaw:/); next }
    inbots && inoc && /^[[:space:]]+api_key_secret:/ {
      v = $0; sub(/^[^:]*:[[:space:]]*/, "", v); sub(/[[:space:]]*#.*/, "", v); gsub(/["\047]/, "", v); print v; exit }
  ' "$live_yaml")"
  if [ -n "$oc_compose" ]; then
    [ "$oc_compose" = "${oc_yaml:-openclaw_api_key}" ] \
      || fail "credential wiring" "compose gives OpenClaw secret '$oc_compose' but $live_yaml bots.openclaw.api_key_secret is '${oc_yaml:-<unset>}': the recreate would refuse every gateway -> OpenClaw call; finish or hold the going-live first"
    pass "credential wiring" "OpenClaw compose secret and live api_key_secret agree ($oc_compose)"
  fi
fi

# 7. Permissions the session needs when --allowedTools is not passed.
if [ "${SUNDAY_UPGRADE_AUTON:-0}" = 1 ]; then
  pass "permissions" "SUNDAY_UPGRADE_AUTON=1: the launcher passes --allowedTools Bash,Read,Edit,Write,Glob,Grep"
else
  for r in "Edit(reports/upgrade-*.md)" "Edit(reports/sunday/**)" "Bash(python3 scripts/discover_upstream_versions.py:*)" "Bash(python3 scripts/triage-cve-mitigations.py:*)"; do
    jq -e --arg r "$r" '.permissions.allow | index($r)' "$settings" >/dev/null || fail "permissions" "$settings lacks $r, which the session needs without SUNDAY_UPGRADE_AUTON"
  done
  pass "permissions" "report Edit rules and both python3 entry points allowed"
fi

# 8. Dialogs nobody answers: folder trust and project MCP approval.
[ -f "$CLAUDE_JSON" ] || fail "folder trust" "$CLAUDE_JSON missing: start claude once in $REPO and accept the trust dialog"
trust="$(jq -r --arg k "$REPO" '.projects[$k].hasTrustDialogAccepted // false' "$CLAUDE_JSON" 2>/dev/null)"
[ "$trust" = true ] || fail "folder trust" "$REPO is not trusted for $(whoami): start claude once there and accept the dialog"
pass "folder trust" "$REPO trusted"
if [ -f .mcp.json ]; then
  all="$(jq -r '.enableAllProjectMcpServers // false' .claude/settings.local.json 2>/dev/null || echo false)"
  if [ "$all" != true ]; then
    # Answered = enabled OR disabled. The dialog is only for "pending" servers;
    # a disabledMcpjsonServers entry puts a server in the "Rejected" state
    # (code.claude.com/docs/en/mcp), so it opens no dialog. 2027-01-01: safari
    # was disabled and this check falsely failed, which would have stopped Sunday.
    approved="$( { jq -r '.enabledMcpjsonServers[]?, .disabledMcpjsonServers[]?' .claude/settings.local.json 2>/dev/null
                   jq -r --arg k "$REPO" '.projects[$k] | (.enabledMcpjsonServers[]?, .disabledMcpjsonServers[]?)' "$CLAUDE_JSON" 2>/dev/null; } | sort -u)"
    unapproved=""
    for s in $(jq -r '.mcpServers | keys[]' .mcp.json); do
      printf '%s\n' "$approved" | grep -qxF "$s" || unapproved="$unapproved $s"
    done
    [ -z "$unapproved" ] || fail "MCP approval" "project servers not approved for $(whoami):$unapproved — the session would open the 'new MCP servers' dialog (12-27 failure)"
  fi
  pass "MCP approval" "every .mcp.json server answered (enabled or disabled)"
fi

[ "$SKIP_LIVE" = 1 ] && { echo "OK   preflight: all file checks passed (live checks skipped)"; exit 0; }

# 9. Claude Code can sign in without a browser: credential item present (name only).
security find-generic-password -s "Claude Code-credentials" >/dev/null 2>&1 \
  || [ -f "$HOME/.claude/.credentials.json" ] \
  || fail "claude credential" "no 'Claude Code-credentials' Keychain item for $(whoami): run claude once and sign in"
pass "claude credential" "Keychain item present (value not read)"

# 10. GitHub CLI signed in (dev pushes and opens the PR; both read checks).
_t 20 gh auth status >/dev/null 2>&1 || fail "gh auth" "gh auth status failed for $(whoami)"
pass "gh auth" "signed in"

# 11. Docker reachable, with build headroom inside the VM.
_t 20 docker info >/dev/null 2>&1 || fail "docker" "docker info failed (DOCKER_HOST=${DOCKER_HOST:-unset}); is Colima running?"
avail_k="$(_t 30 colima ssh -- df -Pk /var/lib/docker 2>/dev/null | awk 'NR==2{print $4}')"
[ -n "$avail_k" ] || fail "docker disk" "could not read free space of /var/lib/docker inside the Colima VM"
avail_g=$((avail_k / 1048576))
# The apply empties the build cache before it refuses (#728), so reclaimable
# build cache counts toward the floor; images and volumes do not (deleting them
# is the owner's call).
cache_g="$(_t 20 docker system df --format '{{.Type}} {{.Reclaimable}}' 2>/dev/null \
  | awk '/^Build Cache/{v=$3; u=v; gsub(/[0-9.]/,"",u); gsub(/[^0-9.]/,"",v);
         if (u ~ /^T/) v*=1024; else if (u ~ /^M/) v/=1024; else if (u ~ /^k/) v/=1048576; else if (u ~ /^B/) v=0;
         printf "%d", v}')"
cache_g="${cache_g:-0}"
[ $((avail_g + cache_g)) -ge "$MIN_DOCKER_GIB" ] \
  || fail "docker disk" "${avail_g} GiB free + ${cache_g} GiB build cache in the VM, need ${MIN_DOCKER_GIB}: free space before Sunday (the apply refuses below 25)"
pass "docker disk" "${avail_g} GiB free + ${cache_g} GiB reclaimable build cache in the Colima VM (floor ${MIN_DOCKER_GIB})"
host_k="$(df -Pk "$REPO" | awk 'NR==2{print $4}')"
host_g=$((host_k / 1048576))
[ "$host_g" -ge "$MIN_HOST_GIB" ] || fail "host disk" "${host_g} GiB free on the volume holding $REPO, need ${MIN_HOST_GIB}"
pass "host disk" "${host_g} GiB free on the volume holding the checkout"

# 12. Outbound network from inside the VM (builds pull bases and packages).
code="$(_t 20 colima ssh -- curl -s -m 10 -o /dev/null -w '%{http_code}' https://registry-1.docker.io/v2/ 2>/dev/null)"
case "$code" in 2??|3??|401) pass "VM egress" "registry-1.docker.io answered $code" ;;
  *) fail "VM egress" "the Colima VM cannot reach registry-1.docker.io (got '${code:-nothing}')" ;; esac

echo "OK   preflight: every need passed"
exit 0
