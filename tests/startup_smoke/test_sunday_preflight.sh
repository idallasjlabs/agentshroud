#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# Functional test: scripts/sunday-preflight.sh and the Sunday result file
# (PM order 2026-12-30-agentshroud-sunday-ready, items 7 and 8; SCRUM-842).
#
# Each failure case reproduces a need that cost a real Sunday run, in a fixture
# checkout, and asserts the preflight stops on it with exit 1 and a FAIL line
# naming it. Runs with --skip-live: no Docker, network or Keychain.
#
# Asserts:
#   F1. a complete fixture passes (exit 0, ends with "OK").
#   F2. a hook wired in .claude/settings.json but missing → FAIL guard hooks.
#   F3. a hook that refuses a harmless command (exit 2) → FAIL guard hooks.
#   F4. .impact-analysis-required present → FAIL impact gate.
#   F5. a .mcp.json server not approved → FAIL MCP approval (12-27 dialog).
#   F6. enableAllProjectMcpServers=true approves every server.
#   F7. folder not trusted in ~/.claude.json → FAIL folder trust.
#   F8. without SUNDAY_UPGRADE_AUTON, a missing report Edit rule → FAIL permissions.
#   F9. checkout on a branch other than main → FAIL checkout.
#   F10. the preflight stops at the FIRST failure (one FAIL line only).
#   F11. OpenClaw's compose secret differs from the live yaml's
#        bots.openclaw.api_key_secret → FAIL credential wiring (SCRUM-869).
#   F12. the two agree → PASS credential wiring.
#   R1. the result file carries started, duration_seconds, report and status,
#       and the final write copies it to last-run-<account>.json.
#   R2. a non-final write does not touch last-run-<account>.json.
#   L1. the launcher runs the preflight before the session and exits 11 on FAIL.
#   L2. exit 11 has its own owner-notice text.

set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd -P)"
PF="$ROOT/scripts/sunday-preflight.sh"
LIB="$ROOT/scripts/lib/sunday-scan.sh"
LAUNCHER="$ROOT/scripts/sunday-upgrade.sh"
pass=0; fail=0
ok()  { echo "  OK : $1"; pass=$((pass + 1)); }
bad() { echo "  BAD: $1"; [ -n "${2:-}" ] && printf '%s\n' "$2" | sed 's/^/       /'; fail=$((fail + 1)); }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# make_fixture <dir> — a checkout with everything the preflight wants.
make_fixture() {
  local d="$1"
  mkdir -p "$d/prompts" "$d/scripts/lib" "$d/reports/sunday" "$d/.claude/scripts/claude-hooks" "$d/handoff"
  : > "$d/prompts/sunday-upgrade.md"
  : > "$d/scripts/sunday-upgrade.sh"; : > "$d/scripts/sunday-upgrade-apply.sh"; : > "$d/scripts/lib/sunday-scan.sh"
  printf '#!/usr/bin/env bash\ncat >/dev/null; exit 0\n' > "$d/.claude/scripts/claude-hooks/ok_hook.sh"
  chmod 755 "$d/.claude/scripts/claude-hooks/ok_hook.sh"
  cat > "$d/.claude/settings.json" <<'JSON'
{
  "permissions": { "allow": [
    "Edit(reports/upgrade-*.md)", "Edit(reports/sunday/**)",
    "Bash(python3 scripts/discover_upstream_versions.py:*)",
    "Bash(python3 scripts/triage-cve-mitigations.py:*)" ] },
  "hooks": { "PreToolUse": [ { "matcher": "Bash", "hooks": [
    { "type": "command", "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/scripts/claude-hooks/ok_hook.sh\"" } ] } ] }
}
JSON
  printf '{"mcpServers":{"alpha":{},"beta":{}}}\n' > "$d/.mcp.json"
  printf '{"enabledMcpjsonServers":["alpha","beta"]}\n' > "$d/.claude/settings.local.json"
  printf '{"projects":{"%s":{"hasTrustDialogAccepted":true}}}\n' "$d" > "$d/claude.json"
  git -C "$d" init -q -b main && git -C "$d" -c user.email=t@t -c user.name=t commit -q --allow-empty -m init
}

# run_pf <dir> [env...] — prints output, returns the exit code.
run_pf() {
  local d="$1"; shift
  env -i PATH="$PATH" HOME="$TMP" SUNDAY_PREFLIGHT_TOOLS="git jq" "$@" \
    bash "$PF" --repo "$d" --handoff "$d/handoff" --claude-json "$d/claude.json" --skip-live 2>&1
}

expect_fail() { # <label> <dir> <need> [env...]
  local label="$1" d="$2" need="$3" out rc; shift 3
  out="$(run_pf "$d" SUNDAY_UPGRADE_AUTON=1 "$@")"; rc=$?
  if [ "$rc" -eq 1 ] && printf '%s\n' "$out" | grep -q "^FAIL ${need}:"; then ok "$label"
  else bad "$label (rc=$rc)" "$out"; fi
}

D="$TMP/f1"; make_fixture "$D"
out="$(run_pf "$D" SUNDAY_UPGRADE_AUTON=1)"; rc=$?
{ [ "$rc" -eq 0 ] && printf '%s\n' "$out" | tail -1 | grep -q '^OK'; } && ok "F1 complete fixture passes" || bad "F1 complete fixture passes (rc=$rc)" "$out"

D="$TMP/f2"; make_fixture "$D"; rm "$D/.claude/scripts/claude-hooks/ok_hook.sh"
expect_fail "F2 missing wired hook fails" "$D" "guard hooks"

D="$TMP/f3"; make_fixture "$D"; printf '#!/usr/bin/env bash\ncat >/dev/null; exit 2\n' > "$D/.claude/scripts/claude-hooks/ok_hook.sh"
expect_fail "F3 hook refusing 'ls' fails" "$D" "guard hooks"

D="$TMP/f4"; make_fixture "$D"; : > "$D/.impact-analysis-required"
expect_fail "F4 impact marker fails" "$D" "impact gate"

D="$TMP/f5"; make_fixture "$D"; printf '{"enabledMcpjsonServers":["alpha"]}\n' > "$D/.claude/settings.local.json"
expect_fail "F5 unapproved MCP server fails" "$D" "MCP approval"

D="$TMP/f6"; make_fixture "$D"; printf '{"enableAllProjectMcpServers":true}\n' > "$D/.claude/settings.local.json"
out="$(run_pf "$D" SUNDAY_UPGRADE_AUTON=1)" && ok "F6 enableAllProjectMcpServers approves all" || bad "F6 enableAllProjectMcpServers approves all" "$out"

D="$TMP/f7"; make_fixture "$D"; printf '{"projects":{}}\n' > "$D/claude.json"
expect_fail "F7 untrusted folder fails" "$D" "folder trust"

D="$TMP/f8"; make_fixture "$D"
jq '.permissions.allow -= ["Edit(reports/sunday/**)"]' "$D/.claude/settings.json" > "$D/s.json" && mv "$D/s.json" "$D/.claude/settings.json"
out="$(run_pf "$D")"; rc=$?
{ [ "$rc" -eq 1 ] && printf '%s\n' "$out" | grep -q '^FAIL permissions:.*Edit(reports/sunday/\*\*)'; } && ok "F8 missing report Edit rule fails" || bad "F8 missing report Edit rule fails (rc=$rc)" "$out"

D="$TMP/f9"; make_fixture "$D"; git -C "$D" switch -q -c feature
expect_fail "F9 branch other than main fails" "$D" "checkout"

D="$TMP/f10"; make_fixture "$D"; : > "$D/.impact-analysis-required"; printf '{"projects":{}}\n' > "$D/claude.json"
out="$(run_pf "$D" SUNDAY_UPGRADE_AUTON=1)"
[ "$(printf '%s\n' "$out" | grep -c '^FAIL')" -eq 1 ] && ok "F10 stops at the first failure" || bad "F10 stops at the first failure" "$out"

wire() { # <dir> <compose secret> <yaml secret>
  mkdir -p "$1/docker"
  printf 'services:\n  openclaw:\n    environment:\n      - OPENCLAW_GATEWAY_PASSWORD_FILE=/run/%s/%s\n' secrets "$2" > "$1/docker/docker-compose.yml"
  printf 'gateway:\n  port: 8080\nbots:\n  hermes:\n    api_key_secret: other\n  openclaw:\n    enabled: true\n    api_key_secret: %s  # bearer\n' "$3" > "$1/agentshroud.yaml"
}
D="$TMP/f11"; make_fixture "$D"; wire "$D" gateway_agent_token gateway_password
expect_fail "F11 compose/yaml credential mismatch fails" "$D" "credential wiring"
D="$TMP/f12"; make_fixture "$D"; wire "$D" gateway_password gateway_password
out="$(run_pf "$D" SUNDAY_UPGRADE_AUTON=1)"; rc=$?
{ [ "$rc" -eq 0 ] && printf '%s\n' "$out" | grep -q '^PASS credential wiring: .*(gateway_password)'; } && ok "F12 matching credential wiring passes" || bad "F12 matching credential wiring passes (rc=$rc)" "$out"

# R1/R2: the result file.
H="$TMP/handoff"; mkdir -p "$H"
env -i PATH="/usr/bin:/bin" SUNDAY_RESULT_STARTED=$(( $(date +%s) - 90 )) SUNDAY_RESULT_REPORT=reports/upgrade-2027-01-03-prod.md \
  FINISH_STATUS="ALL GREEN" bash -c '. "$1"; sunday_write_launcher_status "$2" 2027-01-03 done 0 "" 1' _ "$LIB" "$H"
last="$(ls "$H"/last-run-*.json 2>/dev/null | head -1)"
if [ -n "$last" ] && jq -e '.stage=="done" and .exit_code==0 and .final==true and (.duration_seconds>=90)
     and .report=="reports/upgrade-2027-01-03-prod.md" and .status=="ALL GREEN" and (.started|length>0)' "$last" >/dev/null; then
  ok "R1 result file has stage, exit, duration, report, status; last-run copy written"
else bad "R1 result file fields" "$(cat "$H"/*.json 2>/dev/null)"; fi
before="$(cat "$last" 2>/dev/null)"
env -i PATH="/usr/bin:/bin" bash -c '. "$1"; sunday_write_launcher_status "$2" 2027-01-04 start 0 launched' _ "$LIB" "$H"
[ "$(cat "$last")" = "$before" ] && ok "R2 non-final write leaves last-run untouched" || bad "R2 non-final write leaves last-run untouched"

# L1/L2: launcher wiring.
pf_line="$(grep -n 'scripts/sunday-preflight.sh' "$LAUNCHER" | head -1 | cut -d: -f1)"
sess_line="$(grep -n '^LAUNCHER_STAGE=session' "$LAUNCHER" | head -1 | cut -d: -f1)"
if [ -n "$pf_line" ] && [ -n "$sess_line" ] && [ "$pf_line" -lt "$sess_line" ] && grep -q '^  exit 11$' "$LAUNCHER"; then
  ok "L1 launcher runs the preflight before the session, exit 11 on FAIL"
else bad "L1 launcher runs the preflight before the session, exit 11 on FAIL"; fi
msg="$(env -i PATH="/usr/bin:/bin" bash -c '. "$1"; sunday_run_summary 11 "" 1 0 "FAIL guard hooks: x"' _ "$LIB")"
printf '%s' "$msg" | grep -q 'PREFLIGHT FAILED (exit 11): FAIL guard hooks: x' && ok "L2 exit 11 owner notice" || bad "L2 exit 11 owner notice" "$msg"

echo
echo "== $pass passed, $fail failed"
[ "$fail" -eq 0 ]
