#!/bin/bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# colima-health-check.sh — Periodic health check with auto-healing + notification.
#
# Designed to run via macOS crontab every 5 minutes:
#   */5 * * * * /Users/agentshroud-bot/Development/agentshroud/docker/scripts/colima-health-check.sh
#
# What it does:
#   0. Starts the Colima VM if it is stopped (the LaunchAgent cannot: see 1a)
#   1. Checks if Colima VM has internet access
#   2. If broken → fixes the route (known vz driver issue)
#   3. Re-applies iptables firewall rules (they reset on route changes)
#   4. Runs container-net-diag.sh inside the bot container
#   5. Sends Telegram notification if self-healing occurred or if diagnostics fail
#
# Log output goes to: ~/Library/Logs/agentshroud-health.log

set -uo pipefail

# Ensure Homebrew and Docker (Colima shim) are in PATH regardless of how this script is invoked
# (cron, LaunchAgent, and SSH sessions all have minimal PATH by default on macOS)
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$PATH"

# Point Docker CLI at Colima's socket explicitly — avoids relying on docker context state
# which is user-session-specific and may not be set in non-interactive environments.
# Wrapped in a function because the socket does not exist while the VM is down:
# the auto-start in step 1a must re-resolve it after `colima start` creates it.
resolve_docker_host() {
    local _owner="${SUDO_USER:-${USER:-$(id -un)}}"
    local _candidate
    for _candidate in \
        "/Users/${_owner}/.colima/default/docker.sock" \
        "/Users/agentshroud-bot/.colima/default/docker.sock" \
        "/Users/ijefferson.admin/.colima/default/docker.sock"; do
        if [ -S "$_candidate" ]; then
            export DOCKER_HOST="unix://$_candidate"
            return 0
        fi
    done
    return 1
}
resolve_docker_host || true

# BEGIN bounded-docker
# Every docker and `colima ssh` call below has a time limit. An overloaded
# Docker accepts a connection and never answers; on 2026-12-11 this check hung
# on `docker info` for hours. Override one call: DOCKER_CALL_TIMEOUT=600 docker ...
_bounded() {
  local secs="$1"
  shift
  if command -v timeout >/dev/null 2>&1; then
    timeout -k 5 "$secs" "$@"
  else
    perl -e 'alarm shift; exec @ARGV or exit 127' "$secs" "$@"
  fi
}
# 124 = timeout, 137 = timeout had to use KILL, 142 = the perl fallback's alarm.
_timed_out() { case "$1" in 124 | 137 | 142) return 0 ;; *) return 1 ;; esac; }
docker() { _bounded "${DOCKER_CALL_TIMEOUT:-60}" docker "$@"; }
colima() {
  case "${1:-}" in
    ssh | status) _bounded 60 colima "$@" ;;
    *) command colima "$@" ;;
  esac
}
# END bounded-docker

# ── Configuration ────────────────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
LOG_FILE="$HOME/Library/Logs/agentshroud-health.log"
STATE_FILE="/tmp/agentshroud-health-state.json"
FIREWALL_SCRIPT="$SCRIPT_DIR/colima-firewall.sh"
DIAG_SCRIPT="$SCRIPT_DIR/container-net-diag.sh"
# Container names are env-overridable (matches gateway/security/daily_cve_report.py's
# AGENTSHROUD_GATEWAY_CONTAINER convention, commit 154262fc6) — the literal
# defaults here were wrong for this host for an unknown period: this account's
# compose override (docker/docker-compose.agentshroud-bot.marvin.yml) names
# them agentshroud-dev-openclaw / agentshroud-dev-gateway (renamed from the
# agentshroud-marvin-* scheme 2026-09-18 for dev/prod distinguishability), not
# the unprefixed names below, so every check against these was silently
# checking containers that don't exist on this host.
# Single source of truth for the VM shape BOTH recovery paths create.
#
# 2026-09-22: #463 reduced the ceiling 12 -> 10GB but changed only ONE of the
# two `colima start` invocations in this file. The stopped-VM path (1a) got 10;
# the socket-forward repair (1a-bis) kept 12. Same script, same host, and the
# resulting VM's memory ceiling depended on WHICH failure happened to fire —
# while the commit message said the ceiling had been reduced.
#
# The miss was not careless: 1a-bis had been added days earlier in #461, so
# #463 was written against a file that had just grown a second copy of the
# literal. That is exactly the failure mode a repeated literal guarantees
# eventually — so the value lives in one place now, where a future resize
# cannot land halfway.
#
# Override per-host without editing this file: AGENTSHROUD_COLIMA_MEMORY_GB
# (and AGENTSHROUD_COLIMA_CPU) — but see _colima_vm_flags: these only apply to
# a VM that does not exist yet.
_COLIMA_MEMORY_GB="${AGENTSHROUD_COLIMA_MEMORY_GB:-10}"
_COLIMA_CPU="${AGENTSHROUD_COLIMA_CPU:-8}"
# BEGIN colima-vm-flags
# 2026-10-16 owner directive: Colima sizing must be per-host (dev smaller than
# prod) and must survive reboots. Colima already persists the last-used
# cpu/memory/disk in ~/.colima/default/colima.yaml and reuses it when `colima
# start` is given no sizing flags — so that file is the single source of
# truth. Passing explicit --cpu/--memory here (and in the LaunchAgent) silently
# re-imposed one hard-coded shape on every recovery, which is how prod and dev
# kept drifting back to 8 CPU / 10-12 GiB after each resize. Sizing flags are
# now only used to CREATE a VM that has no saved config yet.
_colima_vm_flags() {
  local _yaml="${HOME}/.colima/default/colima.yaml"
  if [ -s "$_yaml" ]; then
    printf -- '--network-address'
  else
    printf -- '--cpu %s --memory %s --disk 120 --network-address' "$_COLIMA_CPU" "$_COLIMA_MEMORY_GB"
  fi
}
# END colima-vm-flags
_COLIMA_VM_FLAGS="$(_colima_vm_flags)"

# ── Upgrade-in-progress guard ────────────────────────────────────────────────
# A heavy `docker build` makes the daemon stop answering the host socket, which
# is precisely this script's trigger to bounce Colima. On 2026-09-23 that loop
# ran ~30 times and killed an in-flight upgrade build at 10:20, taking /tmp and
# the build's exit-code sentinel with it. So: when sunday-upgrade-apply.sh says
# it is mid-run, defer the bounce rather than destroying its work.
#
# The lock is advisory and fails SAFE — it defers only while BOTH hold:
#   * the recorded PID is still alive, and
#   * the file was re-stamped within the last MAX_AGE seconds (heartbeat).
# A crashed or wedged upgrade therefore stops protecting itself within MAX_AGE
# and normal repair resumes. Never let this guard defer indefinitely.
_UPGRADE_LOCK="${AGENTSHROUD_UPGRADE_LOCK:-/Users/Shared/agentshroud-sunday/upgrade-in-progress.lock}"
_UPGRADE_LOCK_MAX_AGE="${AGENTSHROUD_UPGRADE_LOCK_MAX_AGE:-300}"

_upgrade_in_progress() {
  [ -f "$_UPGRADE_LOCK" ] || return 1
  local pid mtime now age
  pid="$(head -1 "$_UPGRADE_LOCK" 2>/dev/null | tr -cd '0-9')"
  [ -n "$pid" ] || return 1
  kill -0 "$pid" 2>/dev/null || return 1
  # stat(1) differs between macOS and Linux; this script must run on both.
  mtime="$(stat -f %m "$_UPGRADE_LOCK" 2>/dev/null || stat -c %Y "$_UPGRADE_LOCK" 2>/dev/null)"
  [ -n "$mtime" ] || return 1
  now="$(date +%s)"
  age=$(( now - mtime ))
  [ "$age" -le "$_UPGRADE_LOCK_MAX_AGE" ]
}



BOT_CONTAINER="${AGENTSHROUD_OPENCLAW_CONTAINER:-agentshroud-dev-openclaw}"
GATEWAY_CONTAINER="${AGENTSHROUD_GATEWAY_CONTAINER:-agentshroud-dev-gateway}"
WAZUH_MANAGER_CONTAINER="${AGENTSHROUD_WAZUH_MANAGER_CONTAINER:-agentshroud-dev-wazuh-manager}"
WAZUH_AGENT_CONTAINER="${AGENTSHROUD_WAZUH_AGENT_CONTAINER:-agentshroud-dev-wazuh-agent}"

# ── Prevent overlapping runs ─────────────────────────────────────────────────
# container-net-diag can take >5 min; skip if a previous run is still active.
# The lock records its owner's pid. It used to be cleared after 15 minutes even
# when the owner was still running, so hung copies piled up every 5 minutes.
# BEGIN run-lock
LOCK_DIR="${AGENTSHROUD_HEALTH_LOCK_DIR:-/tmp/agentshroud-health-check.lock}"
_lock_owner() { head -1 "$LOCK_DIR/pid" 2>/dev/null | tr -cd '0-9'; }
if ! mkdir "$LOCK_DIR" 2>/dev/null; then
  # stat -c %Y is Linux; stat -f %m is macOS — try both
  LOCK_AGE=$(( $(date +%s) - $(stat -c %Y "$LOCK_DIR" 2>/dev/null || stat -f %m "$LOCK_DIR" 2>/dev/null || echo 0) ))
  LOCK_PID="$(_lock_owner)"
  LOCK_HELD=true
  if [ -n "$LOCK_PID" ]; then
    # Compare the command too: a pid can be reused by something unrelated.
    case "$(ps -o command= -p "$LOCK_PID" 2>/dev/null)" in *colima-health-check*) ;; *) LOCK_HELD=false ;; esac
  elif [ "$LOCK_AGE" -gt 900 ]; then
    LOCK_HELD=false  # no pid recorded (an older version, or it died at once): go by age
  fi
  if $LOCK_HELD; then
    echo "[$(date -u '+%Y-%m-%d %H:%M:%S UTC')] SKIPPED: previous health check still running (pid ${LOCK_PID:-unknown}, ${LOCK_AGE}s)" >> "$LOG_FILE"
    exit 0
  fi
  rm -rf "$LOCK_DIR"
  mkdir "$LOCK_DIR" 2>/dev/null || exit 0
fi
echo "$$" > "$LOCK_DIR/pid"
# Only remove our own lock, never one a newer run has taken since.
trap '[ "$(_lock_owner)" = "$$" ] && rm -rf "$LOCK_DIR"' EXIT
# END run-lock

# Telegram notification (reads bot token from secrets)
TELEGRAM_TOKEN_FILE="$REPO_DIR/docker/secrets/telegram_bot_token_production.txt"
TELEGRAM_CHAT_ID="8096968754"  # Isaiah

# ── Logging ──────────────────────────────────────────────────────────────────
log() {
  local TS
  TS=$(date -u '+%Y-%m-%d %H:%M:%S UTC')
  echo "[$TS] $1" | tee -a "$LOG_FILE"
}

# ── Telegram notification ────────────────────────────────────────────────────
notify() {
  local MESSAGE="$1"
  if [ -f "$TELEGRAM_TOKEN_FILE" ]; then
    local TOKEN
    TOKEN=$(cat "$TELEGRAM_TOKEN_FILE" | tr -d '[:space:]')
    curl -sf --max-time 10 \
      "https://api.telegram.org/bot${TOKEN}/sendMessage" \
      -d "chat_id=${TELEGRAM_CHAT_ID}" \
      -d "text=${MESSAGE}" \
      -d "parse_mode=Markdown" \
      >/dev/null 2>&1 || log "WARNING: Telegram notification failed"
  else
    log "WARNING: Telegram token file not found, skipping notification"
  fi
}

# ── State tracking (avoid notification spam) ─────────────────────────────────
read_state() {
  if [ -f "$STATE_FILE" ]; then
    cat "$STATE_FILE"
  else
    echo '{"consecutive_fails":0,"heal_count":0,"fail_count":0,"docker_down_count":0,"last_daily_summary":0}'
  fi
}

write_state() {
  echo "$1" > "$STATE_FILE"
}

# ── Health checks ────────────────────────────────────────────────────────────
log "── Health check starting ──"

HEALED=false
COLIMA_STARTED=false  # set by steps 1a/1a-bis; read by 4b under set -u
FAILURES=()
NOW=$(date +%s)

# 1. Check Colima is running
DOCKER_RC=0
docker info >/dev/null 2>&1 || DOCKER_RC=$?
if [ "$DOCKER_RC" -ne 0 ]; then
  if _timed_out "$DOCKER_RC"; then
    log "CRITICAL: Docker did not answer within ${DOCKER_CALL_TIMEOUT:-60}s — overloaded rather than down; check for a leaking lazydocker. Not restarting Colima."
  else
    log "CRITICAL: Docker is not responding (Colima may be down)"
  fi

  # 1a. Auto-start a stopped Colima VM.
  #
  # This cron path is the only autostart that actually works on this host.
  # ~/Library/LaunchAgents/com.agentshroud.colima-autostart.plist cannot
  # cover it: a RunAtLoad LaunchAgent is bootstrapped into the Aqua domain at
  # GUI login, and this account never gets one — the console belongs to
  # ijefferson.admin and all dev work arrives over SSH (`launchctl
  # managername` reports "Background"). That plist also writes to
  # /tmp/colima-autostart.{log,err}, which admin's identically-named agent
  # creates first as ijefferson.admin:wheel 0644, so launchd could not spawn
  # this account's copy even from a GUI session. Verified live 2026-09-19:
  # the VM sat down ~20 min while this very check logged CRITICAL every 5
  # min and healed nothing.
  #
  # Gated on the account name for the same defense-in-depth reason as the
  # renice block in 1b — never boot a VM on the production account.
  COLIMA_STARTED=false
  if [ "$(whoami)" = "agentshroud-bot" ] && ! colima status >/dev/null 2>&1; then
    log "AUTO-HEAL: Colima VM is stopped — starting (typically 60-90s)..."
    # Flags mirror the LaunchAgent's so a VM created here matches the intended
    # dev shape; they are a no-op against an existing VM. timeout(1) is
    # coreutils (Homebrew, resolvable via the PATH set at the top of this
    # script) and bounds a hung start so it cannot hold the run lock for the
    # full 15-min stale-lock window.
    if timeout 300 colima start $_COLIMA_VM_FLAGS >> "$LOG_FILE" 2>&1; then
      resolve_docker_host || true
      if docker info >/dev/null 2>&1; then
        COLIMA_STARTED=true
        HEALED=true
        log "AUTO-HEAL: ✅ Colima VM started — Docker is responding"
      else
        log "AUTO-HEAL: ❌ colima start reported success but Docker is still unreachable"
      fi
    else
      log "AUTO-HEAL: ❌ colima start failed or exceeded the 300s timeout"
    fi
  fi

  # 1a-bis. VM is UP but Docker is unreachable — repair the socket forward.
  #
  # Distinct failure from a stopped VM, and the common one on this host: it
  # happened four separate times on 2026-09-21 alone. lima establishes the
  # /var/run/docker.sock forward exactly once, at VM start. When the ssh
  # connection carrying that forward drops, lima re-establishes a mux for
  # `colima ssh` but never restores the socket forward — so `colima ssh` keeps
  # working (and `colima status` cheerfully reports "running") while every
  # docker call fails with "Cannot connect" or a bare EOF. Nothing self-heals
  # it; the forward stays dead until the VM is restarted.
  #
  # Verified 2026-09-21: dockerd active inside the VM with all 7 containers
  # healthy and 5.9GB free, while the host could not reach either socket path.
  # The hostagent log showed the forward set up once at 08:01:59 and no error
  # afterwards — it does not know it lost anything.
  #
  # Bouncing the VM is the only reliable repair, and it does bounce the
  # containers. That cost is worth paying: at this point docker is ALREADY
  # unusable, so the alternative is not "uptime", it is "an unattended run that
  # fails on its first docker call for a reason nothing in its log explains".
  # Gated on the dev account, as with the start above.
  #
  # Done as an explicit bounded STOP then bounded START rather than a single
  # `timeout 420 colima restart`. The first version used that, and it failed on
  # its own first live outage (2026-09-21): the restart blew its 420s budget,
  # the timeout killed it mid-flight leaving the VM stopped, and the run
  # reported "❌ colima restart failed" and gave up. What actually recovered the
  # host was step 1a's stopped-VM path on the NEXT invocation — i.e. the repair
  # only worked by accident, via a different branch, one cron tick later.
  #
  # Splitting the phases makes that recovery deliberate instead of lucky:
  #   * a slow or wedged STOP can no longer consume the entire budget and
  #     starve the start — which is the exact way the single-command form failed
  #   * the start is attempted even when the stop fails or times out, because a
  #     stopped-or-wedged VM still needs starting and that is the half that
  #     restores service
  #   * the start reuses step 1a's flags, so a VM rebuilt here matches the
  #     intended dev shape rather than whatever `restart` would have preserved
  #
  # Budget: 300 + 420 = 720s worst case, deliberately under the 900s stale-lock
  # threshold above. Exceeding that would let one repair be declared stale and
  # re-entered concurrently by the next cron tick, which is how you get two
  # colima starts racing on the same VM.
  # A timeout is excluded: the socket works, Docker is just too busy, and a
  # restart would interrupt every container without removing the cause.
  if ! $COLIMA_STARTED && [ "$(whoami)" = "agentshroud-bot" ] \
     && ! _timed_out "$DOCKER_RC" && colima status >/dev/null 2>&1; then
    log "DETECTED: Colima VM is running but Docker is unreachable — socket forward is dead."
    if _upgrade_in_progress; then
      log "AUTO-HEAL: DEFERRED — an upgrade build is in flight (pid $(head -1 "$_UPGRADE_LOCK" 2>/dev/null | tr -cd '0-9')); bouncing Colima would kill it. A busy daemon is the expected cause here; repair resumes once the lock goes stale."
    else
    log "AUTO-HEAL: bouncing Colima to re-establish the docker.sock forward..."
    if ! timeout 300 colima stop >> "$LOG_FILE" 2>&1; then
      log "AUTO-HEAL: colima stop failed or timed out — continuing to start anyway."
    fi
    if timeout 420 colima start $_COLIMA_VM_FLAGS >> "$LOG_FILE" 2>&1; then
      resolve_docker_host || true
      if docker info >/dev/null 2>&1; then
        COLIMA_STARTED=true
        HEALED=true
        log "AUTO-HEAL: ✅ socket forward restored — Docker is responding"
      else
        log "AUTO-HEAL: ❌ Colima started but Docker is still unreachable"
      fi
    else
      log "AUTO-HEAL: ❌ colima start failed or exceeded the 420s timeout"
    fi
    fi
  fi

  # When the VM came back, fall through to the remaining checks rather than
  # exiting: a freshly booted VM has no DOCKER-USER rules, so step 3's
  # firewall reapply matters most on exactly this path.
  if ! $COLIMA_STARTED; then
  STATE=$(read_state)
  CONSEC=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('consecutive_fails',0))" 2>/dev/null || echo 0)
  HEAL_COUNT=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('heal_count',0))" 2>/dev/null || echo 0)
  FAIL_COUNT=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('fail_count',0))" 2>/dev/null || echo 0)
  DOCKER_DOWN_COUNT=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('docker_down_count',0))" 2>/dev/null || echo 0)
  LAST_DAILY=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('last_daily_summary',0))" 2>/dev/null || echo 0)
  CONSEC=$((CONSEC + 1))
  DOCKER_DOWN_COUNT=$((DOCKER_DOWN_COUNT + 1))
  # Send daily summary if >24h since last one
  DAILY_GAP=$((NOW - LAST_DAILY))
  if [ "$DAILY_GAP" -gt 86400 ]; then
    CURRENT_STATUS="Docker/Colima down"
    notify "📊 *AgentShroud Daily Summary*
Host: $(hostname)
Time: $(date -u '+%H:%M UTC')
• Auto-heals: $HEAL_COUNT
• Failure events: $FAIL_COUNT
• Docker-down events: $DOCKER_DOWN_COUNT
• Status: $CURRENT_STATUS"
    LAST_DAILY=$NOW
    HEAL_COUNT=0; FAIL_COUNT=0; DOCKER_DOWN_COUNT=0
  fi
  write_state "{\"consecutive_fails\":$CONSEC,\"heal_count\":$HEAL_COUNT,\"fail_count\":$FAIL_COUNT,\"docker_down_count\":$DOCKER_DOWN_COUNT,\"last_daily_summary\":$LAST_DAILY}"
  exit 1
  fi
fi

# 1b. Enforce dev-VM CPU niceness. Self-heals every run (this script already
# runs every 5 min) instead of hooking colima's actual start — there's no
# single reliable "colima start" event to catch (no LaunchAgent, manual or
# cron-restarted), but a stale/wrong nice value gets corrected within 5 min
# either way. Owner directive 2026-08-26: this account's Colima VM must not
# compete at equal priority with the interactive/production account on the
# same physical host (marvin) until dev moves to its own hardware. +10 is a
# moderate deprioritization, not a starve — the VM still gets real CPU share
# whenever the host isn't contended, it only loses out to default-priority
# (nice 0) work when both sides are genuinely busy at once. Gated on account
# name as defense-in-depth even though this script is currently only
# cron-invoked on this account (confirmed 2026-08-26: prod/ijefferson.admin
# has no cron job calling it) — if that ever changes, this must not fire on
# the production account.
DEV_VM_NICE_TARGET=10
if [ "$(whoami)" = "agentshroud-bot" ]; then
  DEV_VM_PID=$(pgrep -u "$(whoami)" -f "Virtualization.framework.*VirtualMachine" 2>/dev/null | head -1)
  if [ -n "$DEV_VM_PID" ]; then
    CURRENT_NICE=$(ps -o nice= -p "$DEV_VM_PID" 2>/dev/null | tr -d ' ')
    if [ -n "$CURRENT_NICE" ] && [ "$CURRENT_NICE" != "$DEV_VM_NICE_TARGET" ]; then
      if renice "$DEV_VM_NICE_TARGET" -p "$DEV_VM_PID" >/dev/null 2>&1; then
        log "AUTO-HEAL: Colima VM (pid $DEV_VM_PID) reniced $CURRENT_NICE -> $DEV_VM_NICE_TARGET"
        HEALED=true
      else
        log "WARNING: renice of Colima VM (pid $DEV_VM_PID) to $DEV_VM_NICE_TARGET failed"
      fi
    fi
  else
    log "WARNING: could not find this account's Colima VM process to renice"
  fi
fi

# 2. Check Colima VM internet access and self-heal a missing default route.
# Colima's DHCP client reliably assigns eth0 an address but does not always
# install a default route (observed repeatedly 2026-09-04 through
# 2026-09-07, including on a freshly recreated VM — `ip route` has zero
# `default via` entries while a host-scope route to the DHCP-assigned
# gateway is present). `colima ssh` uses key-based auth into the VM, where
# sudo is passwordless for this user — contrary to the comment this line
# used to carry, this IS fixable from cron context, not VPN-gated.
#
# The two `docker exec` probes below use $GATEWAY_CONTAINER, not a literal
# name. They hardcoded `agentshroud-gateway` until 2026-09-19 — a container
# that does not exist on this host (it is agentshroud-dev-gateway) — so this
# entire check failed 100% of the time and logged an auto-heal failure on
# every 5-min run. Same class of bug the container-name block above already
# documents for commit 154262fc6; step 2 was simply missed by that fix.
VM_INTERNET=true
if ! docker exec "$GATEWAY_CONTAINER" curl -sf --connect-timeout 5 -o /dev/null https://google.com 2>/dev/null; then
  log "DETECTED: Colima VM internet check failed"
  HAS_DEFAULT=$(colima ssh -- sh -c "ip route show default" 2>/dev/null | tr -dc '[:print:]')
  if [ -z "$HAS_DEFAULT" ]; then
    GATEWAY=$(colima ssh -- sh -c "ip route | awk '/proto dhcp/ {print \$1; exit}'" 2>/dev/null | tr -dc '0-9.')
    IFACE=$(colima ssh -- sh -c "ip route | awk '/proto dhcp/ {print \$3; exit}'" 2>/dev/null | tr -dc '[:alnum:]')
    if [ -n "$GATEWAY" ] && [ -n "$IFACE" ]; then
      log "AUTO-HEAL: no default route on Colima VM — adding default via $GATEWAY dev $IFACE"
      colima ssh -- sudo ip route add default via "$GATEWAY" dev "$IFACE" >> "$LOG_FILE" 2>&1
    else
      log "WARNING: Colima VM has no default route and no DHCP gateway could be determined — cannot auto-heal"
    fi
  fi
  if docker exec "$GATEWAY_CONTAINER" curl -sf --connect-timeout 5 -o /dev/null https://google.com 2>/dev/null; then
    HEALED=true
    VM_INTERNET=true
    log "AUTO-HEAL: ✅ Colima VM internet access restored"
  else
    VM_INTERNET=false
    FAILURES+=("Colima VM has no internet access (auto-heal attempted)")
    log "AUTO-HEAL: ❌ Colima VM internet access still failing after default-route check"
  fi
fi

# 3. Apply/verify iptables firewall rules (check on Colima VM host, not inside container)
# The DOCKER-USER chain lives on the VM, not inside the hardened gateway container
# (which has cap_drop: ALL and no iptables binary).
#
# Both counts below run under sudo. Without it iptables exits with
# "Could not fetch rule set generation id: Permission denied (you must be
# root)" and the 2>/dev/null + `grep -c` swallows it into a literal 0 — so
# the rules read as missing even when all 5 DROPs are present and correct.
# That made step 3 reapply the firewall every 5 minutes and then report
# "did NOT restore rules (0/5)" immediately after the firewall script
# printed the 5 healthy rules it had just confirmed. Verified 2026-09-19:
# same command returns 0 without sudo and 5 with it. The 2026-08-30 recheck
# below was added to stop inflated heal counts but inherited the same
# missing sudo, so it never actually verified anything.
log "Checking iptables rules (Colima VM)..."
RULE_COUNT=$(colima ssh -- sudo sh -c "iptables -L DOCKER-USER -n 2>/dev/null | grep -c DROP || echo 0" 2>/dev/null | tail -1)
RULE_COUNT=${RULE_COUNT:-0}
# Strip any non-numeric characters (colima ssh can prepend version lines)
RULE_COUNT=$(echo "$RULE_COUNT" | tr -dc '0-9')
RULE_COUNT=${RULE_COUNT:-0}
if [ "$RULE_COUNT" -lt 5 ]; then
  log "DETECTED: iptables rules missing on Colima VM ($RULE_COUNT/5 DROP rules)"
  if [ -x "$FIREWALL_SCRIPT" ]; then
    log "AUTO-HEAL: Reapplying firewall rules..."
    _bounded 300 "$FIREWALL_SCRIPT" >> "$LOG_FILE" 2>&1
    # Verify the reapply actually restored the rules before claiming a heal.
    # Setting HEALED=true unconditionally counted a "heal" on every 5-min
    # run even when the reapply silently did nothing in cron context —
    # inflating the daily summary to ~265 heals+failures/day (2026-08-30)
    # while masking that the rules were never actually coming back.
    RECHECK_COUNT=$(colima ssh -- sudo sh -c "iptables -L DOCKER-USER -n 2>/dev/null | grep -c DROP || echo 0" 2>/dev/null | tail -1)
    RECHECK_COUNT=$(echo "${RECHECK_COUNT:-0}" | tr -dc '0-9')
    RECHECK_COUNT=${RECHECK_COUNT:-0}
    if [ "$RECHECK_COUNT" -ge 5 ]; then
      HEALED=true
      log "AUTO-HEAL: ✅ Firewall rules reapplied and verified ($RECHECK_COUNT DROP rules)"
    else
      FAILURES+=("iptables reapply did not restore rules ($RECHECK_COUNT/5 after reapply)")
      log "AUTO-HEAL: ❌ Firewall reapply did NOT restore rules ($RECHECK_COUNT/5)"
    fi
  else
    FAILURES+=("iptables rules missing and firewall script not found")
  fi
else
  log "✅ iptables rules OK ($RULE_COUNT DROP rules)"
fi

# 4. Check Docker containers are healthy
for CONTAINER in "$BOT_CONTAINER" "$GATEWAY_CONTAINER"; do
  STATUS=$(docker inspect --format='{{.State.Health.Status}}' "$CONTAINER" 2>/dev/null || echo "missing")
  if [ "$STATUS" = "healthy" ]; then
    log "✅ $CONTAINER: healthy"
  elif [ "$STATUS" = "starting" ]; then
    log "⏳ $CONTAINER: starting (waiting)"
  else
    log "⚠️  $CONTAINER: $STATUS"
    FAILURES+=("$CONTAINER is $STATUS")
  fi
done

# 4b. Wazuh manager + agent: check, and restart when unhealthy.
#
# 2026-10-21: a VM bounce at 10:10 left dev's manager with no Wazuh daemon at
# all. It was unhealthy for 395+ consecutive checks while this script logged
# "0 failures" every 5 min, because step 4 never looked at Wazuh. Docker does
# not restart a container for being unhealthy, so nothing else would either.
# The in-container watchdog (docker/wazuh/services.d/wazuh-watchdog) is the
# first line; this is the backstop for when that cannot recover it.
#
# Manager first: the agent cannot be healthy without it, so an agent that is
# unhealthy only because the manager was down is re-checked, not bounced.
# Skipped on a run that just (re)started Colima — every container is still
# booting then, and the 2x150s wait would push the run past the 900s
# stale-lock budget the step 1a-bis comment describes.
_wait_healthy() {
  local _c="$1" _i _s
  for _i in $(seq 1 30); do
    _s=$(docker inspect --format='{{.State.Health.Status}}' "$_c" 2>/dev/null || echo missing)
    [ "$_s" = "healthy" ] && return 0
    sleep 5
  done
  return 1
}
WAZUH_MANAGER_HEALED=false
for CONTAINER in "$WAZUH_MANAGER_CONTAINER" "$WAZUH_AGENT_CONTAINER"; do
  STATUS=$(docker inspect --format='{{.State.Health.Status}}' "$CONTAINER" 2>/dev/null || echo "missing")
  if [ "$STATUS" = "healthy" ]; then
    log "✅ $CONTAINER: healthy"
  elif [ "$STATUS" = "starting" ]; then
    log "⏳ $CONTAINER: starting (waiting)"
  elif [ "$STATUS" = "unhealthy" ] && [ "$CONTAINER" = "$WAZUH_AGENT_CONTAINER" ] \
       && $WAZUH_MANAGER_HEALED && _wait_healthy "$CONTAINER"; then
    log "✅ $CONTAINER: recovered once the manager came back (no restart)"
  elif [ "$STATUS" = "unhealthy" ] && ! $COLIMA_STARTED && ! _upgrade_in_progress; then
    log "AUTO-HEAL: $CONTAINER is unhealthy — restarting"
    if DOCKER_CALL_TIMEOUT=180 docker restart "$CONTAINER" >/dev/null 2>&1 && _wait_healthy "$CONTAINER"; then
      HEALED=true
      [ "$CONTAINER" = "$WAZUH_MANAGER_CONTAINER" ] && WAZUH_MANAGER_HEALED=true
      log "AUTO-HEAL: ✅ $CONTAINER restarted and healthy"
    else
      FAILURES+=("$CONTAINER unhealthy; restart did not recover it")
      log "AUTO-HEAL: ❌ $CONTAINER still not healthy after restart"
    fi
  else
    log "⚠️  $CONTAINER: $STATUS"
    FAILURES+=("$CONTAINER is $STATUS")
  fi
done

# 4c. The gateway's configured DNS servers each answer.
#
# 2026-10-24: AGENTSHROUD_DNS_PRIMARY (docker/.env) still named the Pi-hole's
# old address after it moved (.45 -> .46). Every gateway lookup waited on the
# dead server first: ~400-3000 "failed to query external DNS server" an hour in
# dockerd's journal, gateway gaierror(-3), Telegram/Slack tunnels failing more
# as load grew, until a restart. It was read for hours as "host DNS is broken";
# it was the container config. Only the gateway is probed: OpenClaw has no
# egress by design and resolves through the gateway's proxy. Report only —
# the fix is editing docker/.env and recreating, never a restart.
_DNS_PROBE='import socket, struct, sys
ip = sys.argv[1]
q = struct.pack(">HHHHHH", 0x4153, 0x0100, 1, 0, 0, 0) + b"\x06github\x03com\x00" + struct.pack(">HH", 1, 1)
s = socket.socket(socket.AF_INET6 if ":" in ip else socket.AF_INET, socket.SOCK_DGRAM)
s.settimeout(3)
try:
    s.sendto(q, (ip, 53))
    s.recv(512)
except OSError:
    sys.exit(1)'
_dead_dns_servers() {
  local _c="$1" _ip _try _dead=""
  for _ip in $(docker inspect -f '{{range .HostConfig.Dns}}{{.}} {{end}}' "$_c" 2>/dev/null); do
    for _try in 1 2; do
      docker exec "$_c" python3 -c "$_DNS_PROBE" "$_ip" >/dev/null 2>&1 && continue 2
    done
    _dead="$_dead $_ip"
  done
  echo "${_dead# }"
}
DEAD_DNS=$(_dead_dns_servers "$GATEWAY_CONTAINER")
if [ -z "$DEAD_DNS" ]; then
  log "✅ $GATEWAY_CONTAINER: every configured DNS server answers"
else
  FAILURES+=("DNS server(s) $DEAD_DNS configured for $GATEWAY_CONTAINER do not answer — fix AGENTSHROUD_DNS_PRIMARY/SECONDARY in docker/.env and recreate gateway+openclaw; this is not host DNS")
  log "⚠️  $GATEWAY_CONTAINER: configured DNS server(s) not answering: $DEAD_DNS"
fi

# 5. Run container network diagnostic (if bot is running)
if docker ps --filter name="$BOT_CONTAINER" --format '{{.Status}}' 2>/dev/null | grep -q "Up"; then
  log "Running network diagnostic in bot container..."
  # Capture output and exit code separately — the script exits non-zero when any test
  # fails, which would cause the '|| echo' fallback to fire and corrupt the JSON output.
  DIAG_OUTPUT=$(DOCKER_CALL_TIMEOUT=600 docker exec "$BOT_CONTAINER" bash /app/scripts/container-net-diag.sh --json 2>/dev/null)
  DIAG_RC=$?
  if [ $DIAG_RC -ne 0 ] && [ -z "$DIAG_OUTPUT" ]; then
    # docker exec itself failed (container stopped, script not found, etc.)
    DIAG_FAILS=99
  else
    DIAG_FAILS=$(echo "$DIAG_OUTPUT" | python3 -c "import sys,json; print(json.load(sys.stdin).get('fail',0))" 2>/dev/null || echo 0)
  fi

  # Expected-failure baseline, re-derived live 2026-09-20 (8, was documented
  # as 5). Every one is a direct consequence of egress enforcement: the
  # container has no route off-box and reaches everything through
  # HTTP(S)_PROXY=gateway:8181, which does its own name resolution.
  #   1-2. DNS port           8.8.8.8:53 / 1.1.1.1:53 unreachable
  #   3.   DNS resolution     google.com unresolvable — Docker's embedded
  #        resolver (127.0.0.11) cannot reach its upstreams (1.1.1.1 /
  #        8.8.8.8 / 192.168.64.1). Internal names still resolve
  #        (gateway -> 172.21.0.8), which is all this container needs. The
  #        comment here asserted through 2026-09-20 that DNS resolution
  #        passes — it does not, and does not need to.
  #   4.   Gateway ping       skipped, no gateway to test
  #   5-7. TCP 8.8.8.8:443 / 8.8.8.8:53 / 1.1.1.1:443 closed/blocked
  #   8.   TCP 443 reachability  ENETUNREACH
  # Corroborated by the checks that DO pass: "Direct blocked" (direct HTTPS
  # fails without the proxy — enforcement working as designed), TCP proxy
  # gateway:8181 open, HTTP 405 and HTTPS 404 through the proxy.
  #
  # The count is compared, not just logged. This branch previously reported
  # ANY number of failures as "expected", so a genuinely new failure was
  # absorbed silently — the fake-green pattern CLAUDE.md section 2 prohibits.
  # DIAG_FAILS is also set to 99 when `docker exec` itself fails, which this
  # comparison now surfaces instead of swallowing. Override the baseline via
  # AGENTSHROUD_DIAG_EXPECTED_FAILS when the topology legitimately changes.
  DIAG_EXPECTED_FAILS="${AGENTSHROUD_DIAG_EXPECTED_FAILS:-8}"
  if [ "$DIAG_FAILS" -eq 0 ]; then
    log "✅ Container network diagnostic: all tests passed"
  elif [ "$DIAG_FAILS" -le "$DIAG_EXPECTED_FAILS" ]; then
    log "ℹ️  Container network diagnostic: $DIAG_FAILS/$DIAG_EXPECTED_FAILS expected failure(s) (egress enforcement active)"
  else
    FAILURES+=("container net diag: $DIAG_FAILS failures exceeds expected baseline of $DIAG_EXPECTED_FAILS")
    log "⚠️  Container network diagnostic: $DIAG_FAILS failures exceeds the expected baseline of $DIAG_EXPECTED_FAILS — investigate"
  fi
fi

# ── Daily summary notification logic ─────────────────────────────────────────
STATE=$(read_state)
CONSEC=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('consecutive_fails',0))" 2>/dev/null || echo 0)
HEAL_COUNT=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('heal_count',0))" 2>/dev/null || echo 0)
FAIL_COUNT=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('fail_count',0))" 2>/dev/null || echo 0)
DOCKER_DOWN_COUNT=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('docker_down_count',0))" 2>/dev/null || echo 0)
LAST_DAILY=$(echo "$STATE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('last_daily_summary',0))" 2>/dev/null || echo 0)

# Accumulate event counts — no per-event alerts
if $HEALED; then
  HEAL_COUNT=$((HEAL_COUNT + 1))
fi

if [ ${#FAILURES[@]} -gt 0 ]; then
  CONSEC=$((CONSEC + 1))
  FAIL_COUNT=$((FAIL_COUNT + 1))
else
  CONSEC=0
fi

# Send at most one summary per 24 hours
DAILY_GAP=$((NOW - LAST_DAILY))
if [ "$DAILY_GAP" -gt 86400 ]; then
  if [ ${#FAILURES[@]} -gt 0 ]; then
    CURRENT_STATUS="degraded (${#FAILURES[@]} issue(s))"
  else
    CURRENT_STATUS="healthy"
  fi
  notify "📊 *AgentShroud Daily Summary*
Host: $(hostname)
Time: $(date -u '+%H:%M UTC')
• Auto-heals: $HEAL_COUNT
• Failure events: $FAIL_COUNT
• Docker-down events: $DOCKER_DOWN_COUNT
• Status: $CURRENT_STATUS"
  LAST_DAILY=$NOW
  HEAL_COUNT=0; FAIL_COUNT=0; DOCKER_DOWN_COUNT=0
fi

write_state "{\"consecutive_fails\":$CONSEC,\"heal_count\":$HEAL_COUNT,\"fail_count\":$FAIL_COUNT,\"docker_down_count\":$DOCKER_DOWN_COUNT,\"last_daily_summary\":$LAST_DAILY}"

log "── Health check complete (${#FAILURES[@]} failures) ──"
exit $(( ${#FAILURES[@]} > 0 ? 1 : 0 ))
