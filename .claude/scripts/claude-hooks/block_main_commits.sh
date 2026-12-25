#!/usr/bin/env bash
# block_main_commits.sh — PreToolUse hook (Bash)
#
# Blocks mutating git commands (commit, push, merge, rebase --onto main)
# when the working directory's current branch is 'main'.
#
# Exit 0  = allow
# Exit 2  = block (Claude Code interprets this as "do not execute the tool")
#
# Override: CLAUDE_ALLOW_MAIN=1 git ...  (for emergency hotfixes only)

set -euo pipefail

# Claude Code passes the tool call as JSON on stdin; CLAUDE_TOOL_INPUT is kept for manual runs.
cmd="${CLAUDE_TOOL_INPUT:-}"
[[ -n "$cmd" || -t 0 ]] || cmd="$(jq -r '.tool_input.command // empty' 2>/dev/null || true)"

# Only care about state-mutating git subcommands, in any part of a compound command
# ("cd x && git commit", "git add -A; git commit"). Words like "commit" in file or
# branch names ("git ls-files | grep block_main_commits") do not count.
segs="${cmd//&&/$'\n'}"; segs="${segs//||/$'\n'}"; segs="${segs//;/$'\n'}"; segs="${segs//|/$'\n'}"
git_opts='([[:space:]]+-[Cc][[:space:]]+[^[:space:]]+)*'
mutating=false
while IFS= read -r seg; do
    if [[ "$seg" =~ ^[[:space:]]*git${git_opts}[[:space:]]+(commit|push|merge)([[:space:]]|$) ]] \
        || [[ "$seg" =~ ^[[:space:]]*git${git_opts}[[:space:]]+rebase[[:space:]].*--onto[[:space:]]+main([[:space:]]|$) ]]; then
        mutating=true; break
    fi
done <<< "$segs"
$mutating || exit 0

# Determine current branch
branch=$(git -C "$(pwd)" branch --show-current 2>/dev/null || echo "")

if [[ "$branch" == "main" ]]; then
    if [[ "${CLAUDE_ALLOW_MAIN:-}" == "1" ]]; then
        echo "WARNING: CLAUDE_ALLOW_MAIN=1 override active — proceeding on main (emergency only)."
        exit 0
    fi
    cat >&2 <<'MSG'
BLOCKED by block_main_commits.sh:

  Current branch is 'main'. All changes must go through a feature branch + PR.

  Create a branch first, in its own command (this hook checks the branch
  before the command runs, so "git checkout -b x && git commit" is blocked):
    git checkout -b <type>/<short-slug>     e.g. fix/hook-message, feat/new-skill

  Then: PR -> merge commit -> delete the branch. Never park a branch.

  Emergency override (dangerous):
    CLAUDE_ALLOW_MAIN=1 git ...
MSG
    exit 2
fi

exit 0
