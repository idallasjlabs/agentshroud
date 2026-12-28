#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# SCRUM-860: managed run logs. Every run of lmstudio-guard and omlx-keepwarm
# writes one dated start line and one dated result line (ok / failed /
# skipped / timed_out + reason) to a size-capped file with one older copy,
# and never writes a secret. Runs against stub binaries in a temp dir: no
# docker, no network, no LM Studio, and nothing under the real ~/Library/Logs.
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
LIB="$REPO_ROOT/scripts/lib/runlog.sh"
KEEPWARM="$REPO_ROOT/scripts/omlx-keepwarm.sh"
GUARD="$REPO_ROOT/scripts/lmstudio-guard.sh"
GUARD_PLIST="$REPO_ROOT/scripts/launchd/com.agentshroud.lmstudio-guard.plist"

PASS=0; FAIL=0
ok()  { echo "  PASS: $*"; PASS=$((PASS + 1)); }
bad() { echo "  FAIL: $*"; FAIL=$((FAIL + 1)); }

T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
STUB="$T/bin"; mkdir -p "$STUB"
export RUNLOG_DIR="$T/logs"
# Never let a stray real HOME log get written by a test run.
export HOME="$T/home"; mkdir -p "$HOME"

TS_RE='^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}[+-][0-9]{4} '

echo "== runlog.sh helper =="
if [ -f "$LIB" ]; then
  ( . "$LIB"; runlog_start demo; runlog_result ok "did the thing" )
  F="$RUNLOG_DIR/agentshroud-demo.log"
  if [ -f "$F" ] && [ "$(wc -l < "$F" | tr -d ' ')" = 2 ]; then ok "one start and one result line per run"; else bad "expected 2 lines in $F"; fi
  grep -Eq "${TS_RE}job=demo run=[0-9]+ start$" "$F" && ok "start line is dated" || bad "start line format: $(head -1 "$F" 2>/dev/null)"
  grep -Eq "${TS_RE}job=demo run=[0-9]+ result=ok reason=\"did the thing\"$" "$F" && ok "result line is dated with status and reason" || bad "result line format: $(tail -1 "$F" 2>/dev/null)"

  ( . "$LIB"; runlog_start demo; runlog_result bogus "x" )
  tail -1 "$F" | grep -q 'result=failed reason="invalid status bogus: x"' && ok "unknown status is recorded as failed" || bad "unknown status not normalised: $(tail -1 "$F")"

  ( . "$LIB"; runlog_start demo; runlog_result failed "$(printf 'line1\nAuthorization: Bearer sk-abcdefghijklmnop123 key=hunter2hunter2')" )
  L="$(tail -1 "$F")"
  if ! grep -q 'sk-abcdefghijklmnop123\|hunter2hunter2' "$F" && echo "$L" | grep -q '<REDACTED>'; then ok "tokens in a reason are masked"; else bad "secret leaked: $L"; fi
  [ "$(grep -c '^line1\|^Authorization' "$F")" = 0 ] && ok "newlines in a reason cannot forge a log line" || bad "reason newline split the line"

  export RUNLOG_MAX_BYTES=400
  for i in $(seq 1 40); do ( . "$LIB"; runlog_start cap; runlog_result ok "run $i" ); done
  C="$RUNLOG_DIR/agentshroud-cap.log"
  sz=$(wc -c < "$C" | tr -d ' ')
  if [ "$sz" -le 600 ] && [ -f "$C.1" ] && [ ! -e "$C.2" ]; then ok "capped: $sz bytes plus one older copy"; else bad "cap broken: size=$sz, .1=$([ -f "$C.1" ] && echo y || echo n), .2=$([ -e "$C.2" ] && echo y || echo n)"; fi
  tail -1 "$C" | grep -q 'reason="run 40"' && ok "newest run is in the live file" || bad "newest run missing after rotation"
  unset RUNLOG_MAX_BYTES
else
  bad "scripts/lib/runlog.sh missing"
fi

echo "== omlx-keepwarm.sh =="
cat > "$STUB/docker" <<'EOF'
#!/bin/sh
[ -n "${STUB_KEY:-}" ] && { echo "$STUB_KEY"; exit 0; }
exit 1
EOF
cat > "$STUB/curl" <<'EOF'
#!/bin/sh
# -w '%{http_code}' prints the code; STUB_CURL_EXIT simulates curl failures.
[ "${STUB_CURL_EXIT:-0}" != 0 ] && exit "$STUB_CURL_EXIT"
printf '%s' "${STUB_HTTP:-200}"
EOF
chmod +x "$STUB/docker" "$STUB/curl"
KW="$RUNLOG_DIR/agentshroud-omlx-keepwarm.log"
run_kw() { env PATH="$STUB:/usr/bin:/bin" KEEPWARM_DOCKER="$STUB/docker" "$@" bash "$KEEPWARM" >/dev/null 2>&1; }
if [ -f "$KEEPWARM" ]; then
  run_kw STUB_KEY=
  tail -1 "$KW" 2>/dev/null | grep -q 'result=skipped reason="gateway container not running or OMLX_API_KEY unset"' && ok "no key → skipped with reason" || bad "skip not logged: $(tail -1 "$KW" 2>/dev/null)"
  run_kw STUB_KEY=supersecretkeyvalue STUB_HTTP=200
  tail -1 "$KW" | grep -q 'result=ok reason="HTTP 200"' && ok "HTTP 200 → ok" || bad "ok not logged: $(tail -1 "$KW")"
  run_kw STUB_KEY=supersecretkeyvalue STUB_HTTP=503
  tail -1 "$KW" | grep -q 'result=failed reason="HTTP 503"' && ok "HTTP 503 → failed" || bad "failure not logged: $(tail -1 "$KW")"
  run_kw STUB_KEY=supersecretkeyvalue STUB_CURL_EXIT=28
  tail -1 "$KW" | grep -q 'result=timed_out reason="no reply within 30 s (curl exit 28)"' && ok "curl exit 28 → timed_out" || bad "timeout not logged: $(tail -1 "$KW")"
  run_kw STUB_KEY=supersecretkeyvalue STUB_CURL_EXIT=7
  tail -1 "$KW" | grep -q 'result=failed reason="curl exit 7"' && ok "other curl error → failed" || bad "curl error not logged: $(tail -1 "$KW")"
  [ "$(grep -c ' start$' "$KW")" = 5 ] && [ "$(grep -c ' result=' "$KW")" = 5 ] && ok "every run has a start and a result line" || bad "start/result counts differ"
  grep -q supersecretkeyvalue "$KW" && bad "API key written to the log" || ok "API key never written"
else
  bad "scripts/omlx-keepwarm.sh missing"
fi

echo "== lmstudio-guard.sh =="
cat > "$STUB/lms" <<'EOF'
#!/bin/sh
case "$1" in
  ps) [ "${STUB_PS_EXIT:-0}" != 0 ] && exit "$STUB_PS_EXIT"; printf '%s\n' "${STUB_PS:-}";;
  unload) [ "${STUB_UNLOAD_EXIT:-0}" != 0 ] && { echo "unload error" >&2; exit "$STUB_UNLOAD_EXIT"; }; exit 0;;
esac
EOF
chmod +x "$STUB/lms"
GL="$RUNLOG_DIR/agentshroud-lmstudio-guard.log"
run_g() { env PATH="$STUB:/usr/bin:/bin" LMS_BIN="$STUB/lms" "$@" bash "$GUARD" >/dev/null 2>&1; }
if [ -f "$GUARD" ]; then
  run_g STUB_PS="gemma-4-12b loaded"
  tail -1 "$GL" 2>/dev/null | grep -q 'result=ok reason="deepseek-r1-0528-qwen3-8b not loaded, nothing to evict"' && ok "nothing loaded → ok, no eviction" || bad "no-op not logged: $(tail -1 "$GL" 2>/dev/null)"
  run_g STUB_PS="deepseek-r1-0528-qwen3-8b loaded"
  tail -1 "$GL" | grep -q 'result=ok reason="evicted deepseek-r1-0528-qwen3-8b"' && ok "loaded → evicted, ok" || bad "eviction not logged: $(tail -1 "$GL")"
  run_g STUB_PS="deepseek-r1-0528-qwen3-8b loaded" STUB_UNLOAD_EXIT=3
  tail -1 "$GL" | grep -q 'result=failed reason="lms unload exit 3: unload error"' && ok "unload error → failed with stderr" || bad "unload failure not logged: $(tail -1 "$GL")"
  run_g STUB_PS_EXIT=1
  tail -1 "$GL" | grep -q 'result=skipped reason="lms ps exit 1 (LM Studio not running)"' && ok "LM Studio down → skipped" || bad "lms down not logged: $(tail -1 "$GL")"
  env PATH="/usr/bin:/bin" LMS_BIN="$T/none/lms" bash "$GUARD" >/dev/null 2>&1; rc=$?
  tail -1 "$GL" | grep -q 'result=skipped reason="lms CLI not found (looked on PATH' && ok "no lms CLI → skipped" || bad "missing CLI not logged: $(tail -1 "$GL")"
  [ "$rc" = 0 ] && ok "guard exits 0 so launchd keeps its schedule" || bad "guard exit $rc"
else
  bad "scripts/lmstudio-guard.sh missing"
fi

echo "== tracked lmstudio-guard plist =="
if [ -f "$GUARD_PLIST" ] && plutil -lint "$GUARD_PLIST" >/dev/null 2>&1 || { [ -f "$GUARD_PLIST" ] && python3 -c "import plistlib,sys;plistlib.load(open(sys.argv[1],'rb'))" "$GUARD_PLIST" 2>/dev/null; }; then
  P="$(python3 -c "import plistlib,sys,json;print(json.dumps(plistlib.load(open(sys.argv[1],'rb'))))" "$GUARD_PLIST")"
  echo "$P" | python3 -c "import json,sys;d=json.load(sys.stdin);sys.exit(0 if d.get('StartInterval')==180 and 'StartCalendarInterval' not in d else 1)" && ok "schedule unchanged: every 180 s" || bad "schedule changed"
  echo "$P" | python3 -c "import json,sys;d=json.load(sys.stdin);sys.exit(0 if d['ProgramArguments'][-1].endswith('/scripts/lmstudio-guard.sh') else 1)" && ok "runs the tracked script" || bad "plist does not run scripts/lmstudio-guard.sh"
  echo "$P" | grep -q '/tmp/' && bad "plist still logs to /tmp" || ok "no /tmp log path"
  grep -q 'install_agent com.agentshroud.lmstudio-guard.plist 1' "$REPO_ROOT/scripts/launchd/install.sh" && ok "install.sh installs it on prod" || bad "install.sh does not install it"
else
  bad "scripts/launchd/com.agentshroud.lmstudio-guard.plist missing or invalid"
fi

echo
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] && echo "ALL CHECKS PASSED" || exit 1
