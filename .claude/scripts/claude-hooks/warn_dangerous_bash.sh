#!/usr/bin/env bash
set -euo pipefail

# Claude Code passes the tool call as JSON on stdin; CLAUDE_TOOL_INPUT is kept for manual runs.
cmd="${CLAUDE_TOOL_INPUT:-}"
[[ -n "$cmd" || -t 0 ]] || cmd="$(jq -r '.tool_input.command // empty' 2>/dev/null || true)"

# Patterns we want to WARN about (not block)
dangerous_patterns=(
  "rm -rf /"
  "rm -rf ~"
  "rm -rf \\*"
  "curl .*\\|.*sh"
  "wget .*\\|.*sh"
  "chmod -R 777"
  "dd if="
  ":(){ :|:& };:"   # fork bomb
)

for pattern in "${dangerous_patterns[@]}"; do
  if [[ "$cmd" =~ $pattern ]]; then
    echo "⚠️  WARNING: Potentially dangerous command detected:"
    echo "    $cmd"
    echo ""
    echo "Confirm intent before proceeding. Prefer safer alternatives."
    exit 0
  fi
done
