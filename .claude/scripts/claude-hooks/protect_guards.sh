#!/usr/bin/env bash
# protect_guards.sh — PreToolUse hook (Bash) (LLMS-65)
#
# A session must not switch a guard off, skip it or edit it on its own. This
# hook turns every such command into a permission prompt, so only the person at
# the keyboard (Isaiah) can approve it. It never allows anything; it only asks.
#
# Asks when a command:
#   - skips git hooks: --no-verify anywhere, "git commit -n" (and -an, -nm …),
#     core.hooksPath / hooksPath, GIT_CONFIG_PARAMETERS / GIT_CONFIG_COUNT,
#     HUSKY=0, HUSKY_SKIP_HOOKS, SKIP=, PRE_COMMIT_ALLOW_NO_CONFIG,
#     llm-init.allowDefaultBranchCommit
#   - names a guard path (.claude/scripts, .claude/settings*.json, .claude
#     itself, .git/hooks, .git itself, claude-hooks, git hook file names) and is
#     not read-only (a write, redirect, interpreter, chmod, rm, mv, sed -i …)
#   - runs chmod recursively or removes execute bits (chmod -x, a-x, 644 …)
#
# Edit and Write on the same paths are "ask" rules in .claude/settings.json.
# Exit 0 (with an "ask" decision on stdout, or nothing) or exit 2 on bad input.

set -euo pipefail

# shellcheck source=guard_lib.sh
. "$(dirname "$0")/guard_lib.sh" || { echo "BLOCKED: guard_lib.sh missing next to $0 (re-run llm-init)" >&2; exit 2; }

guard_read_cmd
[[ -n "$GUARD_CMD" ]] || exit 0
c="$GUARD_CMD"
why=()

# 1. Skipping git hooks.
while IFS=$'\t' read -r _ sub rest; do
    [[ " $rest " == *" --no-verify "* ]] && why+=("git $sub --no-verify skips git hooks")
    if [[ "$sub" == "commit" ]]; then
        for tok in $rest; do
            [[ "$tok" =~ ^-[A-Za-z]*n[A-Za-z]*$ ]] && { why+=("git commit $tok skips git hooks"); break; }
        done
    fi
done < <(guard_git_calls "$c")
shopt -s nocasematch
[[ "$c" =~ hookspath ]] && why+=("changes core.hooksPath")
shopt -u nocasematch
[[ "$c" =~ (^|[^A-Za-z0-9_])(GIT_CONFIG_PARAMETERS|GIT_CONFIG_COUNT|GIT_CONFIG_KEY_[0-9]+|HUSKY=0|HUSKY_SKIP_HOOKS|SKIP=|PRE_COMMIT_ALLOW_NO_CONFIG) ]] \
    && why+=("sets ${BASH_REMATCH[2]}, which can skip git hooks")
[[ "$c" =~ allowDefaultBranchCommit ]] && why+=("changes llm-init.allowDefaultBranchCommit")

# 2. Guard paths touched by anything that is not read-only.
# Before matching, hide two kinds of text that cannot change a guard (LLMS-83):
#   - paths under .claude/worktrees/ (worktree clean-up), unless the path climbs
#     out with ".." — a guard path further down, e.g. .claude/worktrees/x/.claude/scripts,
#     still matches because only the leading ".claude/worktrees" is replaced;
#   - the value of a quoted message argument (-m, --message, --body, --title,
#     --summary, --description, --comment): single-quoted always, double-quoted
#     only when it holds no "$" or backtick, so command substitution still counts.
# A symlink created into .claude/worktrees/ still asks (it could point at a guard).
cg="$(printf '%s' "$c" | perl -pe '
    s{\.claude/worktrees(?=[/\s"\x27]|$)(?![^\s"\x27]*\.\.)}{WORKTREE}g;
    s{(?:^|(?<=[\s]))(-m|--message|--body|--title|--summary|--description|--comment)([\s=]+)\x27[^\x27]*\x27}{$1$2MSG}g;
    s{(?:^|(?<=[\s]))(-m|--message|--body|--title|--summary|--description|--comment)([\s=]+)"(?:[^"\\\$`]|\\[^\$`])*"}{$1$2MSG}g;
' 2>/dev/null)" || cg="$c"
[[ -n "$cg" ]] || cg="$c"
while IFS= read -r seg; do
    [[ "${seg}" =~ ^[[:space:]]*ln[[:space:]] && "$seg" == *".claude/worktrees"* ]] && { why+=("creates a link inside .claude/worktrees/ (it could point at a guard)"); break; }
done < <(guard_segments "$c")
guard_re='\.claude/(scripts|settings(\.local)?\.json|hooks)|(^|[[:space:]/"'"'"'=])\.claude([[:space:]/"'"'"']|$)|\.git/hooks|(^|[[:space:]/"'"'"'=])\.git([[:space:]/"'"'"']|$)|claude-hooks|(guard_lib|git_guard|protect_guards|block_main_commits|require_impact_analysis|block_credential_(read|write))\.sh|hooks/(pre-commit|pre-push|pre-merge-commit|commit-msg|post-commit|post-checkout|post-merge)'
if [[ "$cg" =~ $guard_re ]]; then
    hit="${BASH_REMATCH[0]}"
    mutating=false
    # LLMS-90: judge read-only-ness on a copy whose quoted text is blanked, so a
    # "|", "(" or ">" inside a jq filter or grep pattern is not read as a pipe,
    # subshell or redirect. A double-quoted string holding "$" or a backtick is
    # kept (command substitution runs). The copy is not made, and the command is
    # judged as written, when it has a newline, a heredoc, $'…' quoting or an
    # unbalanced quote: there the quote boundaries are not certain.
    cq="$(printf '%s' "$cg" | perl -0777 -ne '
        if (/\n|<<|\$\x27/) { print; exit }
        my $o = "";
        while (1) {
            if    (/\G\\./gcs)                 { $o .= "Q" }
            elsif (/\G\x27[^\x27]*\x27/gc)     { $o .= "\x27Q\x27" }
            elsif (/\G("(?:[^"\\]|\\.)*")/gcs) { my $d = $1; $o .= ($d =~ /[\$`]/) ? $d : "\"Q\"" }
            elsif (/\G[^\\\x27"]+/gc)          { $o .= $& }
            elsif (/\G\z/gc)                   { last }
            else                               { print $_; exit }
        }
        print $o;
    ' 2>/dev/null)" || cq="$cg"
    [[ -n "$cq" ]] || cq="$cg"
    stripped="$(printf '%s' "$cq" | sed -E 's/[0-9]*>&[0-9]+//g; s#[0-9&]*>>?[[:space:]]*/dev/null##g')"
    [[ "$stripped" == *">"* ]] && mutating=true
    if ! $mutating; then
        while IFS= read -r seg; do
            w="$(guard_first_word "$seg")"
            [[ -n "$w" ]] || continue
            case "${w##*/}" in
                cat|head|tail|less|more|grep|egrep|fgrep|ls|stat|wc|diff|cmp|file|shellcheck|jq|echo|printf|test|'['|true|cd|pwd|realpath|readlink|basename|dirname|sha256sum|shasum|md5|md5sum|uniq|cut|tr|column|bat|which|type) ;;
                sort) [[ " $seg " =~ [[:space:]](-[A-Za-z]*o|--output) ]] && mutating=true ;;
                yq) [[ " $seg " =~ [[:space:]](-[A-Za-z]*i|--inplace) ]] && mutating=true ;;
                rg) [[ " $seg " =~ [[:space:]]--pre ]] && mutating=true ;;
                sed) [[ " $seg " =~ [[:space:]]-[A-Za-z]*i|--in-place ]] && mutating=true ;;
                find) [[ " $seg " =~ [[:space:]]-(exec|execdir|ok|okdir|delete|fprint|fls) ]] && mutating=true ;;
                git)
                    sub="$(guard_git_calls "$seg" | head -1 | cut -f2)"
                    case "$sub" in
                        diff|log|show|status|ls-files|ls-tree|blame|grep|cat-file|rev-parse|add|commit|check-ignore|branch|switch) ;;
                        *) mutating=true ;;
                    esac ;;
                *) mutating=true ;;
            esac
            $mutating && break
        done < <(guard_segments "$cq")
    fi
    $mutating && why+=("changes a guard file, a settings file or a git hook (${hit})")
fi

# 3. Recursive chmod, or removing execute bits.
while IFS= read -r seg; do
    w="$(guard_first_word "$seg")"
    [[ "${w##*/}" == "chmod" ]] || continue
    if [[ " $seg " =~ [[:space:]](-R|--recursive)[[:space:]] || " $seg " =~ [[:space:]][ugoa]*-[rwX]*x || " $seg " =~ [[:space:]]0?[0-6][0-7][0-7][[:space:]] ]]; then
        why+=("chmod that can switch hooks off (recursive, or removes execute bits)")
        break
    fi
done < <(guard_segments "$c")

(( ${#why[@]} )) || exit 0
summary="$(printf '%s; ' "${why[@]}")"
guard_ask "protect_guards: this command ${summary%; }. Hooks can only be skipped or changed with Isaiah's approval."
exit 0
