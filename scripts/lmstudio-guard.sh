#!/bin/bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# lmstudio-guard.sh — evict deepseek-r1-0528-qwen3-8b from LM Studio whenever
# it is loaded (launchd com.agentshroud.lmstudio-guard, every 180 s).
#
# Same behaviour as the inline `sh -c` the installed plist ran before
# SCRUM-860; what changed is the run log. Every run appends one dated start
# line and one result line (ok / failed / skipped + reason) to
# ~/Library/Logs/agentshroud-lmstudio-guard.log, capped at 1 MiB plus one
# older copy (scripts/lib/runlog.sh). Always exits 0 so launchd keeps the
# schedule; the result line carries the outcome.

MODEL="deepseek-r1-0528-qwen3-8b"
. "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/runlog.sh"
runlog_start lmstudio-guard

LMS="${LMS_BIN:-}"
if [ -z "$LMS" ]; then
  # Same lookup as the pre-SCRUM-860 inline command (`lms` on PATH, then
  # /opt/homebrew/bin/lms). Under launchd's PATH neither exists on marvin
  # (the CLI is in ~/.cache/lm-studio/bin), so today every run logs
  # "skipped". Adding that path changes what the job does: owner's call.
  for c in "$(command -v lms 2>/dev/null)" /opt/homebrew/bin/lms; do
    [ -n "$c" ] && [ -x "$c" ] && { LMS="$c"; break; }
  done
fi
if [ -z "$LMS" ] || [ ! -x "$LMS" ]; then
  runlog_result skipped "lms CLI not found (looked on PATH and in /opt/homebrew/bin)"
  exit 0
fi

ps_out=$("$LMS" ps 2>/dev/null); rc=$?
if [ "$rc" -ne 0 ]; then
  runlog_result skipped "lms ps exit $rc (LM Studio not running)"
  exit 0
fi
if ! printf '%s\n' "$ps_out" | grep -q "$MODEL"; then
  runlog_result ok "$MODEL not loaded, nothing to evict"
  exit 0
fi

err=$("$LMS" unload "$MODEL" 2>&1 >/dev/null); rc=$?
if [ "$rc" -eq 0 ]; then
  runlog_result ok "evicted $MODEL"
else
  runlog_result failed "lms unload exit $rc: $err"
fi
exit 0
