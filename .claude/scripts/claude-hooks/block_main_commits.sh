#!/usr/bin/env bash
# block_main_commits.sh — PreToolUse hook (Bash)
#
# Blocks git commands that change the repo's default branch (origin/HEAD when it
# is known, otherwise main and master) outside a branch and pull request:
#   - on the default branch: commit, merge (except --ff-only/--abort), pull
#     (except --ff-only), rebase, cherry-pick, revert, am
#   - from any branch: push whose destination is the default branch (main,
#     HEAD:main, +x:refs/heads/main, :main, --delete main, --all, --mirror),
#     update-ref of refs/heads/<default>
# The whole command is parsed (guard_lib.sh): compound commands, subshells,
# bash -c, eval, xargs, env prefixes and git -C all count. git's own
# pre-commit and pre-push hooks enforce the same rules outside Claude
# (git_guard.sh, installed by llm-init).
#
# Exit 0 = allow, exit 2 = block. CLAUDE_ALLOW_MAIN=1 in the command no longer
# allows anything: it turns the block into a permission prompt, so only the
# person at the keyboard can approve it (LLMS-65).

set -euo pipefail

# shellcheck source=guard_lib.sh
. "$(dirname "$0")/guard_lib.sh" || { echo "BLOCKED: guard_lib.sh missing next to $0 (re-run llm-init)" >&2; exit 2; }

guard_read_cmd
[[ -n "$GUARD_CMD" ]] || exit 0

override=false
[[ "$GUARD_CMD" =~ (^|[^A-Za-z0-9_])CLAUDE_ALLOW_MAIN=1 ]] && override=true

reasons=()
first_branch=""
while IFS=$'\t' read -r dir sub rest; do
    prot="$(guard_protected "$dir")"
    br="$(guard_branch "$dir")"
    on_prot=false
    [[ -n "$br" && " $prot " == *" $br "* ]] && on_prot=true
    case "$sub" in
        commit|cherry-pick|revert|am|rebase)
            $on_prot && reasons+=("git $sub on the default branch '$br'") ;;
        merge)
            if $on_prot && [[ " $rest " != *" --ff-only "* && " $rest " != *" --abort "* ]]; then
                reasons+=("git merge on the default branch '$br'")
            fi ;;
        pull)
            if $on_prot && [[ " $rest " != *" --ff-only "* ]]; then
                reasons+=("git pull without --ff-only on the default branch '$br'")
            fi ;;
        push)
            read -r -a args <<< "$rest" || true
            pos=()
            skip=false
            for a in "${args[@]+"${args[@]}"}"; do
                if $skip; then skip=false; continue; fi
                case "$a" in
                    --all|--mirror|--branches) reasons+=("git push $a can update the default branch") ;;
                    -o|--push-option|--repo|--receive-pack|--exec) skip=true ;;
                    -*) ;;
                    *) pos+=("$a") ;;
                esac
            done
            if (( ${#pos[@]} <= 1 )); then
                $on_prot && reasons+=("git push from the default branch '$br'")
            else
                for r in "${pos[@]:1}"; do
                    r="${r#+}"
                    dst="$r"
                    [[ "$r" == *:* ]] && dst="${r#*:}"
                    [[ "$dst" == "HEAD" || -z "$dst" ]] && dst="$br"
                    dst="${dst#refs/heads/}"
                    if [[ -n "$dst" && " $prot " == *" $dst "* ]]; then
                        reasons+=("git push to the default branch '$dst'")
                    fi
                done
            fi ;;
        update-ref)
            for a in $rest; do
                a="${a#refs/heads/}"
                [[ " $prot " == *" $a "* ]] && reasons+=("git update-ref of the default branch '$a'")
            done ;;
    esac
    [[ -n "$first_branch" ]] || first_branch="$br"
done < <(guard_git_calls "$GUARD_CMD")

(( ${#reasons[@]} )) || exit 0

summary="$(printf '%s; ' "${reasons[@]}")"
summary="${summary%; }"
if $override; then
    guard_ask "block_main_commits: CLAUDE_ALLOW_MAIN=1 asks for an exception: ${summary}. Only Isaiah can approve this (emergency only)."
    exit 0
fi

printf 'BLOCKED by block_main_commits.sh:\n\n  %s.\n  All changes to the default branch go through a feature branch and a pull request.\n' "$summary" >&2
cat >&2 <<'MSG'

  Create a branch first, in its own command (this hook checks the branch
  before the command runs, so "git checkout -b x && git commit" is blocked):
    git checkout -b <type>/<short-slug>     e.g. fix/hook-message, feat/new-skill

  Then: PR -> merge commit -> delete the branch. Never park a branch.

  Emergency exception: put CLAUDE_ALLOW_MAIN=1 in front of the command. That
  does not allow it; it raises a permission prompt only Isaiah can approve.
MSG
exit 2
