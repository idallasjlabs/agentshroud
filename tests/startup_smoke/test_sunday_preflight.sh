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
#   F6b. a server listed in disabledMcpjsonServers has been answered (no dialog)
#        → PASS; in settings.local.json and in ~/.claude.json (2027-01-01: safari).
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
#   H1. no hold file → sunday_hold_check returns 0 and prints nothing (SCRUM-896).
#   H2. a hold with a reason and a future until= date → returns 1, prints both.
#   H3. a hold whose until= date is today still holds.
#   H4. a hold whose until= date has passed → returns 3 (lapsed), the run goes on.
#   H5. a hold with no until= date, or no reason → returns 2 (invalid).
#   H6. another account's hold file does not hold this account.
#   L3. the launcher checks the hold after the read-only catch-up test and
#       before any fetch or session, exiting 12 when held and 13 when invalid.
#   L4. exits 12 and 13 have their own owner-notice text.
#   L5. the launcher's own hold block, run under set -euo pipefail, exits 12
#       when held, 13 when invalid, and falls through (0) with no hold.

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

D="$TMP/f6b"; make_fixture "$D"; printf '{"enabledMcpjsonServers":["alpha"],"disabledMcpjsonServers":["beta"]}\n' > "$D/.claude/settings.local.json"
out="$(run_pf "$D" SUNDAY_UPGRADE_AUTON=1)" && ok "F6b disabled server in settings.local.json counts as answered" || bad "F6b disabled server (settings.local.json) counts as answered" "$out"
D="$TMP/f6c"; make_fixture "$D"; printf '{"enabledMcpjsonServers":["alpha"]}\n' > "$D/.claude/settings.local.json"
printf '{"projects":{"%s":{"hasTrustDialogAccepted":true,"disabledMcpjsonServers":["beta"]}}}\n' "$D" > "$D/claude.json"
out="$(run_pf "$D" SUNDAY_UPGRADE_AUTON=1)" && ok "F6c disabled server in ~/.claude.json counts as answered" || bad "F6c disabled server (~/.claude.json) counts as answered" "$out"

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

# H1-H6: the hold file (SCRUM-896). A hold is a file, so a login cannot undo it.
HD="$TMP/hold"; mkdir -p "$HD"
hold() { env -i PATH="/usr/bin:/bin" bash -c '. "$1"; sunday_hold_check "$2" "$3" "$4"' _ "$LIB" "$HD" "${2:-me}" "$1"; }
out="$(hold 2027-01-03)"; rc=$?
{ [ "$rc" -eq 0 ] && [ -z "$out" ]; } && ok "H1 no hold file: not held" || bad "H1 no hold file: not held (rc=$rc)" "$out"
printf 'reason=owner wants the run after the CVE review\nuntil=2027-01-05\n' > "$HD/HOLD-me"
out="$(hold 2027-01-03)"; rc=$?
{ [ "$rc" -eq 1 ] && printf '%s' "$out" | grep -q 'until 2027-01-05: owner wants the run after the CVE review'; } \
  && ok "H2 valid hold holds, with reason and date" || bad "H2 valid hold holds (rc=$rc)" "$out"
out="$(hold 2027-01-05)"; rc=$?
[ "$rc" -eq 1 ] && ok "H3 hold still holds on its until= date" || bad "H3 hold holds on its until= date (rc=$rc)" "$out"
out="$(hold 2027-01-06)"; rc=$?
{ [ "$rc" -eq 3 ] && printf '%s' "$out" | grep -q 'lapsed'; } && ok "H4 lapsed hold lets the run go on" || bad "H4 lapsed hold (rc=$rc)" "$out"
printf 'reason=no date given\n' > "$HD/HOLD-me"
out="$(hold 2027-01-03)"; rc=$?
{ [ "$rc" -eq 2 ] && printf '%s' "$out" | grep -q 'until='; } && ok "H5a hold with no until= date is invalid" || bad "H5a undated hold invalid (rc=$rc)" "$out"
printf 'until=2027-01-05\n' > "$HD/HOLD-me"
out="$(hold 2027-01-03)"; rc=$?
{ [ "$rc" -eq 2 ] && printf '%s' "$out" | grep -q 'reason='; } && ok "H5b hold with no reason is invalid" || bad "H5b reasonless hold invalid (rc=$rc)" "$out"
printf 'reason=x\nuntil=next week\n' > "$HD/HOLD-me"
out="$(hold 2027-01-03)"; rc=$?
[ "$rc" -eq 2 ] && ok "H5c hold with a malformed date is invalid" || bad "H5c malformed date invalid (rc=$rc)" "$out"
rm -f "$HD/HOLD-me"; printf 'reason=dev only\nuntil=2027-01-05\n' > "$HD/HOLD-agentshroud-bot"
out="$(hold 2027-01-03 me)"; rc=$?
[ "$rc" -eq 0 ] && ok "H6 another account's hold does not hold this one" || bad "H6 per-account hold (rc=$rc)" "$out"

# L3/L4: launcher wiring of the hold.
catch_line="$(grep -n 'sunday_catchup_pending "\$HANDOFF_DIR"' "$LAUNCHER" | head -1 | cut -d: -f1)"
hold_line="$(grep -n 'sunday_hold_check "\$HANDOFF_DIR"' "$LAUNCHER" | head -1 | cut -d: -f1)"
fetch_line="$(grep -n 'git fetch' "$LAUNCHER" | grep -v '^[0-9]*:[[:space:]]*#' | head -1 | cut -d: -f1)"
if [ -n "$hold_line" ] && [ -n "$catch_line" ] && [ -n "$fetch_line" ] && [ -n "$sess_line" ] \
   && [ "$catch_line" -lt "$hold_line" ] && [ "$hold_line" -lt "$fetch_line" ] && [ "$hold_line" -lt "$sess_line" ] \
   && grep -q '^    exit 12 ;;$' "$LAUNCHER" && grep -q '^    exit 13 ;;$' "$LAUNCHER"; then
  ok "L3 launcher checks the hold after catch-up, before fetch and session; exits 12/13"
else bad "L3 launcher hold wiring (catch=$catch_line hold=$hold_line fetch=$fetch_line session=$sess_line)"; fi
msg="$(env -i PATH="/usr/bin:/bin" bash -c '. "$1"; sunday_run_summary 12 "" 0 0 "HELD until 2027-01-05: x"' _ "$LIB")"
printf '%s' "$msg" | grep -q 'HELD (exit 12): HELD until 2027-01-05: x' && ok "L4a exit 12 owner notice" || bad "L4a exit 12 owner notice" "$msg"
msg="$(env -i PATH="/usr/bin:/bin" bash -c '. "$1"; sunday_run_summary 13 "" 0 0 "bad hold"' _ "$LIB")"
printf '%s' "$msg" | grep -q 'HOLD FILE INVALID (exit 13): bad hold' && ok "L4b exit 13 owner notice" || bad "L4b exit 13 owner notice" "$msg"

# L5: run the launcher's hold block itself (not a copy of its logic).
blk="$TMP/holdblock.sh"
sed -n '/^_hold_line="\$(sunday_hold_check/,/^esac$/p' "$LAUNCHER" > "$blk"
run_blk() { env -i PATH="/usr/bin:/bin" HANDOFF_DIR="$HD" TODAY=2027-01-03 RUN_REASON=test \
  bash -c 'set -euo pipefail; . "$1"; whoami() { echo me; }; . "$2"; echo "fell through: $RUN_REASON"' _ "$LIB" "$blk" 2>&1; }
rm -f "$HD"/HOLD-*
out="$(run_blk)"; r0=$?
printf 'reason=after review\nuntil=2027-01-05\n' > "$HD/HOLD-me"; out1="$(run_blk)"; r1=$?
printf 'reason=x\n' > "$HD/HOLD-me"; out2="$(run_blk)"; r2=$?
printf 'reason=old\nuntil=2027-01-01\n' > "$HD/HOLD-me"; out3="$(run_blk)"; r3=$?
if [ -s "$blk" ] && [ "$r0" -eq 0 ] && [ "$r1" -eq 12 ] && [ "$r2" -eq 13 ] && [ "$r3" -eq 0 ] \
   && printf '%s' "$out3" | grep -q 'lapsed'; then
  ok "L5 launcher hold block: none 0, held 12, invalid 13, lapsed runs on"
else bad "L5 launcher hold block (none=$r0 held=$r1 invalid=$r2 lapsed=$r3)" "$out$out1$out2$out3"; fi

echo
echo "== $pass passed, $fail failed"
[ "$fail" -eq 0 ]
