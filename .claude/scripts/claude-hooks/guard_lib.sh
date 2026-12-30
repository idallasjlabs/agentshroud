#!/usr/bin/env bash
# guard_lib.sh — shared parsing for the llm-init guard hooks (LLMS-65, LLMS-80)
#
# Sourced by block_main_commits.sh, require_impact_analysis.sh, protect_guards.sh
# and git_guard.sh. Not a hook itself.
#
# Design rules (PM decision 58: "hooks can't be bypassed unless Isaiah authorizes"):
#   - The whole command is checked, segment by segment: && || ; | & newlines,
#     subshells, $( ), backticks, braces, and quoted strings handed to bash -c,
#     eval or xargs all become separate segments.
#   - A git call is found anywhere in a segment (env prefixes, env, command,
#     xargs, /usr/bin/git), and its global options (-C dir, -c k=v, --git-dir …)
#     are skipped to reach the subcommand.
#   - The branch judged is the one of the repository or worktree the git call
#     acts on (LLMS-80, decision 59): the folder Claude Code reports for the
#     command (hook input "cwd"), then a leading "cd <repo>", git -C, --git-dir,
#     and GIT_DIR (prefix, assignment or export). Never the hook process's own
#     folder alone, which is the session's project folder.
#   - Input that cannot be read or parsed blocks (exit 2); it never passes.
#   - The only way past a guard is an "ask": a permission prompt that only the
#     person at the keyboard can answer. No env var or file grants an "allow".

# llm-init-guard-version: 2026123001
GUARD_VERSION=2026123001
export GUARD_VERSION

# guard_fail <message> — print a block message and exit 2.
guard_fail() {
    printf 'BLOCKED by %s: %s\n' "$(basename "${0:-guard}")" "$1" >&2
    exit 2
}

# guard_read_cmd — set GUARD_CMD from the hook input (JSON on stdin), or from
# CLAUDE_TOOL_INPUT for manual runs, and GUARD_CWD from the input's "cwd" (the
# folder the command runs in; the hook's own $PWD when absent or not a folder).
# Unreadable or unparsable input blocks.
guard_read_cmd() {
    GUARD_CMD=""
    GUARD_CWD="$PWD"
    if [[ -n "${CLAUDE_TOOL_INPUT:-}" ]]; then
        GUARD_CMD="$CLAUDE_TOOL_INPUT"
        return 0
    fi
    [[ -t 0 ]] && return 0
    local raw c
    raw="$(cat)" || guard_fail "cannot read the hook input"
    [[ -n "$raw" ]] || return 0
    command -v jq >/dev/null 2>&1 || guard_fail "jq not found: the guard cannot read its input, so the command is blocked"
    GUARD_CMD="$(printf '%s' "$raw" | jq -r '.tool_input.command // empty' 2>/dev/null)" \
        || guard_fail "the hook input is not valid JSON, so the command is blocked"
    c="$(printf '%s' "$raw" | jq -r '.cwd // empty' 2>/dev/null)" || c=""
    if [[ -n "$c" && -d "$c" ]]; then GUARD_CWD="$c"; fi
    return 0
}

# guard_ask <reason> — hand the decision to the person at the keyboard.
guard_ask() {
    if command -v jq >/dev/null 2>&1; then
        jq -cn --arg r "$1" '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"ask",permissionDecisionReason:$r}}'
    else
        guard_fail "$1 (jq not found, so no approval prompt can be raised)"
    fi
}

# guard_segments <command> — one segment per line.
guard_segments() {
    local s="$1" sep
    s="${s//\\$'\n'/ }"
    for sep in '&&' '||' ';' '|' '&' '$(' '(' ')' '{' '}' '`'; do
        s="${s//"$sep"/$'\n'}"
    done
    s="${s//\"/ }"
    s="${s//\'/ }"
    printf '%s\n' "$s"
}

# guard_abspath <base> <path> — a path as the shell resolves it: ~ and ~/x from
# $HOME, relative paths from <base>.
guard_abspath() {
    local b="$1" p="$2"
    case "$p" in
        "~") p="$HOME" ;;
        "~/"*) p="$HOME/${p#\~/}" ;;
    esac
    [[ "$p" == /* ]] || p="$b/$p"
    printf '%s\n' "$p"
}

# guard_git <where> <git args…> — run git against a folder, or against a git
# directory written as "gitdir:<path>" (from --git-dir or GIT_DIR).
guard_git() {
    local w="$1"
    shift
    if [[ "$w" == gitdir:* ]]; then
        git --git-dir="${w#gitdir:}" "$@"
    else
        git -C "$w" "$@"
    fi
}

# guard_protected <where> — the default branch(es): origin/HEAD, else "main master".
guard_protected() {
    local p
    p="$(guard_git "$1" symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null || true)"
    p="${p#origin/}"
    printf '%s\n' "${p:-main master}"
}

# guard_branch <where> — current branch, empty when detached or not a repo.
guard_branch() {
    guard_git "$1" branch --show-current 2>/dev/null || true
}

# guard_git_calls <command> — one line per git call: <where>TAB<subcommand>TAB<args>
# <where> is a folder, or "gitdir:<path>" when --git-dir or GIT_DIR names the repo
# (the branch lives in the git directory, so a work tree alone does not change it).
guard_git_calls() {
    local cwd="${GUARD_CWD:-$PWD}" seg i j k n d target gd sgd cgd
    local -a t
    [[ -d "$cwd" ]] || cwd="$PWD"
    sgd=""   # GIT_DIR from an earlier assignment-only or export segment
    while IFS= read -r seg; do
        read -r -a t <<< "$seg" || true
        n=${#t[@]}
        (( n )) || continue
        i=0
        gd="$sgd"
        if [[ "${t[0]}" == "export" ]]; then
            for (( k = 1; k < n; k++ )); do
                [[ "${t[k]}" == GIT_DIR=* ]] && sgd="gitdir:$(guard_abspath "$cwd" "${t[k]#GIT_DIR=}")"
            done
            continue
        fi
        while (( i < n )) && [[ "${t[i]}" =~ ^[A-Za-z_][A-Za-z0-9_]*= ]]; do
            [[ "${t[i]}" == GIT_DIR=* ]] && gd="gitdir:$(guard_abspath "$cwd" "${t[i]#GIT_DIR=}")"
            i=$((i + 1))
        done
        if (( i >= n )); then
            sgd="$gd"   # assignment-only segment: stays set for the rest of the command
            continue
        fi
        if [[ "${t[i]}" == "cd" || "${t[i]}" == "pushd" ]]; then
            target="$(guard_abspath "$cwd" "${t[i+1]:-$HOME}")"
            if [[ -d "$target" ]] && git -C "$target" rev-parse --git-dir >/dev/null 2>&1; then
                cwd="$target"
            fi
            continue
        fi
        for (( k = 0; k < n; k++ )); do
            if [[ "${t[k]}" == GIT_DIR=* ]]; then
                gd="gitdir:$(guard_abspath "$cwd" "${t[k]#GIT_DIR=}")"
                continue
            fi
            [[ "${t[k]##*/}" == "git" ]] || continue
            d="$cwd"
            cgd="$gd"
            j=$((k + 1))
            while (( j < n )); do
                case "${t[j]}" in
                    -C)
                        d="$(guard_abspath "$d" "${t[j+1]:-}")"
                        j=$((j + 2)) ;;
                    --git-dir)
                        cgd="gitdir:$(guard_abspath "$d" "${t[j+1]:-}")"
                        j=$((j + 2)) ;;
                    --git-dir=*)
                        cgd="gitdir:$(guard_abspath "$d" "${t[j]#--git-dir=}")"
                        j=$((j + 1)) ;;
                    -c|--work-tree|--namespace|--super-prefix|--config-env)
                        j=$((j + 2)) ;;
                    -*) j=$((j + 1)) ;;
                    *) break ;;
                esac
            done
            (( j < n )) || continue
            [[ -n "$cgd" ]] && d="$cgd"
            printf '%s\t%s\t%s\n' "$d" "${t[j]}" "${t[*]:j+1}"
        done
    done < <(guard_segments "$1")
}

# guard_first_word <segment> — the command word after env assignments and
# transparent wrappers (env, command, builtin, exec, nohup, time, nice, sudo).
guard_first_word() {
    local -a t
    local i=0 n
    read -r -a t <<< "$1" || true
    n=${#t[@]}
    while (( i < n )); do
        case "${t[i]}" in
            env|command|builtin|exec|nohup|time|nice|sudo|doas) i=$((i + 1)) ;;
            -*) i=$((i + 1)) ;;
            *=*) [[ "${t[i]}" =~ ^[A-Za-z_][A-Za-z0-9_]*= ]] && i=$((i + 1)) || break ;;
            *) break ;;
        esac
    done
    printf '%s\n' "${t[i]:-}"
}
