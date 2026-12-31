#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# sunday-upgrade.sh — Weekly (Sunday) upgrade run as a REMOTE CONTROL session
# (owner sketch 2026-08-30): the run is visible and steerable from the phone
# via claude.ai, instead of a blind headless `claude -p`.
#
# The session is driven by prompts/sunday-upgrade.md (owner-authored).
# Permission mode is acceptEdits — file edits auto-approve; Bash calls queue
# permission requests to the connected phone/desktop unless
# SUNDAY_UPGRADE_AUTON=1 (set by default in
# com.agentshroud.sunday-upgrade.plist as of 2026-09-06 — the job must run
# fully unattended every week, not opt-in per run).
#
# MUST run on the HOST (Hermes container has no claude/gh/repo — verified
# 2026-08-30). After the tmux session ends, the watcher stages the report
# into the hermes-config volume for the "Sunday Upgrade Report" no-agent
# cron (Sun 08:30 ET) to deliver via Telegram.
#
# Exit codes (also recorded as exit_code in launcher-<account>-<date>.json):
#   0    done: the session reported ALL GREEN, PARTIAL or ROLLED BACK
#        (sentinel written), or there was nothing to do (stage noop)
#   1    the session died during boot
#   2    unknown argument
#   3    fetching main from origin failed after 5 attempts
#   4    checkout not on main with uncommitted changes, or main diverged
#   5    deferred: host memory pressure critical
#   6    timed out (170 min budget or the 07:20 cutoff)
#   7    stack degraded: restart and rollback both failed, human required
#   8    the session ended ABORTED, without a status, or with an unknown one
#   9    the session reported BLOCKED (<gate>); nothing applied
#   10   a Claude Code dialog was waiting for input at boot; session killed
#   11   preflight failed (scripts/sunday-preflight.sh): a need of the run is
#        not met; nothing was built and no session was started
#   12   held: <handoff-dir>/HOLD-<account> is in place and in date (SCRUM-896);
#        nothing started. Delete the file to release the hold.
#   13   the hold file has no reason= or no valid until=YYYY-MM-DD; nothing
#        started. Fix or delete it.
#   126  colima start failed;  127  a required binary is missing
# Only 0 writes the day's sentinel; every other exit leaves the next fire to
# retry.

set -euo pipefail

# PATH hardening — DO NOT rely on the caller's PATH alone.
# launchd and cron both hand a job a minimal PATH that excludes Homebrew's bin
# dir, which is where tmux/claude/gh live on these machines. The 2026-09-06 dev
# run died at the `tmux new-session` line with "tmux: command not found" because
# that account's INSTALLED plist predates the PATH key in this repo's copy — a
# hand-copied plist that drifted. Setting PATH here too makes the script correct
# under any invocation (launchd, cron, manual, ssh) regardless of plist drift.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH:-}"

# Fail loudly and specifically if a required binary is missing, instead of dying
# 40 lines later with a bare "command not found" that takes a session to diagnose.
missing=""
for _bin in tmux claude docker colima git; do
  command -v "$_bin" >/dev/null 2>&1 || missing="${missing} ${_bin}"
done
if [ -n "$missing" ]; then
  echo "[sunday-upgrade] FATAL: required binary/binaries not on PATH:${missing}" >&2
  echo "[sunday-upgrade] PATH was: $PATH" >&2
  exit 127
fi

# ── Colima auto-start ─────────────────────────────────────────────────────────
# Added 2026-09-19, the night before this job's first unattended Sunday firing:
# neither this account nor the dev account has a LaunchAgent that brings Colima
# back up after a reboot (confirmed empty on both -- `launchctl list | grep
# colima` and `~/Library/LaunchAgents/` had nothing), and this script never
# checked or started it either -- DOCKER_HOST above just points at a socket
# that may not exist yet. Without this, tmux/claude/git all launch fine (none
# of them need Docker), so the mission session would start successfully and
# only fall apart confusingly on its FIRST real docker call, deep inside the
# mission, instead of failing fast and clearly right here. Idempotent: a
# `colima status` check up front means an already-running Colima (the normal
# case on any non-post-reboot Sunday) costs one fast status call, not a
# needless restart.
if ! colima status >/dev/null 2>&1; then
  echo "[sunday-upgrade] Colima is not running -- starting it before anything else needs Docker..."
  if ! timeout 300 colima start; then
    echo "[sunday-upgrade] FATAL: colima start failed or did not finish within 300s." >&2
    echo "[sunday-upgrade] Nothing past this point can reach Docker. Resolve manually: colima start" >&2
    exit 126
  fi
  echo "[sunday-upgrade] Colima started."
else
  echo "[sunday-upgrade] Colima already running."
fi

# ── On-demand invocation (owner directive 2026-09-15) ────────────────────────
# The weekly launchd firing is not the only way this must run: a major advisory
# can land on a Tuesday. The idempotency guards below deliberately make a second
# run on the same day a no-op, which is right for launchd retries and wrong for
# "a CVE just dropped, run it now" — so --force is the documented escape hatch.
#
#   bash scripts/sunday-upgrade.sh                       # normal (launchd/weekly)
#   bash scripts/sunday-upgrade.sh --force               # run now, ignore today's guards
#   bash scripts/sunday-upgrade.sh --force --reason "GHSA-xxxx dropped"
#
# --force does NOT weaken any safety gate inside sunday-upgrade-apply.sh: the
# preflight/scan/verify/soak/rollback and the no-op gate all still apply. It
# only bypasses the "already ran today" short-circuit.
FORCE=0
RUN_REASON="scheduled weekly run"
# Kept for the re-exec after a fast-forward (below). The ${arr[@]+...} form is
# required: bash 3.2 (macOS) treats an empty array as unset under `set -u`.
ORIG_ARGS=("$@")
while [ $# -gt 0 ]; do
  case "$1" in
    --force)  FORCE=1; shift ;;
    --reason) RUN_REASON="${2:-unspecified}"; shift 2 ;;
    -h|--help)
      sed -n '1,30p' "${BASH_SOURCE[0]}"
      exit 0 ;;
    *)
      echo "[sunday-upgrade] unknown argument: $1" >&2
      exit 2 ;;
  esac
done

REPO=~/Development/agentshroud
# A forced run must not collide with the day's scheduled session name, or the
# tmux guard below would treat it as "already running" and silently skip.
if [ "$FORCE" -eq 1 ]; then
  SESSION="agentshroud-upgrade-$(date +%F-%H%M%S)"
else
  SESSION="agentshroud-upgrade-$(date +%F)"
fi
PROMPT_FILE="$REPO/prompts/sunday-upgrade.md"
TODAY="$(date +%F)"
LOG="$REPO/reports/upgrade-run-${TODAY}.log"
# The launcher keeps its own log, appended, whoever started it. launchd's
# StandardOutPath only exists under launchd: on 2026-12-01 prod's run was
# started in tmux, the tmux server restarted at 05:33, and every launcher line
# of that run was lost. tee keeps the caller's stdout working as before.
LAUNCHER_LOG="${SUNDAY_LAUNCHER_LOG:-$REPO/reports/sunday/${TODAY}/launcher-$(whoami).log}"
mkdir -p "$(dirname "$LAUNCHER_LOG")" 2>/dev/null || true
exec > >(tee -a "$LAUNCHER_LOG") 2>&1
echo "[sunday-upgrade] $(date '+%F %H:%M:%S') launcher pid $$ started (log: $LAUNCHER_LOG)"
# Prompt's own budget is 90 min. The hard stop must end the watcher (20s boot
# + this + report staging) BEFORE the next 3-hourly retry fires: at 180 the
# 08:00 run was killed at 11:00:40, so the 11:00 fire saw it still alive and
# skipped (2026-10-11). 170 leaves ~9 minutes of margin.
WATCH_TIMEOUT_MIN=170

# _session_guard <session> <max_age_min> — prints none | running | reaped.
# A live session younger than its budget is another fire's run in progress
# (the 03:00 run is still going at the 05:00 fire): leave it alone. One older
# than the budget has outlived the watcher that should have killed it, so it
# is an orphan blocking every retry: kill it. An unreadable age is treated as
# running — never kill a session blind.
_session_guard() {
  local s="$1" max_min="$2" created now
  if ! tmux has-session -t "$s" 2>/dev/null; then
    echo none
    return 0
  fi
  created="$(tmux display-message -p -t "$s" '#{session_created}' 2>/dev/null || echo '')"
  case "$created" in ''|*[!0-9]*) echo running; return 0 ;; esac
  now="$(date +%s)"
  if [ $(( (now - created) / 60 )) -lt "$max_min" ]; then
    echo running
    return 0
  fi
  tmux kill-session -t "$s" 2>/dev/null || true
  if tmux has-session -t "$s" 2>/dev/null; then echo running; else echo reaped; fi
}

# _other_run_live <self> <max_min> — prints the name of another live upgrade
# session younger than its budget, or nothing. _session_guard only knows its
# own name, but a --force run is named agentshroud-upgrade-<date>-HHMMSS: on
# 2026-11-08 the 11:00 cron fire would have found "no session", switched the
# checkout to main under a forced run's build and then stopped its apply.
# Sessions past the budget are left to _session_guard's reaping.
_other_run_live() {
  local self="$1" max_min="$2" now name created
  now="$(date +%s)"
  while read -r name created; do
    case "$name" in agentshroud-upgrade-*) ;; *) continue ;; esac
    [ "$name" = "$self" ] && continue
    case "$created" in ''|*[!0-9]*) echo "$name"; return 0 ;; esac
    if [ $(( (now - created) / 60 )) -lt "$max_min" ]; then echo "$name"; return 0; fi
  done < <(tmux list-sessions -F '#{session_name} #{session_created}' 2>/dev/null || true)
}

# ── Return the checkout to main ─────────────────────────────────────────────
# The run works on chore/upgrade-<date>. It used to LEAVE the checkout there,
# which hard-blocks every later run at the branch guard (exit 4) — on
# 2026-09-21 the 03:00 and 05:00 fires both FATAL'd on the branch left behind
# by the 2026-09-20 run. The job must not sabotage its own next invocation.
#
# Push first so the work is never stranded local-only, then switch back. Both
# steps are skipped when the tree is dirty: a half-finished working tree is
# the one case where switching branches loses work, and losing work is worse
# than leaving the checkout somewhere inconvenient. Called at the end of every
# run and after reaping an orphaned session, whose watcher never got here.
_return_to_main() {
  local branch leftover
  branch="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo '')"
  [ -n "$branch" ] && [ "$branch" != "main" ] || return 0
  leftover="$(git status --porcelain 2>/dev/null | grep -v 'graphify-out/' | grep -v '^??' || true)"
  if [ -n "$leftover" ]; then
    echo "[sunday-upgrade] WARN: staying on '${branch}' — uncommitted changes present." >&2
    echo "[sunday-upgrade] WARN: the NEXT run will fail its branch guard until this is resolved." >&2
    return 0
  fi
  if timeout 60 git push -u origin "$branch" >/dev/null 2>&1; then
    echo "[sunday-upgrade] pushed '${branch}' (work preserved for review)."
  else
    echo "[sunday-upgrade] WARN: could not push '${branch}' — it exists only locally." >&2
  fi
  if git checkout main >/dev/null 2>&1; then
    echo "[sunday-upgrade] checkout returned to main (next run's branch guard will pass)."
  else
    echo "[sunday-upgrade] WARN: could not return the checkout to main." >&2
  fi
}

# _switch_to_main — the branch guard's recovery. The checkout is shared with
# interactive sessions, and one left on a clean feature branch FATAL'd the
# 03:00 and 05:00 fires on 2026-11-01. A clean tree (graphify-out/ and
# untracked files aside) is switched to main; the branch stays local and is
# NOT pushed — it is not the run's work. Uncommitted work is never switched
# away from: returns non-zero and the guard FATALs as before.
_switch_to_main() {
  local branch leftover
  branch="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo '')"
  [ "$branch" != "main" ] || return 0
  leftover="$(git status --porcelain 2>/dev/null | grep -v 'graphify-out/' | grep -v '^??' || true)"
  [ -z "$leftover" ] || return 1
  git checkout -q main 2>/dev/null || return 1
  echo "[sunday-upgrade] NOTE: checkout was on clean branch '${branch}' — switched to main (the branch is kept locally)."
}

cd "$REPO"
mkdir -p reports
# sunday_deadline_epoch / sunday_stop_apply / sunday_restore_stack.
. "$REPO/scripts/lib/sunday-scan.sh"
# upgrade-<date>-dev.md / -prod.md: one shared name let prod overwrite dev's report.
REPORT_MD="$(sunday_report_path "$REPO" "$TODAY" "$(whoami)")"

# Owner notice that does not depend on Hermes: every exit from here on — the
# preflight FATALs, a timeout, a DEGRADED stack — sends one line straight to
# the Bot API (sunday_notify_direct). Hermes's 08:30 report still carries the
# full write-up; this is how a failure reaches the owner when Hermes is down.
# The two "nothing to do" skips set NOTIFY_ON_EXIT=0.
NOTIFY_ON_EXIT=1
HANDOFF_DIR="${SUNDAY_HANDOFF_DIR:-/Users/Shared/agentshroud-sunday}"
# Where the launcher got to, written to the shared dir at launch and on EVERY
# exit (2026-11-01: dev wrote nothing and nobody could tell "cron never fired"
# from "fired and died at the branch guard"). The other account can read it.
LAUNCHER_STAGE=start
LAUNCHER_NOTE=""
# Result-file fields (sunday_write_launcher_status): when this run started and
# where its report goes, so the record alone says how long it ran and where to read.
SUNDAY_RESULT_STARTED="$(date +%s)"
SUNDAY_RESULT_REPORT="${REPORT_MD#"$REPO"/}"
_notify_on_exit() {
  local rc=$? note msg open
  sunday_write_launcher_status "$HANDOFF_DIR" "$TODAY" "${LAUNCHER_STAGE:-unknown}" "$rc" "${LAUNCHER_NOTE:-}" 1
  # Archive this run's transcript (restorable: claude-sessions --restore <id>),
  # whatever the outcome — but never while its session is still running.
  if [ -n "${SESSION_ID:-}" ]; then
    if tmux has-session -t "${SESSION:-}" 2>/dev/null; then
      echo "[sunday-upgrade] transcript ${SESSION_ID} not archived: session ${SESSION} is still running"
    else
      echo "[sunday-upgrade] transcript: $(sunday_archive_session "${HOME}/.claude" "$SESSION_ID")"
    fi
  fi
  [ "${NOTIFY_ON_EXIT:-0}" = 1 ] || return 0
  msg="$(sunday_run_summary "$rc" "${STACK_STATE:-}" "${REPORT_STAGED:-0}" "${CUT_OFF:-0}" "${FINISH_STATUS:-}")"
  # CRITICALs deployed only because the replaced image already had them (the
  # post-build gate blocks just new ones, owner decision 2026-12-15).
  open="$(sunday_open_criticals_line "$REPO/reports/sunday/${TODAY}/scan.json")"
  [ -z "$open" ] || msg="${msg}"$'\n'"${open}"
  note="$(sunday_notify_direct \
    "${SUNDAY_NOTIFY_TOKEN_FILE:-$REPO/docker/secrets/telegram_bot_token_production.txt}" \
    "${SUNDAY_NOTIFY_CHAT_ID:-8096968754}" \
    "$msg")" || true
  echo "[sunday-upgrade] direct owner notice: ${note}"
}
trap _notify_on_exit EXIT
# A launcher that died without reaching its trap left a non-final record;
# say so before this run overwrites it (2026-12-01: "start" all day).
_prev_launcher="${HANDOFF_DIR}/launcher-$(whoami)-${TODAY}.json"
if [ -f "$_prev_launcher" ] && [ "$(sunday_launcher_state "$_prev_launcher")" = stale ]; then
  echo "[sunday-upgrade] WARN: an earlier launcher today died without finishing (stale record: $(tr -d '\n' < "$_prev_launcher"))" >&2
fi
sunday_write_launcher_status "$HANDOFF_DIR" "$TODAY" start 0 "launched: ${RUN_REASON}"

# ── Catch-up days (2026-11-01) ───────────────────────────────────────────────
# Dev's PASS lands anywhere from 04:13 to the next morning, so a prod job that
# can only act on Sunday 06:00 loses the week whenever dev runs late. The plist
# now fires daily; outside Sunday this launcher does real work ONLY when dev has
# passed AND merged and prod has not yet promoted it (state, not a schedule),
# and otherwise exits quietly before touching Colima, git or the model.
if [ "$FORCE" -ne 1 ] && [ "$(date +%u)" != 7 ]; then
  if _pending="$(sunday_catchup_pending "$HANDOFF_DIR" "$TODAY")"; then
    echo "[sunday-upgrade] catch-up: dev PASS ${_pending} is merged and prod has not promoted it — running."
    RUN_REASON="catch-up promotion of dev PASS ${_pending}"
  else
    echo "[sunday-upgrade] not Sunday and no merged, unpromoted dev PASS in the last ${SUNDAY_HANDOFF_MAX_AGE_DAYS:-6} days — nothing to do."
    NOTIFY_ON_EXIT=0
    LAUNCHER_STAGE=noop
    exit 0
  fi
fi

# ── Hold file (SCRUM-896) ────────────────────────────────────────────────────
# Checked here, after the read-only catch-up test (so a quiet no-op day stays
# quiet) and before fetch, Colima network repair, preflight or session. A hold
# applies to --force runs too: release it by deleting the file. An unloaded
# launchd job is not a hold; launchd reloads every plist at login (2026-12-31).
_hold_line="$(sunday_hold_check "$HANDOFF_DIR" "$(whoami)" "$TODAY")" && _hold_rc=0 || _hold_rc=$?
case "$_hold_rc" in
  0) ;;
  1)
    echo "[sunday-upgrade] ${_hold_line} — not running."
    LAUNCHER_STAGE=held; LAUNCHER_NOTE="$_hold_line"; FINISH_STATUS="$_hold_line"
    exit 12 ;;
  2)
    echo "[sunday-upgrade] FATAL: ${_hold_line}" >&2
    LAUNCHER_STAGE=held; LAUNCHER_NOTE="$_hold_line"; FINISH_STATUS="$_hold_line"
    exit 13 ;;
  *)
    echo "[sunday-upgrade] WARN: ${_hold_line}" >&2
    RUN_REASON="${RUN_REASON}; ${_hold_line}" ;;
esac

# Idempotency FIRST, before the branch guard: an overlapping fire must skip,
# not FATAL on the live run's chore branch (2026-10-11 05:00). Guards against
# a manual re-trigger the same day, or launchd re-firing after a delayed wake.
_other="$(_other_run_live "$SESSION" $((WATCH_TIMEOUT_MIN + 10)))"
if [ -n "$_other" ]; then
  echo "[sunday-upgrade] another upgrade run (${_other}) is live and owns this checkout — skipping."
  LAUNCHER_STAGE=noop; LAUNCHER_NOTE="skipped: ${_other} is live"
  NOTIFY_ON_EXIT=0
  exit 0
fi
case "$(_session_guard "$SESSION" $((WATCH_TIMEOUT_MIN + 10)))" in
  running)
    echo "[sunday-upgrade] tmux session ${SESSION} already running — skipping."
    NOTIFY_ON_EXIT=0
    exit 0 ;;
  reaped)
    echo "[sunday-upgrade] WARN: tmux session ${SESSION} outlived its ${WATCH_TIMEOUT_MIN}m budget with no watcher — killed it." >&2
    _return_to_main ;;
esac

# ── Prod waits for dev's merge signal (2026-11-01) ──────────────────────────
# Prod's cutover gate needs dev-merge-commit-<date>.txt, which dev writes only
# after its PR merged. Prod fires once (06:00), so checking at launch lost the
# week whenever dev was still working. Wait here, BEFORE fetching main, so the
# fetch below picks up dev's merge. Armed only by SUNDAY_WAIT_FOR_DEV_UNTIL
# (prod's plist; dev never sets it) and never on --force. On timeout the
# session still launches: its own gate reports BLOCKED and writes the report.
# It waits only while dev's run for today is live (2026-12-12: a catch-up day
# with no dev run lost 40 minutes here, then the promotion to the cutoff).
if [ -n "${SUNDAY_WAIT_FOR_DEV_UNTIL:-}" ] && [ "$FORCE" -eq 0 ]; then
  _dev_signal="${HANDOFF_DIR}/dev-merge-commit-${TODAY}.txt"
  echo "[sunday-upgrade] $(date '+%H:%M:%S') waiting for dev's merge signal ${_dev_signal} until ${SUNDAY_WAIT_FOR_DEV_UNTIL} (only while dev's run today is live)"
  _dev_wait="$(sunday_wait_for_dev_signal "$HANDOFF_DIR" "$TODAY" "$(sunday_deadline_epoch "$SUNDAY_WAIT_FOR_DEV_UNTIL")")"
  echo "[sunday-upgrade] $(date '+%H:%M:%S') dev merge signal: ${_dev_wait}"
fi

# ── Branch/freshness preflight — the job must run against current main ──────
# This script previously trusted whatever was checked out on the host, with no
# `git pull`/`git fetch` anywhere in this file, prompts/sunday-upgrade.md, or
# sunday-upgrade-apply.sh. A fix merged to main mid-week (e.g. 2026-09-12's
# #439) had no way to reach an unattended run until SOME LATER session
# happened to manually check out and pull main first — the 2026-09-06 run
# failed with a stale composer-submission bug that had already been fixed on
# main days earlier (see reports/upgrade-2026-09-06-prod.md, "dev is still on
# the older send-keys version and needs to pull"), and the identical failure
# recurred on 2026-09-13 for the same reason: nobody had happened to git pull
# in between. A host used for interactive dev work (this one) routinely sits
# on a feature branch with uncommitted changes between Sunday runs — exactly
# the state as of 2026-09-16 while this fix was written — so the unattended
# job cannot assume main is checked out either.
#
# Fail loudly here rather than silently run stale code or the wrong branch:
# a launchd/cron failure that emails/logs an actionable error is recoverable;
# a "successful" run against a week-old checkout or someone's feature branch
# is not, and reads as a completed upgrade when nothing current was applied.
# ── Memory precondition ─────────────────────────────────────────────────────
# Refuse to start into a host that is genuinely out of memory. This box runs
# two Colima VMs (dev + prod) on one machine, and a build started into a
# critically-pressured host gets OOM-killed for reasons that appear nowhere in
# this job's log — worse than not starting, because it burns the retry slot AND
# leaves a failure nobody can diagnose from the record.
#
# Keyed on macOS's own pressure level, NOT on free swap. The first version of
# this check used swap headroom and was wrong: on 2026-09-20 this host showed
# 392MB free swap (looks dire) while physical memory was 32% free of 64GB and
# the kernel reported pressure level 2. macOS grows the swap file under load
# and does not release it afterwards, so "free swap" stays near zero on a
# perfectly healthy host — a swap threshold here would defer every run forever,
# which is precisely the failure this job cannot afford.
#
# kern.memorystatus_vm_pressure_level: 1 = normal, 2 = warn, 4 = critical.
# Defer only at critical. Warn is the normal state of a busy build host.
#
# Deferring is safe because retries are scheduled — the next fire re-checks.
# Exit 5 is distinct from 3 (fetch) and 4 (wrong branch) so "deferred for
# memory" is never mistaken for either a success or a hard failure.
# Override with SUNDAY_UPGRADE_SKIP_MEM_CHECK=1.
if [ "${SUNDAY_UPGRADE_SKIP_MEM_CHECK:-0}" != "1" ]; then
  _mem_level="$(sysctl -n kern.memorystatus_vm_pressure_level 2>/dev/null || echo '')"
  if [ -n "$_mem_level" ] && [ "$_mem_level" -ge 4 ] 2>/dev/null; then
    echo "[sunday-upgrade] DEFERRED: host memory pressure is CRITICAL (level ${_mem_level})." >&2
    echo "[sunday-upgrade] A build started now would likely be OOM-killed." >&2
    echo "[sunday-upgrade] Not consuming today's run — the next scheduled retry will re-check." >&2
    exit 5
  fi
  if [ -n "$_mem_level" ]; then
    echo "[sunday-upgrade] memory precondition OK (pressure level ${_mem_level}; 4 would defer)."
  else
    # Never fail the run because the probe itself did not work.
    echo "[sunday-upgrade] NOTE: could not read kern.memorystatus_vm_pressure_level — skipping the memory precondition."
  fi
fi

# Retried, not single-shot. This job fires once a week (0 3 * * 0), so a
# single transient fetch failure forfeits the ENTIRE week — which is exactly
# what happened on 2026-09-20: the 03:02 run died here at the first attempt
# and nothing retried it, so no upgrade ran that Sunday. This host sees
# intermittent transport failures to some CDNs (verified 2026-09-20: streams
# from files.pythonhosted.org abort at random sizes with TLS "bad decrypt",
# while a 41.9MB file from another host downloads fine), so one blip must not
# cost a week. Backoff is 30/60/90/120s — about 5 minutes total, negligible
# against a weekly job with a 90-minute budget.
#
# `timeout 60` is load-bearing, not decorative: this host has a documented
# git push/fetch HTTP/2 hang (retry with -c http.version=HTTP/1.1 fixes it
# interactively) that blocks INDEFINITELY rather than failing fast. Without a
# timeout, a single hung attempt never reaches the retry loop's own backoff
# logic at all -- the whole script just sits here until something external
# (cron's own enforcement, if any) eventually kills it, producing a run that
# is silently absent from the log after "memory precondition OK" with no
# FATAL, no report, nothing to retry against (root-caused 2026-09-27 after
# prod's scheduled run went silent exactly at this point for 2.5+ hours).
_fetch_ok=0
for _try in 1 2 3 4 5; do
  if timeout 60 git fetch origin main >/dev/null 2>&1; then
    _fetch_ok=1
    [ "$_try" -gt 1 ] && echo "[sunday-upgrade] git fetch succeeded on attempt ${_try}."
    break
  fi
  if [ "$_try" -lt 5 ]; then
    echo "[sunday-upgrade] git fetch origin main failed (attempt ${_try}/5) — retrying in $((_try * 30))s."
    sleep $((_try * 30))
  fi
done
if [ "$_fetch_ok" -ne 1 ]; then
  echo "[sunday-upgrade] FATAL: git fetch origin main failed after 5 attempts — check network/auth before the next scheduled run." >&2
  LAUNCHER_STAGE=fetch; LAUNCHER_NOTE="git fetch origin main failed after 5 attempts"
  exit 3
fi
_current_branch="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo '')"
LAUNCHER_STAGE="branch-guard"
if [ "$_current_branch" != "main" ]; then
  if ! _switch_to_main; then
    LAUNCHER_NOTE="checkout is on branch '${_current_branch}', not main, with uncommitted changes"
    echo "[sunday-upgrade] FATAL: repo checkout is on branch '${_current_branch}', not main, with uncommitted changes." >&2
    echo "[sunday-upgrade] The unattended upgrade must run against main. Commit or stash, then: git -C '$REPO' checkout main" >&2
    exit 4
  fi
fi
# A blanket FATAL-on-any-dirty-file here contradicts this job's own mission
# (prompts/sunday-upgrade.md, "Preflight" ground rules): graphify-out/** NEVER
# counts as dirty (repo hooks regenerate it every branch switch), and other
# pre-existing uncommitted files should be listed and PROCEEDED past, not
# treated as fatal — this script never commits or builds from the working
# tree itself, so unrelated WIP elsewhere in the repo is not its concern. This
# host is explicitly documented above as "routinely" carrying uncommitted
# state between Sunday runs, so an unconditional FATAL here reliably blocked
# every unattended run before the mission ever got a chance to start —
# confirmed live 2026-09-17 (this script's own prior bugfix commit was still
# unstaged when this check fired). The real, safety-critical dirty-build gate
# already lives downstream in sunday-upgrade-apply.sh's `_dirty_build_files`
# (only the actual Docker build context, hard-refuses without
# --allow-dirty-build) — this launcher-level check only needs to catch a
# genuinely broken checkout, not routine dev-host state.
# Unanchored `grep -v` (not `^.. graphify-out/`) is deliberate: git quotes
# porcelain paths containing spaces/special chars, so an anchored pattern
# misses those lines — same defect already fixed in sunday-upgrade-apply.sh's
# _dirty_build_files (see its comment for the 17999-vs-68 miscount).
_dirty="$(git status --porcelain 2>/dev/null | grep -v 'graphify-out/' || true)"
if [ -n "$_dirty" ]; then
  _n="$(printf '%s\n' "$_dirty" | wc -l | tr -d ' ')"
  echo "[sunday-upgrade] NOTE: ${_n} uncommitted change(s) present outside graphify-out/ — proceeding (this script does not build or commit from the working tree):" >&2
  printf '%s\n' "$_dirty" | sed 's/^/[sunday-upgrade]   /' >&2
fi
# `is-ancestor HEAD origin/main` alone only detects "local is behind or equal".
# When local has unpushed commits ahead of origin/main (e.g. a same-session
# graphify-refresh commit sweep) that check is FALSE too, indistinguishable
# from true divergence — a real run on 2026-09-17 hit this exact case (68
# local-only commits, 0 behind) and FATAL'd on "diverged" when there was
# nothing to fast-forward and nothing wrong. Only neither-is-ancestor is a
# genuine divergence that `--ff-only` cannot resolve.
if git merge-base --is-ancestor origin/main HEAD 2>/dev/null; then
  echo "[sunday-upgrade] ✓ main is at or ahead of origin/main ($(git rev-parse --short HEAD)) — nothing to fast-forward"
elif git merge-base --is-ancestor HEAD origin/main 2>/dev/null; then
  _before_sha="$(git rev-parse --short HEAD)"
  LAUNCHER_STAGE=fast-forward
  # An untracked file at a path the merge adds makes git abort the whole
  # fast-forward (and under set -e, this launcher). Park such files first.
  sunday_move_aside_untracked_collisions "$REPO" origin/main
  if ! git merge --ff-only origin/main; then
    LAUNCHER_NOTE="git merge --ff-only origin/main failed (local changes in the way?)"
    echo "[sunday-upgrade] FATAL: could not fast-forward main — see git's message above." >&2
    exit 4
  fi
  echo "[sunday-upgrade] ✓ Fast-forwarded main ${_before_sha} → $(git rev-parse --short HEAD)"
  # bash reads a script incrementally from disk. If that merge rewrote THIS file
  # (or the lib it sourced), the rest of this run would execute a splice of old
  # and new text — a hazard on exactly the weeks a launcher fix was merged.
  # Start over from the new files; SUNDAY_REEXECED stops any loop. `exec` does
  # not fire the EXIT trap, so there is no stray owner notice.
  if [ -z "${SUNDAY_REEXECED:-}" ] \
     && ! git diff --quiet "$_before_sha" HEAD -- scripts/sunday-upgrade.sh scripts/lib/sunday-scan.sh; then
    echo "[sunday-upgrade] launcher or lib changed in that fast-forward — re-executing from the new files."
    export SUNDAY_REEXECED=1
    exec /bin/bash "$REPO/scripts/sunday-upgrade.sh" ${ORIG_ARGS[@]+"${ORIG_ARGS[@]}"}
  fi
else
  LAUNCHER_NOTE="local main has diverged from origin/main"
  echo "[sunday-upgrade] FATAL: local main has diverged from origin/main — cannot fast-forward." >&2
  echo "[sunday-upgrade] Resolve manually: git -C '$REPO' log --oneline main..origin/main" >&2
  exit 4
fi

# Skip only on a run that actually COMPLETED, tracked by an explicit sentinel.
# Previously this tested `[ -s "$REPORT_MD" ]`, which meant any run that died
# partway after writing even a stub report permanently blocked every retry for
# the rest of that day — the failure mode was self-perpetuating. A report that
# exists without its sentinel is an incomplete run and MUST be retryable.
DONE_MARKER="$REPO/reports/.upgrade-${TODAY}.done"
if [ "$FORCE" -eq 1 ]; then
  echo "[sunday-upgrade] --force: on-demand run (reason: ${RUN_REASON})"
  echo "[sunday-upgrade] --force: bypassing today's completion/report guards."
  echo "[sunday-upgrade] --force: all safety gates in sunday-upgrade-apply.sh still apply."
elif [ -f "$DONE_MARKER" ]; then
  echo "[sunday-upgrade] run already completed today (${DONE_MARKER}) — skipping."
  NOTIFY_ON_EXIT=0
  exit 0
fi
if [ -s "$REPORT_MD" ]; then
  echo "[sunday-upgrade] NOTE: report ${REPORT_MD} exists but has no completion sentinel — treating as an incomplete run and re-running."
fi

# Permission posture for an UNATTENDED run.
#
# `acceptEdits` was wrong here and cost three weeks. It auto-accepts file edits
# but still PROMPTS for Bash, and a prompt in an unattended session is an
# infinite hang: nobody is there to answer it. That is the direct cause of the
# 2026-09-20 ten-hour run, and of the 2026-09-21 run that sat from 08:00 on
# "Do you want to make this edit to .pre-commit-config.yaml?".
#
# It also hid a release blocker. The job appeared to work on this host only
# because .claude/settings.local.json had accumulated 287 allow rules (265 of
# them Bash) from prompts answered by hand over weeks. That file is gitignored,
# so a fresh clone has none of them and stalls on the first Bash call. The
# job's reliability was a function of how many prompts someone had previously
# clicked on that particular machine — not a property that can be shipped.
#
# `dontAsk` never prompts, so the run CANNOT hang. Anything outside the
# committed allowlist in .claude/settings.json is denied and fails visibly in
# the log instead of silently proceeding. When a run trips on a missing rule
# the fix is to add it to that committed, reviewable file — not to click yes at
# 3am and leave the next machine with the same gap.
#
# The security boundary is unchanged and does not depend on prompts: the deny
# rules (secrets, .env) and the PreToolUse hooks (block_credential_read,
# block_credential_write, block_main_commits, warn_dangerous_bash) still run.
# Hooks refuse with exit 2, which RETURNS CONTROL instead of hanging — that is
# what makes them the correct boundary for unattended work.
#
# Override for a one-off run if dontAsk proves too strict:
#   SUNDAY_UPGRADE_PERMISSION_MODE=bypassPermissions
# Do NOT make that the default: it grants everything, which is precisely the
# posture this change exists to avoid shipping to other people.
EXTRA="--permission-mode ${SUNDAY_UPGRADE_PERMISSION_MODE:-dontAsk}"
# The handoff dir (dev-result JSON, apply lock) sits outside the repo. With the
# user-level blockReadsOutsideWorkingDirectories (prod), the committed
# additionalDirectories entry did not make it readable — a dontAsk probe on
# 2026-10-28 was denied `ls` on it until `--add-dir` was passed; the 2026-10-25
# run died on exactly that read. --add-dir is variadic like --allowedTools; the
# `--` before the mission terminates it.
# Since Claude Code 2.1.326, --add-dir opens a folder-trust dialog unless the
# account has trusted the dir by starting Claude Code in it once (dev did on
# 2026-11-30, after all five 2026-11-29 fires sat on the dialog for 170
# minutes). It stays: a 2026-11-30 probe without it ran only on dev, not under
# prod's settings. If any dialog comes back, the boot check below
# (_check_dialog) ends the run in seconds with exit 10, not 170 minutes.
EXTRA="$EXTRA --add-dir ${SUNDAY_HANDOFF_DIR:-/Users/Shared/agentshroud-sunday}"
if [ "${SUNDAY_UPGRADE_AUTON:-0}" = "1" ]; then
  EXTRA="$EXTRA --allowedTools Bash,Read,Edit,Write,Glob,Grep"
fi

# A VM that lost its outbound network fails every build (2026-12-13 attempt 1).
# Dev restarts its own VM; prod only reports it — that restart is the owner's.
LAUNCHER_STAGE=vm-network
_vm_restart=0
[ "$(whoami)" = "agentshroud-bot" ] && _vm_restart=1
echo "[sunday-upgrade] $(date '+%H:%M:%S') VM outbound network: $(sunday_ensure_vm_network "$_vm_restart")"

# Every need of the run, checked in seconds before anything is built or a
# session is started (PM order 2026-12-30-agentshroud-sunday-ready, item 7).
# A missing guard file, an unapproved MCP server, a missing trust, too little
# disk: each used to surface 80-170 minutes later as a TIMED OUT run.
LAUNCHER_STAGE=preflight
if ! _pf_out="$(bash "$REPO/scripts/sunday-preflight.sh" --repo "$REPO" --handoff "$HANDOFF_DIR" 2>&1)"; then
  printf '%s\n' "$_pf_out" | sed 's/^/[sunday-upgrade] preflight: /'
  LAUNCHER_NOTE="$(printf '%s\n' "$_pf_out" | grep -m1 '^FAIL' | cut -c1-280)"
  FINISH_STATUS="${LAUNCHER_NOTE:-a preflight check failed}"
  echo "[sunday-upgrade] $(date '+%H:%M:%S') FATAL: preflight failed — nothing started. ${LAUNCHER_NOTE}" >&2
  exit 11
fi
printf '%s\n' "$_pf_out" | sed 's/^/[sunday-upgrade] preflight: /'

# Dev: every mechanical bump is committed on chore/upgrade-<today> BEFORE the
# session starts, so none of it depends on the session's time budget
# (owner escalation 2026-12-15). The table is reports/sunday/<today>/inventory.md.
if [ "$(whoami)" = "agentshroud-bot" ]; then
  LAUNCHER_STAGE=prepare
  echo "[sunday-upgrade] $(date '+%H:%M:%S') upgrade branch: $(sunday_prepare_dev_branch "$REPO" "$TODAY") (inventory: reports/sunday/${TODAY}/inventory.md)"
fi

LAUNCHER_STAGE=session
echo "[sunday-upgrade] $(date '+%H:%M:%S') launching remote-control session '$SESSION'"
# NO pipe on claude's stdout: piping (e.g. `| tee`) makes stdout a non-TTY,
# claude falls back to --print mode, demands a prompt argument, and exits
# before send-keys can reach it ("can't find pane", observed 2026-08-30).
# tmux pipe-pane captures the log without stealing the TTY.
#
# Mission is passed as a positional argument at launch (not typed into a
# live composer afterward) — 2026-08-30/09-06: a separate send-keys paste
# followed by a retry-Enter loop was fragile (Claude Code's composer can
# swallow an Enter that arrives too soon after a large paste; the mission
# sat unsubmitted for 40+ min on two separate occasions despite a 3-attempt
# retry). Passing it as an argument at launch removes the race entirely —
# same pattern local-llms/scripts/sunday-maintenance.sh already uses.
#
# The `--` before the mission text is load-bearing, not stylistic. claude's
# `--allowedTools, --allowed-tools <tools...>` is a VARIADIC option (commander.js
# `<tools...>` — confirmed via `claude --help`): with no terminator, it greedily
# consumes every remaining positional argument as more tool names — including
# the entire mission prompt — then further splits each captured token on
# whitespace/comma (its own documented behavior: "Comma or space-separated
# list"). That is exactly what shattered the mission text into hundreds of
# fragments each logged as "Ignoring --allowedTools rule '...'" and left the
# composer completely EMPTY. Confirmed live 2026-09-17 by bisecting the actual
# bug with isolated tmux probes: (1) proved bash/tmux argv-passing itself was
# already 100% correct — the mission arrived as one intact argument either
# way; (2) proved even a two-word prompt failed identically, with or without
# --remote-control, ruling out prompt size/markdown entirely; (3) `claude
# --help` named the real cause; (4) a live `-- '<prompt>'` probe fixed it,
# confirmed again with --remote-control included. Every prior run of this job
# had this defect when SUNDAY_UPGRADE_AUTON=1 set --allowedTools — none of
# them ever actually submitted a mission; they sat open until the 180-minute
# watch timeout believing they were unattended.
# The session's last act is writing FINISHED_FILE (prompts/sunday-upgrade.md
# §9): an interactive session never exits on its own, so before this every run
# on record idled until the watcher killed it at the budget, logged TIMED OUT
# and never wrote the sentinel. Cleared here so an earlier run's file can't
# end this one.
FINISHED_FILE="$REPO/reports/sunday/${TODAY}/session-finished"
mkdir -p "$(dirname "$FINISHED_FILE")"
rm -f "$FINISHED_FILE"
# The mission is the prompt plus how this run was started (trigger, reason,
# start time): a forced run after 08:00 is not bound by the 08:00 window, and
# the session cannot know that unless it is told (sunday_run_context).
MISSION_FILE="$REPO/reports/sunday/${TODAY}/mission-${SESSION}.md"
{ cat "$PROMPT_FILE"; sunday_run_context "$FORCE" "$RUN_REASON" "$(date +%H:%M)"
  printf -- '- Report file for this run: %s\n' "${REPORT_MD#"$REPO"/}"; } > "$MISSION_FILE"
# A known id, so the exit trap can archive exactly this run's transcript and
# the launcher record says which one to restore for review.
SESSION_ID="$(sunday_new_session_id)"
export SUNDAY_SESSION_ID="$SESSION_ID"
tmux new-session -d -s "$SESSION" -c "$REPO" \
  "claude --remote-control --name '$SESSION' --session-id '$SESSION_ID' $EXTRA -- \"\$(cat '$MISSION_FILE')\""
tmux pipe-pane -t "$SESSION" -o "cat >> '$LOG'"

# _check_dialog <when> — end the run now if the session's screen shows a
# Claude Code modal (sunday_blocking_dialog). Nobody answers it unattended:
# on 2026-11-29 the --add-dir trust dialog held all five dev fires for 170
# minutes each. Exit 10 writes no sentinel, so the next fire retries; the
# owner notice quotes the dialog so the cause is known without opening a log.
_check_dialog() {
  local when="$1" pane note
  pane="$(tmux capture-pane -p -t "$SESSION" 2>/dev/null || true)"
  note="$(printf '%s\n' "$pane" | sunday_blocking_dialog)" || return 0
  echo "[sunday-upgrade] $(date '+%H:%M:%S') BLOCKED BY A DIALOG (${when}): '${note}' is waiting for input — killing the session." >&2
  printf '%s\n' "$pane" | grep -v '^[[:space:]]*$' | sed 's/^/[sunday-upgrade]   | /' >&2
  tmux kill-session -t "$SESSION" 2>/dev/null || true
  LAUNCHER_STAGE=blocked-dialog
  LAUNCHER_NOTE="dialog ${when}: ${note}"
  FINISH_STATUS="'${note}'"
  exit 10
}

# give it time to boot and register with claude.ai
sleep 20
if ! tmux has-session -t "$SESSION" 2>/dev/null; then
  echo "[sunday-upgrade] ERROR: session died during boot — see $LOG" >&2
  exit 1
fi
_check_dialog "at boot"
echo "[sunday-upgrade] mission submitted at launch — watch/steer from the phone (session: $SESSION)"

# Wait for the session to finish, then stage the report for Hermes delivery.
elapsed=0
TIMED_OUT=0
# Wall-clock cutoff (owner directive 2026-10-18: everything up and usable by
# 08:00). The minute budget above is relative to launch, so a 05:00 retry could
# still be applying at 07:50. 07:20 leaves the restore below its worst case:
# three functional checks with the 600 s cold-boot wait each. Only armed when
# the run starts before it; SUNDAY_UPGRADE_DEADLINE=off disables it.
DEADLINE_EPOCH="$(sunday_deadline_epoch "${SUNDAY_UPGRADE_DEADLINE:-07:20}")"
CUT_OFF=0
[ -n "$DEADLINE_EPOCH" ] && echo "[sunday-upgrade] wall-clock cutoff armed for ${SUNDAY_UPGRADE_DEADLINE:-07:20}"
FINISH_STATUS=""
# Grace for an apply that has already deployed when the budget or the cutoff is
# reached (sunday_cutoff_action): stopping it then leaves the new stack live but
# unverified and unpromoted, as on 2026-12-01. 25 min after 07:20 is 07:45,
# still inside the 08:00 directive; an apply still building is stopped at once.
APPLY_LOCK_DIR="${HANDOFF_DIR}/apply-running.lock.d"
APPLY_GRACE_SEC=$(( ${SUNDAY_APPLY_GRACE_MIN:-25} * 60 ))
GRACE_UNTIL=""
while tmux has-session -t "$SESSION" 2>/dev/null; do
  sleep 60
  if [ -f "$FINISHED_FILE" ]; then
    FINISH_STATUS="$(head -1 "$FINISHED_FILE" | tr -d '\r')"
    echo "[sunday-upgrade] $(date '+%H:%M:%S') session reported finished: ${FINISH_STATUS:-<empty>} — closing it."
    tmux kill-session -t "$SESSION" 2>/dev/null || true
    break
  fi
  # Once more a minute in: a dialog can appear after the first screen draws.
  [ "$elapsed" -eq 0 ] && _check_dialog "80 s after launch"
  elapsed=$((elapsed + 1))
  if [ "$elapsed" -ge "$WATCH_TIMEOUT_MIN" ]; then
    [ -n "$GRACE_UNTIL" ] || GRACE_UNTIL=$(( $(date +%s) + APPLY_GRACE_SEC ))
    if [ "$(sunday_cutoff_action "$APPLY_LOCK_DIR" "$(date +%s)" "$GRACE_UNTIL")" = wait ]; then
      echo "[sunday-upgrade] $(date '+%H:%M:%S') ${WATCH_TIMEOUT_MIN}m budget reached, but the apply has deployed and is verifying — letting it finish (grace until $(date -r "$GRACE_UNTIL" '+%H:%M' 2>/dev/null || date -d "@$GRACE_UNTIL" '+%H:%M'))."
      continue
    fi
    # Actually STOP it. This previously logged a warning, broke out of the
    # wait loop and left the agent running: on 2026-09-20 an 11:00 run was
    # "timed out" at 14:00 and kept working until 21:09 — ten hours against a
    # three-hour ceiling, with the script long since exited. A timeout that
    # does not terminate is not a timeout, and the run has a hard budget.
    echo "[sunday-upgrade] WARN: session exceeded ${WATCH_TIMEOUT_MIN}m — terminating it now." >&2
    tmux kill-session -t "$SESSION" 2>/dev/null || true
    TIMED_OUT=1
    break
  fi
  if [ -n "$DEADLINE_EPOCH" ] && [ "$(date +%s)" -ge "$DEADLINE_EPOCH" ]; then
    [ -n "$GRACE_UNTIL" ] || GRACE_UNTIL=$(( $(date +%s) + APPLY_GRACE_SEC ))
    if [ "$(sunday_cutoff_action "$APPLY_LOCK_DIR" "$(date +%s)" "$GRACE_UNTIL")" = wait ]; then
      echo "[sunday-upgrade] $(date '+%H:%M:%S') cutoff ${SUNDAY_UPGRADE_DEADLINE:-07:20} reached, but the apply has deployed and is verifying — letting it finish (grace until $(date -r "$GRACE_UNTIL" '+%H:%M' 2>/dev/null || date -d "@$GRACE_UNTIL" '+%H:%M'))."
      continue
    fi
    echo "[sunday-upgrade] WARN: wall-clock cutoff ${SUNDAY_UPGRADE_DEADLINE:-07:20} reached — terminating the session now." >&2
    tmux kill-session -t "$SESSION" 2>/dev/null || true
    CUT_OFF=1
    TIMED_OUT=1
    break
  fi
done

# Dev's merge signal for prod, published by this script rather than by the
# agent, and only once the merge SHA the session recorded is on origin/main
# (a signal is proof of state, not of a step); prod waits for it until 06:40.
if [ "$(whoami)" = "agentshroud-bot" ]; then
  timeout 60 git fetch -q origin main 2>/dev/null || true
  echo "[sunday-upgrade] dev merge signal: $(sunday_publish_dev_merge_signal "$REPO" "$HANDOFF_DIR" "$TODAY" || true)"
fi

# Leave the stack working, however the session ended (finished, timed out or
# cut off): stop any apply still running, then check every service with a real
# request, starting the default stack and finally rolling back to today's
# anchor if the check fails. Runs on the checkout as the session left it — a
# cut-off apply normally has the old containers still serving (it recreates
# only after building), so the first check passes and nothing is touched.
sunday_stop_apply "${SUNDAY_HANDOFF_DIR:-/Users/Shared/agentshroud-sunday}/apply-running.lock.d"
STACK_STATE="$(sunday_restore_stack "$REPO/reports/sunday/${TODAY}/rollback.sh")" || true
echo "[sunday-upgrade] $(date '+%H:%M:%S') stack state after run: ${STACK_STATE:-UNKNOWN}"

DELIVER_SRC="$REPORT_MD"
[ -s "$DELIVER_SRC" ] || DELIVER_SRC="$LOG"
# Looked up now, not at launch: the restore above may have restarted Hermes,
# and dev's is agentshroud-dev-hermes-v2 — the old hardcoded prod name meant
# dev never staged a report at all.
HERMES_CONTAINER="$(sunday_hermes_container)"
if [ -s "$DELIVER_SRC" ] && [ -n "$HERMES_CONTAINER" ]; then
  docker exec "$HERMES_CONTAINER" mkdir -p /opt/data/reports
  STAGED="$(mktemp)"
  { cat "$DELIVER_SRC"; printf '\n\nStack state after run: %s%s\n' "${STACK_STATE:-UNKNOWN}" \
      "$([ "$CUT_OFF" = 1 ] && echo " (session cut off at ${SUNDAY_UPGRADE_DEADLINE:-07:20})")"; } > "$STAGED"
  docker cp "$STAGED" "${HERMES_CONTAINER}:/opt/data/reports/sunday-upgrade-latest.md"
  rm -f "$STAGED"
  docker exec -u root "$HERMES_CONTAINER" chown -R hermes:hermes /opt/data/reports
  echo "[sunday-upgrade] report staged for Hermes Telegram delivery"
  REPORT_STAGED=1
else
  echo "[sunday-upgrade] WARN: no report staged (missing report/log, or no Hermes container running)"
fi

_return_to_main

# Completion sentinel — ONLY on a run that genuinely finished. Writing it after
# a timeout marked the day done while the agent was still working (2026-09-20:
# sentinel at 14:00, report actually written at 19:53), which then made every
# remaining retry that day skip. A timed-out run must stay retryable.
if [ "${STACK_STATE:-}" = "STACK_DEGRADED" ]; then
  echo "[sunday-upgrade] $(date '+%H:%M:%S') STACK DEGRADED after the run — restart and rollback both failed, human required." >&2
  exit 7
fi
if [ "${TIMED_OUT:-0}" = "1" ]; then
  echo "[sunday-upgrade] $(date '+%H:%M:%S') run TIMED OUT after ${WATCH_TIMEOUT_MIN}m — no sentinel written, the next scheduled fire will retry." >&2
  exit 6
fi
# The session finished and said how (sunday_finish_outcome). ALL GREEN,
# PARTIAL and ROLLED BACK are reported results: re-running them the same day
# changes nothing, so they write the sentinel. BLOCKED is not final (exit 9):
# on 2026-11-29 prod's "BLOCKED (dev handoff gate)" was recorded as done/exit 0
# with the sentinel, a false success, although the gate opens as soon as dev's
# handoff lands. ABORTED, no status, or an unknown word: exit 8. Neither writes
# the sentinel, so a later fire retries.
read -r LAUNCHER_STAGE _finish_rc _finish_sentinel <<EOF_OUTCOME
$(sunday_finish_outcome "$FINISH_STATUS")
EOF_OUTCOME
if [ "$_finish_sentinel" != 1 ]; then
  LAUNCHER_NOTE="session ended with '${FINISH_STATUS:-no status}'"
  echo "[sunday-upgrade] $(date '+%H:%M:%S') session ended with '${FINISH_STATUS:-no status}' (${LAUNCHER_STAGE}) — no sentinel written, the next scheduled fire will retry." >&2
  exit "$_finish_rc"
fi
touch "$DONE_MARKER"
echo "[sunday-upgrade] $(date '+%H:%M:%S') run complete (sentinel: $DONE_MARKER)"
