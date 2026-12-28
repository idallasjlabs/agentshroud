#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# scripts/lib/runlog.sh — managed run log for scheduled host jobs (SCRUM-860).
#
# Every run writes exactly two lines to ~/Library/Logs/agentshroud-<job>.log:
#   2026-12-28T17:20:01-0500 job=<job> run=<pid> start
#   2026-12-28T17:20:02-0500 job=<job> run=<pid> result=<status> reason="<why>"
# <status> is one of ok | failed | skipped | timed_out, so a run that did
# nothing ("skipped") never reads like one that worked ("ok").
#
# Size cap: before each write, a file at or over RUNLOG_MAX_BYTES (default
# 1 MiB) is moved to <file>.1, replacing the previous .1. At most ~2 MiB per
# job, ever. Reasons are flattened to one line, capped at 300 characters, and
# token-shaped values are masked, so a log line can neither be forged nor
# carry a secret.
#
# Usage:  . scripts/lib/runlog.sh; runlog_start <job>; ...; runlog_result <status> "<reason>"
# Env:    RUNLOG_DIR (default ~/Library/Logs), RUNLOG_MAX_BYTES (default 1048576)

_runlog_ts() { date '+%Y-%m-%dT%H:%M:%S%z'; }

_runlog_write() {
  local dir="${RUNLOG_DIR:-$HOME/Library/Logs}"
  local f="$dir/agentshroud-${RUNLOG_JOB:-unknown}.log"
  local max="${RUNLOG_MAX_BYTES:-1048576}"
  mkdir -p "$dir" 2>/dev/null || return 0
  if [ -f "$f" ] && [ "$(wc -c < "$f" | tr -d ' ')" -ge "$max" ]; then
    mv -f "$f" "$f.1" 2>/dev/null || :
  fi
  printf '%s job=%s run=%s %s\n' "$(_runlog_ts)" "${RUNLOG_JOB:-unknown}" "${RUNLOG_RUN:-$$}" "$1" >> "$f" 2>/dev/null || :
}

_runlog_clean() {
  # One line, no quotes or control characters, tokens masked, 300 chars max.
  printf '%s' "$1" | tr '\n\r\t' '   ' | tr -d '"\\' | tr -cd '[:print:]' \
    | sed -E -e 's/(Bearer|Basic|Token) [^ ]+/\1 <REDACTED>/g' \
             -e 's/(sk|ghp|gho|xox[abp]|AKIA)[-_A-Za-z0-9]{8,}/<REDACTED>/g' \
             -e 's/(([Kk]ey|KEY|[Tt]oken|TOKEN|[Ss]ecret|SECRET|[Pp]assword|PASSWORD|[Pp]asswd|[Pp]wd)[=:] *)[^ ]+/\1<REDACTED>/g' \
    | cut -c1-300
}

runlog_start() {
  RUNLOG_JOB="$(printf '%s' "${1:-unknown}" | tr -cd 'A-Za-z0-9._-')"
  RUNLOG_RUN="$$"
  _runlog_write "start"
}

runlog_result() {
  local status="${1:-}" reason
  reason="$(_runlog_clean "${2:-}")"
  case "$status" in
    ok|failed|skipped|timed_out) ;;
    *) reason="$(_runlog_clean "invalid status $status: ${2:-}")"; status=failed ;;
  esac
  _runlog_write "result=$status reason=\"$reason\""
}
