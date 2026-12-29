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
run() { env PATH="$T/bin:/usr/bin:/bin" MEMORY_BACKUP_OFFSITE_METHOD=path MEMORY_BACKUP_DIR="$T/bk" MEMORY_BACKUP_OFFSITE="$1" MEMORY_BACKUP_TODAY="$2" bash "$SUT" >"$T/out" 2>&1; echo $?; }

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
check "T5: the log names the mkdir step" "$(grep -q 'OFFSITE FAILED at mkdir:' "$T/out" && echo true || echo false)" "$(cat "$T/out")"
check "T5: the log carries mkdir's own error text" "$(grep -qiE 'OFFSITE FAILED at mkdir:.*permission denied' "$T/out" && echo true || echo false)" "$(cat "$T/out")"
mkdir -p "$T/ro-target" && chmod 500 "$T/ro-target"
rc="$(run "$T/ro-target" 20261230)"
chmod 700 "$T/ro-target"
check "T6: a refused copy is exit 3" "$([ "$rc" = 3 ] && echo true || echo false)" "rc=$rc"
check "T6: the log names the cp step and its error" "$(grep -qiE 'OFFSITE FAILED at cp:.*permission denied' "$T/out" && echo true || echo false)" "$(cat "$T/out")"

# SCRUM-862, 2026-12-29 10:43 under launchd: "OFFSITE FAILED at mkdir: ...
# Operation not permitted" - macOS refuses a launchd job access to the mounted
# share while a terminal may write it. The default is now ssh to the NAS, the
# method obsidian-vault-upload uses under launchd without that refusal.
# Safety: every ssh-mode run also points MEMORY_BACKUP_OFFSITE at a temp
# folder, so a SUT without ssh support writes there, never to the real share
# (whose rotation deletes files), and the section refuses to run at all
# unless the SUT honours MEMORY_BACKUP_NAS_DIR. A fake ssh runs the remote
# command locally; tailscale is pointed at nothing.
if ! grep -q 'MEMORY_BACKUP_NAS_DIR' "$SUT"; then
  check "S0: SUT honours MEMORY_BACKUP_NAS_DIR (ssh tests refused otherwise)" false
else
mkdir -p "$T/sbin" "$T/nas" "$T/path-offsite"
cat > "$T/sbin/ssh" <<FAKE
#!/usr/bin/env bash
echo "\$*" >> "$T/ssh-args"
[ -f "$T/ssh-down" ] && { echo "ssh: connect to host ds418play port 22: Operation timed out" >&2; exit 255; }
exec bash -c "\${@: -1}"
FAKE
chmod +x "$T/sbin/ssh"; cp "$T/bin/docker" "$T/sbin/docker"
runs() { env PATH="$T/sbin:/usr/bin:/bin" MEMORY_BACKUP_DIR="$T/bks" MEMORY_BACKUP_OFFSITE="$T/path-offsite/x" \
  MEMORY_BACKUP_NAS_DIR="$T/nas/agentshroud-memory" MEMORY_BACKUP_TAILSCALE=/nonexistent \
  MEMORY_BACKUP_SSH_RETRY_SLEEP=0 MEMORY_BACKUP_TODAY="$1" bash "$SUT" >"$T/out" 2>&1; echo $?; }
rc="$(runs 20261229)"
check "S1: with no method set, the off-disk copy goes over ssh and exits 0" "$([ "$rc" = 0 ] && echo true || echo false)" "rc=$rc $(cat "$T/out")"
check "S1: the daily is on the NAS under its dated name" "$([ -f "$T/nas/agentshroud-memory/memory-20261229.tar.gz" ] && echo true || echo false)"
check "S1: no .partial is left behind" "$(compgen -G "$T/nas/agentshroud-memory/*.partial" >/dev/null && echo false || echo true)"
check "S1: the NAS copy is byte-identical" "$(cmp -s "$T/bks/daily/memory-20261229.tar.gz" "$T/nas/agentshroud-memory/memory-20261229.tar.gz" && echo true || echo false)"
check "S1: ssh runs non-interactive (BatchMode)" "$(grep -q 'BatchMode=yes' "$T/ssh-args" && echo true || echo false)"
check "S1: the mounted-path target was not used" "$([ -z "$(ls -A "$T/path-offsite" 2>/dev/null)" ] && echo true || echo false)"
check "S1: the log names host and folder" "$(grep -q "Offsite OK: ds418play:$T/nas/agentshroud-memory/memory-20261229.tar.gz" "$T/out" && echo true || echo false)" "$(cat "$T/out")"
for d in $(seq -w 1 15); do : > "$T/nas/agentshroud-memory/memory-202611$d.tar.gz"; done
rc="$(runs 20261230)"
check "S2: the NAS keeps 14 dailies" "$(set -- "$T"/nas/agentshroud-memory/memory-*; [ "$#" = 14 ] && echo true || echo false)" "$(ls "$T/nas/agentshroud-memory" | wc -l)"
touch "$T/ssh-down"
rc="$(runs 20261231)"
rm -f "$T/ssh-down"
check "S3: an unreachable NAS is exit 3, not a success" "$([ "$rc" = 3 ] && echo true || echo false)" "rc=$rc"
check "S3: the log names the connect step and ssh's own error" "$(grep -qE 'OFFSITE FAILED at connect:.*Operation timed out' "$T/out" && echo true || echo false)" "$(cat "$T/out")"
check "S3: the local daily is still written" "$([ -f "$T/bks/daily/memory-20261231.tar.gz" ] && echo true || echo false)"
fi

echo "  Tests: $((pass+fail))  Passed: $pass  Failed: $fail"
[ "$fail" -eq 0 ]
