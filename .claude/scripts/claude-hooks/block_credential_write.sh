#!/usr/bin/env bash
# .claude/scripts/claude-hooks/block_credential_write.sh
#
# PreToolUse hook for Edit and Write.
# Scans the content being written for high-entropy strings matching common
# credential patterns. Blocks the tool call with exit 2 if a match is found.
#
# Patterns are derived from .semgrep.yml (CWE-798) and common credential formats
# seen in this repo.
#
# Override: CLAUDE_ALLOW_CREDENTIAL_WRITE=1 (emergency use only — documented action required)

set -euo pipefail

# Claude Code passes the tool call as JSON on stdin: Write sends tool_input.content,
# Edit sends tool_input.new_string. CLAUDE_TOOL_INPUT (raw text) is kept for manual runs.
input="${CLAUDE_TOOL_INPUT:-}"
[[ -n "$input" || -t 0 ]] || input="$(jq -r '.tool_input | [.content, .new_string, (.edits[]?.new_string)] | map(select(. != null)) | join("\n")' 2>/dev/null || true)"

# If no input, nothing to scan
[[ -z "$input" ]] && exit 0

# Override escape hatch
if [[ "${CLAUDE_ALLOW_CREDENTIAL_WRITE:-}" == "1" ]]; then
    echo "[block_credential_write] CLAUDE_ALLOW_CREDENTIAL_WRITE=1 override active — proceeding"
    exit 0
fi

# Secret patterns to detect in written content
# Ordered from most specific to most general
declare -a PATTERNS=(
    # Slack tokens
    "xoxb-[0-9A-Za-z-]+"
    "xapp-[0-9A-Za-z-]+"
    # GitHub tokens
    "ghp_[0-9A-Za-z]{36}"
    "github_pat_[0-9A-Za-z_]+"
    # OpenAI / Anthropic keys
    "sk-[A-Za-z0-9]{20,}"
    "sk-ant-[A-Za-z0-9-]+"
    # AWS access keys
    "AKIA[0-9A-Z]{16}"
    "ASIA[0-9A-Z]{16}"
    # 1Password / secret manager references that contain the value inline
    # (op:// refs are OK — they're pointers, not values)
    # JWT (three base64url segments separated by dots)
    "eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+"
    # Telegram bot tokens (digits:alphanum, 45+ chars)
    "[0-9]{8,12}:[A-Za-z0-9_-]{35,}"
    # 40-character hex strings (common secret/key format)
    "[0-9a-f]{40}"
    "[0-9A-F]{40}"
)

for pattern in "${PATTERNS[@]}"; do
    if echo "$input" | grep -qE "$pattern" 2>/dev/null; then
        echo "" >&2
        echo "BLOCKED [block_credential_write]: potential secret detected in written content." >&2
        echo "  Matched pattern: $pattern" >&2
        echo "" >&2
        echo "  Rule R2 — Never write secret values into source files." >&2
        echo "  Use environment variables, Docker secrets, or op:// references instead." >&2
        echo "" >&2
        echo "  If this is a test fixture (fake token for unit tests):" >&2
        echo "    Use an obviously-fake value like 'xoxb-test-123' that does NOT" >&2
        echo "    match the length/entropy of a real token, or set:" >&2
        echo "    CLAUDE_ALLOW_CREDENTIAL_WRITE=1 (document why in the commit message)" >&2
        echo "" >&2
        exit 2
    fi
done

exit 0
