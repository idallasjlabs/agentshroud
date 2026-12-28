#!/bin/bash
# omlx-keepwarm.sh — keep the oMLX gemma model resident in memory.
#
# Why: the voice terminal's "direct" path answers via gemma-4-12B-it-4bit on
# the host's oMLX server. The model pages out of memory after a few idle
# minutes; the next voice query then pays a cold reload before the first
# token (measured live 2026-08-28: 5.06s cold vs 0.69s warm for an identical
# tiny completion — the dominant chunk of the user-visible "thinking" delay).
# A 1-token ping every few minutes keeps it hot.
#
# No secret is stored on disk: the API key is read from the running gateway
# container's environment at execution time. If the container is down, the
# ping is skipped (nothing to keep warm for anyway).
#
# Run log (SCRUM-860): every run appends one dated start line and one result
# line (ok / failed / skipped / timed_out + reason) to
# ~/Library/Logs/agentshroud-omlx-keepwarm.log, capped at 1 MiB plus one
# older copy (scripts/lib/runlog.sh). The key is never logged. The crontab
# line below can keep sending stdout to /dev/null: the log is written here.
#
# Install (user crontab):
#   */4 * * * * /Users/ijefferson.admin/Development/agentshroud/scripts/omlx-keepwarm.sh >/dev/null 2>&1

. "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/runlog.sh"
runlog_start omlx-keepwarm

if [ -n "${KEEPWARM_DOCKER:-}" ]; then
  KEY=$("$KEEPWARM_DOCKER" exec agentshroud-gateway printenv OMLX_API_KEY 2>/dev/null)
else
  KEY=$(/usr/local/bin/docker exec agentshroud-gateway printenv OMLX_API_KEY 2>/dev/null \
        || docker exec agentshroud-gateway printenv OMLX_API_KEY 2>/dev/null)
fi
if [ -z "$KEY" ]; then
  runlog_result skipped "gateway container not running or OMLX_API_KEY unset"
  exit 0
fi

code=$(curl -s -m 30 -o /dev/null -w '%{http_code}' -X POST http://localhost:8000/v1/chat/completions \
  -H "Authorization: Bearer $KEY" \
  -H "Content-Type: application/json" \
  -d '{"model":"gemma-4-12B-it-4bit","messages":[{"role":"user","content":"hi"}],"max_tokens":1}')
rc=$?
unset KEY
if [ "$rc" -eq 28 ]; then
  runlog_result timed_out "no reply within 30 s (curl exit 28)"
elif [ "$rc" -ne 0 ]; then
  runlog_result failed "curl exit $rc"
elif [ "$code" = 200 ]; then
  runlog_result ok "HTTP 200"
else
  runlog_result failed "HTTP $code"
fi
exit 0
