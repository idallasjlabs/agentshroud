#!/usr/bin/env bash
# git_guard.sh — the default-branch and push rules, enforced by git itself (LLMS-65)
#
# Called from the marked llm-init block in .git/hooks/pre-commit,
# pre-merge-commit and pre-push, so a command that gets past the Claude hooks
# (or runs outside Claude) still meets the same rules:
#   pre-commit, pre-merge-commit  no commit on the default branch
#   pre-push                      no push to refs/heads/<default branch>; in repos
#                                 with .impact-analysis-required, the impact
#                                 analysis gate (require_impact_analysis.sh)
#
# A repo whose own automation must commit on the default branch can be exempted
# with: git config llm-init.allowDefaultBranchCommit true
# Sessions cannot set that on their own (protect_guards.sh asks Isaiah).
# Exit 0 = allow, 1 = block (git aborts the commit or push).

set -uo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=guard_lib.sh
. "$here/guard_lib.sh" || { echo "llm-init git guard: guard_lib.sh missing next to $0 (re-run llm-init)" >&2; exit 1; }

root="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "llm-init git guard: not inside a git work tree" >&2; exit 1; }
prot="$(guard_protected "$root")"
br="$(guard_branch "$root")"

block() {
    printf 'BLOCKED by the llm-init git guard (%s): %s\n' "$mode" "$1" >&2
    printf '  Changes to the default branch go through a feature branch and a pull request.\n' >&2
    exit 1
}

mode="${1:-}"
case "$mode" in
    pre-commit|pre-merge-commit)
        if [[ -n "$br" && " $prot " == *" $br "* ]]; then
            [[ "$(git -C "$root" config --get llm-init.allowDefaultBranchCommit 2>/dev/null)" == "true" ]] && exit 0
            block "commit on the default branch '$br'"
        fi ;;
    pre-push)
        while read -r _lref _lsha rref _rsha; do
            [[ "$rref" == refs/heads/* ]] || continue
            r="${rref#refs/heads/}"
            [[ " $prot " == *" $r "* ]] && block "push to the default branch '$r'"
        done
        if [[ -f "$root/.impact-analysis-required" ]]; then
            ( cd "$root" && CLAUDE_TOOL_INPUT="git push" bash "$here/require_impact_analysis.sh" ) \
                || block "the impact analysis gate failed (see above)"
        fi ;;
    *)
        echo "usage: git_guard.sh pre-commit|pre-merge-commit|pre-push" >&2
        exit 1 ;;
esac
exit 0
