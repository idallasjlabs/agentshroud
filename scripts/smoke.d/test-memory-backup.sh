#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# scripts/smoke.d/test-memory-backup.sh — scripts/backup-bot-memory.sh keeps
# 14 dailies, copies each daily off the working disk, says so when it cannot,
# and logs what each archive holds (SCRUM-848).
#
# A fake `docker` on PATH serves a fixture workspace; no container is touched.
# Run: bash scripts/smoke.d/test-memory-backup.sh   Exit 0 = pass, 1 = fail.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$SCRIPT_DIR/../.." && pwd)"
SUT="$REPO/scripts/backup-bot-memory.sh"
pass=0; fail=0
# Safety first: an older backup-bot-memory.sh hard-codes the real backup folder
# and rotates it. Running these tests against that script would delete real
# archives (it did, once, on 2026-12-27). Refuse unless the SUT honours
# MEMORY_BACKUP_DIR.
grep -q 'MEMORY_BACKUP_DIR' "$SUT" || { echo "  FAIL  SUT ignores MEMORY_BACKUP_DIR; refusing to run it against real data"; exit 1; }
check() { if [[ "$2" == "true" ]]; then echo "  PASS  $1"; pass=$((pass+1)); else echo "  FAIL  $1  ${3:-}"; fail=$((fail+1)); fi; }

T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/bin" "$T/ws/memory" "$T/offsite"
printf 'remember this\n' > "$T/ws/MEMORY.md"; printf 'day\n' > "$T/ws/memory/2026-12-27.md"
cat > "$T/bin/docker" <<FAKE
#!/usr/bin/env bash
case "\$1" in
  inspect) echo true ;;
  cp) case "\$2" in *workspace/.) cp -R "$T/ws/." "\$3" ;; *) exit 1 ;; esac ;;
esac
FAKE
chmod +x "$T/bin/docker"
run() { env PATH="$T/bin:/usr/bin:/bin" MEMORY_BACKUP_DIR="$T/bk" MEMORY_BACKUP_OFFSITE="$1" MEMORY_BACKUP_TODAY="$2" bash "$SUT" >"$T/out" 2>&1; echo $?; }

rc="$(run "$T/offsite" 20261227)"
check "T1: a normal run exits 0" "$([ "$rc" = 0 ] && echo true || echo false)" "rc=$rc $(cat "$T/out")"
check "T1: the 4-hourly archive is written" "$(ls "$T/bk"/memory-*.tar.gz >/dev/null 2>&1 && echo true || echo false)"
check "T1: today's daily copy is kept" "$([ -f "$T/bk/daily/memory-20261227.tar.gz" ] && echo true || echo false)"
check "T1: the daily is copied off the working disk" "$([ -f "$T/offsite/memory-20261227.tar.gz" ] && echo true || echo false)"
check "T1: the log line states entries and uncompressed size" "$(grep -qE 'entries=[0-9]+ .*bytes=[0-9]+' "$T/out" && echo true || echo false)" "$(cat "$T/out")"
check "T1: the log line breaks the size down by top-level item" "$(grep -q 'top=' "$T/out" && grep -q 'memory:' "$T/out" && echo true || echo false)"
r="$(mktemp -d)"; tar xzf "$T/offsite/memory-20261227.tar.gz" -C "$r"
check "T1: the off-disk copy restores MEMORY.md intact" "$(grep -qx 'remember this' "$r/MEMORY.md" && echo true || echo false)"
rm -rf "$r"

run "$T/offsite" 20261227 >/dev/null
check "T2: a second run the same day adds no daily" "$([ "$(ls "$T/bk/daily" | wc -l | tr -d ' ')" = 1 ] && echo true || echo false)"

for d in $(seq -w 1 16); do run "$T/offsite" 202612$d >/dev/null; done
check "T3: dailies are kept for 14 days" "$([ "$(ls "$T/bk/daily" | wc -l | tr -d ' ')" = 14 ] && echo true || echo false)" "$(ls "$T/bk/daily" | wc -l)"
check "T3: the oldest dailies are the ones removed" "$([ ! -f "$T/bk/daily/memory-20261201.tar.gz" ] && [ -f "$T/bk/daily/memory-20261227.tar.gz" ] && echo true || echo false)"
check "T3: the off-disk copy keeps 14 too" "$([ "$(ls "$T/offsite" | wc -l | tr -d ' ')" = 14 ] && echo true || echo false)"
check "T3: 4-hourly archives still capped at 6" "$([ "$(ls "$T/bk"/memory-*.tar.gz | wc -l | tr -d ' ')" -le 6 ] && echo true || echo false)"

rc="$(run "$T/not-mounted/x" 20261228)"
check "T4: an unreachable off-disk target is a failure, not a success (exit 3)" "$([ "$rc" = 3 ] && echo true || echo false)" "rc=$rc"
check "T4: it says the copy did not leave the disk" "$(grep -q 'OFFSITE FAILED' "$T/out" && echo true || echo false)" "$(cat "$T/out")"
check "T4: the local daily is still written" "$([ -f "$T/bk/daily/memory-20261228.tar.gz" ] && echo true || echo false)"

# SCRUM-862: the step that failed and its own error text reach the log. The
# 12-28/12-29 runs logged only "OFFSITE FAILED" because 2>/dev/null threw the
# reason away, so a missing folder and a refused write looked the same.
mkdir -p "$T/ro-parent" && chmod 500 "$T/ro-parent"
rc="$(run "$T/ro-parent/agentshroud-memory" 20261229)"
chmod 700 "$T/ro-parent"
check "T5: a refused mkdir is still exit 3" "$([ "$rc" = 3 ] && echo true || echo false)" "rc=$rc"
check "T5: the log names the mkdir step" "$(grep 'OFFSITE FAILED' "$T/out" | grep -q 'mkdir' && echo true || echo false)" "$(cat "$T/out")"
check "T5: the log carries mkdir's own error text" "$(grep 'OFFSITE FAILED' "$T/out" | grep -qi 'permission denied' && echo true || echo false)" "$(cat "$T/out")"
mkdir -p "$T/ro-target" && chmod 500 "$T/ro-target"
rc="$(run "$T/ro-target" 20261230)"
chmod 700 "$T/ro-target"
check "T6: a refused copy is exit 3" "$([ "$rc" = 3 ] && echo true || echo false)" "rc=$rc"
check "T6: the log names the cp step and its error" "$(grep 'OFFSITE FAILED' "$T/out" | grep 'cp' | grep -qi 'permission denied' && echo true || echo false)" "$(cat "$T/out")"

echo "  Tests: $((pass+fail))  Passed: $pass  Failed: $fail"
[ "$fail" -eq 0 ]
