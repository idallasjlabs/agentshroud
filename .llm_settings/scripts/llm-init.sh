#!/bin/bash
# llm-init.sh
#
# Deploy LLM AI tool configurations to a repository
# This sets up Claude Code (PRIMARY), Gemini CLI (SECONDARY),
# Codex CLI (TERTIARY), and GitHub Copilot CLI (QUATERNARY)
# Plus comprehensive security infrastructure
#
# Usage:
#   source llm-init.sh              # Load function into shell
#   llm-init                        # Deploy to current directory
#   llm-init /path/to/repo          # Deploy to specific directory
#   llm-init --dry-run              # Preview without making changes
#   llm-init -n /path/to/repo       # Dry run to specific directory
#   llm-init --mcp github --mcp atlassian-fluence . # Pin specific MCP servers
#   llm-init --mcp all .                            # Deploy all MCP servers
#   llm-init --mcp twg .                            # Check/report Atlassian Teamwork
#                                                    # Graph CLI status (opt-in, global,
#                                                    # not a per-repo MCP server — see
#                                                    # _llm_init_check_twg)

# zsh compatibility: avoid alias expansion conflict on function name
unalias llm-init 2>/dev/null || true

# Repos (matched by normalized git remote, not local path — the same repo
# is checked out at different paths on different hosts, e.g.
# ~/Development/services-data-lake on the dev machine vs.
# /home/dde/Production/services-data-lake on a production host) that require
# the impact-analysis push gate (see require_impact_analysis.sh). Add an
# entry here to turn the gate on for another repo; do not create or remove
# .impact-analysis-required by hand — _llm_init_ensure_production_gate_marker
# manages it.
PRODUCTION_GATE_REMOTES=(
    "FITDevOps/services-data-lake"
)

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_reconcile_settings_local <dry_run> <json_key>...
#
# After _llm_init_render_mcp has filtered .mcp.json, reconciles
# .claude/settings.local.json so selected servers are enabled:
#
#   1. Removes selected JSON keys from disabledMcpjsonServers (clears Claude Code
#      auto-deny entries that would silently block the selected servers).
#   2. Rebuilds enabledMcpjsonServers:
#        (existing entries ∩ live .mcp.json keys) ∪ selected
#      This prunes stale names (e.g. "github", "atlassian" → "github-fluence")
#      and ensures selected servers are present.
#   3. If settings.local.json does not exist, creates a minimal file with
#      enabledMcpjsonServers set to the selected keys only.
#
# Idempotent. No-op if jq is absent.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_reconcile_settings_local() {
    local _dry_run="$1"
    shift
    local -a _json_keys=("$@")
    local _settings=".claude/settings.local.json"

    if [ ${#_json_keys[@]} -eq 0 ]; then return 0; fi

    if ! command -v jq >/dev/null 2>&1; then
        echo "   ⚠️  [reconcile-settings] jq not found — $_settings not updated" >&2
        return 0
    fi

    # Build JSON array of selected keys
    local _sel_json
    _sel_json="$(printf '"%s",' "${_json_keys[@]}")"
    _sel_json="[${_sel_json%,}]"

    if [ ! -f "$_settings" ]; then
        if [ "$_dry_run" = "true" ]; then
            echo "   ℹ️  [dry-run] Would create $_settings with enabledMcpjsonServers: ${_json_keys[*]}"
        else
            printf '%s' "{\"enabledMcpjsonServers\": ${_sel_json}}" | jq . > "$_settings"
            echo "      ✅ $_settings (created with enabledMcpjsonServers)"
        fi
        return 0
    fi

    if [ "$_dry_run" = "true" ]; then
        echo "   ℹ️  [dry-run] Would reconcile $_settings: enable ${_json_keys[*]}"
        return 0
    fi

    # Get the live .mcp.json keys (canonical truth after filtering)
    local _live_keys="[]"
    if [ -f ".mcp.json" ]; then
        _live_keys="$(jq '[.mcpServers | keys[]]' .mcp.json 2>/dev/null || echo '[]')"
    fi

    local _tmp="${_settings}.rnd.$$"
    local _err="${_settings}.err.$$"

    if jq --argjson sel "$_sel_json" \
          --argjson live "$_live_keys" '
        # 1. Remove selected from disabledMcpjsonServers; drop the key if it becomes empty
        if .disabledMcpjsonServers then
            .disabledMcpjsonServers = (.disabledMcpjsonServers - $sel)
            | if (.disabledMcpjsonServers | length) == 0
              then del(.disabledMcpjsonServers) else . end
        else . end |
        # 2. Rebuild enabledMcpjsonServers:
        #    keep existing entries only if they still exist in live .mcp.json,
        #    then union with selected (deduplicated, sorted for stability)
        if .enabledMcpjsonServers then
            .enabledMcpjsonServers = (
                [ (.enabledMcpjsonServers // [])[]
                  | select(. as $e | $live | any(. == $e)) ]
                + $sel
                | unique
            )
        else
            .enabledMcpjsonServers = ($sel | unique)
        end
    ' "$_settings" > "$_tmp" 2>"$_err"; then
        if jq empty "$_tmp" 2>/dev/null; then
            # Use \mv to bypass 'mv -i' aliases that would prompt for confirmation
            \mv -f "$_tmp" "$_settings"
            rm -f "$_err"
            echo "      ✅ $_settings (MCP reconcile: enabled ${_json_keys[*]})"
        else
            rm -f "$_tmp"
            echo "   ❌ [reconcile-settings] jq produced invalid JSON — $_settings unchanged" >&2
            [ -s "$_err" ] && cat "$_err" >&2
            rm -f "$_err"
        fi
    else
        rm -f "$_tmp"
        echo "   ❌ [reconcile-settings] jq failed — $_settings unchanged" >&2
        [ -s "$_err" ] && cat "$_err" >&2
        rm -f "$_err"
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# Additional CLIs: OpenCode, Crush, Google Antigravity (agy), Grok Build, Pi, Oh My Pi
#
# Per-repo deployment next to the Claude/Gemini/Codex/Copilot output. Claude's
# `.mcp.json` (already filtered by _llm_init_render_mcp, gmail-<alias> included)
# is the single source of truth: each tool's MCP file is DERIVED from it with jq,
# so --mcp fluence|personal|all|gmail applies to every tool with no extra wiring.
#
#   tool      skills                 agents                 MCP file (schema)
#   opencode  .agents/skills¹        .opencode/agents/      opencode.json  mcp{type:local,command[],environment}
#   crush     .agents/skills         — (none documented)    .crush.json    mcp{type:stdio,command,args,env}
#   agy       .agents/skills         .agents/agents/        .agents/plugins/llm-settings/mcp_config.json  mcpServers{command,args,env}
#   grok      .claude/skills (native) .claude/agents (native) .grok/config.toml  [mcp_servers.<n>] (marked block)
#   pi        .agents/skills         — (no sub-agents)      .pi/mcp.json   mcpServers{command,args,env}
#   omp       .agents/skills         .omp/agents/           .omp/mcp.json  mcpServers{command,args,env}
#   ¹ OpenCode also reads .claude/skills; AGENTS.md (already synced) is the context file for all.
#
# --tools a,b,c|all selects the set (Claude is always deployed — it feeds the rest).
# ─────────────────────────────────────────────────────────────────────────────
_LLM_INIT_ALL_TOOLS="claude codex gemini copilot opencode crush agy grok pi omp cursor"
_LLM_INIT_TOOLS=" $_LLM_INIT_ALL_TOOLS "
_LLM_INIT_CORE_TOOLS="claude codex gemini copilot"

# _llm_init_tool_installed <tool> — rc 0 if the tool's CLI is on PATH.
# Cursor's CLI is `cursor-agent` (older installs: `cursor`).
_llm_init_tool_installed() {
    local _b
    case "$1" in
        cursor) for _b in cursor-agent cursor; do command -v "$_b" >/dev/null 2>&1 && return 0; done; return 1 ;;
        *)      command -v "$1" >/dev/null 2>&1 ;;
    esac
}

# _llm_init_installed_tools — the default selection: the core tools plus each
# extra CLI found on PATH. LLM_INIT_DETECT_TOOLS=0 turns detection off (= all).
_llm_init_installed_tools() {
    if [ "${LLM_INIT_DETECT_TOOLS:-1}" = "0" ]; then echo "$_LLM_INIT_ALL_TOOLS"; return 0; fi
    local _t _out="$_LLM_INIT_CORE_TOOLS"
    for _t in $_LLM_INIT_ALL_TOOLS; do
        case " $_LLM_INIT_CORE_TOOLS " in *" $_t "*) continue ;; esac
        _llm_init_tool_installed "$_t" && _out="$_out $_t"
    done
    echo "$_out"
}

# _llm_init_parse_tools <csv> — validates and sets _LLM_INIT_TOOLS. rc 2 on bad input.
_llm_init_parse_tools() {
    local _csv="${1:-}" _item _t _sel=" "
    local -a _items=()
    if [ -z "${_csv//[[:space:]]/}" ]; then
        echo "llm-init: --tools requires a value" >&2
        echo "          valid: ${_LLM_INIT_ALL_TOOLS// / | } | all | installed" >&2
        return 2
    fi
    IFS=',' read -r -a _items <<< "$_csv"
    for _item in ${_items[@]+"${_items[@]}"}; do
        _t="$(printf '%s' "$_item" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')"
        [ -z "$_t" ] && continue
        if [ "$_t" = "all" ]; then
            _sel=" $_LLM_INIT_ALL_TOOLS "
            continue
        fi
        if [ "$_t" = "installed" ]; then
            local _i
            for _i in $(_llm_init_installed_tools); do
                case "$_sel" in *" $_i "*) ;; *) _sel="${_sel}${_i} " ;; esac
            done
            continue
        fi
        case " $_LLM_INIT_ALL_TOOLS " in
            *" $_t "*) ;;
            *)
                echo "llm-init: unknown --tools value: '${_t}'" >&2
                echo "          valid: ${_LLM_INIT_ALL_TOOLS// / | } | all | installed" >&2
                return 2 ;;
        esac
        case "$_sel" in *" $_t "*) ;; *) _sel="${_sel}${_t} " ;; esac
    done
    if [ "${_LLM_INIT_NO_CLAUDE:-false}" = "true" ]; then
        _sel="${_sel/ claude / }"   # work persona: Claude is never deployed
    else
        case "$_sel" in *" claude "*) ;; *) _sel=" claude${_sel}" ;; esac   # Claude is always deployed
    fi
    _LLM_INIT_TOOLS="$_sel"
}

# _llm_init_tool_enabled <tool> — rc 0 if the tool is in the current selection.
_llm_init_tool_enabled() {
    case " ${_LLM_INIT_TOOLS} " in *" ${1:-} "*) return 0 ;; esac
    return 1
}

# _llm_init_any_tool_enabled <tool>... — rc 0 if at least one is selected.
_llm_init_any_tool_enabled() {
    local _t
    for _t in "$@"; do
        _llm_init_tool_enabled "$_t" && return 0
    done
    return 1
}

# _llm_init_normalize_skill_name <SKILL.md> <dirname>
# Agent-skill loaders (OpenCode, Pi, agy, ...) require frontmatter `name` == the
# directory name. Rewrites (or adds) it in the DEPLOYED copy only; a file with no
# frontmatter gets a minimal one (name + first-heading description). Idempotent.
_llm_init_normalize_skill_name() {
    local _f="$1" _name="$2" _tmp _has_name _d
    [ -f "$_f" ] || return 0
    _tmp="$(mktemp "${TMPDIR:-/tmp}/llm-init-skillname.XXXXXX")" || return 0
    if [ "$(head -1 "$_f")" = "---" ]; then
        _has_name="$(awk 'NR==1{next} /^---[[:space:]]*$/{exit} /^name:/{print 1; exit}' "$_f")"
        if [ -n "$_has_name" ]; then
            awk -v n="$_name" '
                NR==1 { print; fm=1; next }
                fm==1 && /^---[[:space:]]*$/ { fm=2 }
                fm==1 && /^name:/ { print "name: " n; next }
                { print }
            ' "$_f" > "$_tmp"
        else
            awk -v n="$_name" 'NR==1 { print; print "name: " n; next } { print }' "$_f" > "$_tmp"
        fi
    else
        _d="$(grep -m1 '^# ' "$_f" | sed 's/^# //; s/\\/\\\\/g; s/"/\\"/g')"
        [ -n "$_d" ] || _d="${_name} skill"
        { printf -- '---\nname: %s\ndescription: "%s"\n---\n\n' "$_name" "$_d"; cat "$_f"; } > "$_tmp"
    fi
    cmp -s "$_tmp" "$_f" || cat "$_tmp" > "$_f"   # write in place: keeps mode/inode
    rm -f "$_tmp"
}

# Skill folder names. Agent-skill loaders (OpenCode, Crush, Grok, omp, Copilot, Pi, agy…) want the
# folder named after the skill (frontmatter name == folder, lowercase-hyphen, <=64 chars) and several
# of them also scan .claude/skills. Source folders are i-* but 22 skills declare a different name
# (i-aws → "aws"). So every managed skill is deployed under its effective NAME in both
# .claude/skills and .agents/skills: Claude Code's command is unchanged (it already uses the
# frontmatter name, else the folder) and every tool sees the same valid, duplicate-free set.
_LLM_INIT_SKILL_MAP=""

# _llm_init_skill_dest_name <SKILL.md> <source-dir-name> — effective name (folder name if the
# frontmatter name is missing or not a valid skill name).
_llm_init_skill_dest_name() {
    local _f="$1" _d="$2" _n=""
    if [ -f "$_f" ]; then
        _n="$(awk 'NR == 1 && $0 != "---" { exit } NR > 1 && $0 == "---" { exit }
            /^name:/ { sub(/^name:[ \t]*/, ""); gsub(/["\r]/, ""); sub(/[ \t]+$/, ""); print; exit }' "$_f")"
    fi
    if [ -n "$_n" ] && [ "${#_n}" -le 64 ] && [[ "$_n" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
        printf '%s' "$_n"
    else
        [ -n "$_n" ] && echo "   ⚠️  [skills] ${_d}: name '${_n}' is not a valid skill name — using the folder name" >&2
        printf '%s' "$_d"
    fi
}

# _llm_init_skill_map_load <llm_settings_src> — sets _LLM_INIT_SKILL_MAP ("<folder> <name>" lines)
# over ALL source skills (not just the profile) so names stay stable across profiles. The first
# skill (alphabetical) keeps a shared name; later claimants fall back to their folder, with a warning.
_llm_init_skill_map_load() {
    local _src="$1" _sd _d _n _seen=" "
    _LLM_INIT_SKILL_MAP=""
    for _sd in "$_src/skills"/*/; do
        [ -f "${_sd}SKILL.md" ] || continue
        _d="$(basename "$_sd")"
        _n="$(_llm_init_skill_dest_name "${_sd}SKILL.md" "$_d")"
        case "$_seen" in
            *" $_n "*)
                echo "   ⚠️  [skills] ${_d}: name '${_n}' is already used by another skill — using the folder name" >&2
                _n="$_d" ;;
        esac
        _seen="${_seen}${_n} "
        _LLM_INIT_SKILL_MAP="${_LLM_INIT_SKILL_MAP}${_d} ${_n}"$'\n'
    done
    return 0
}

# _llm_init_skill_name_for <source-dir-name> — deployed name (the folder itself if unmapped).
_llm_init_skill_name_for() {
    local _want="$1" _k _v
    while IFS=' ' read -r _k _v; do
        if [ "$_k" = "$_want" ]; then printf '%s' "$_v"; return 0; fi
    done <<< "$_LLM_INIT_SKILL_MAP"
    printf '%s' "$_want"
}

# _llm_init_deploy_shared_skills <dry_run> <llm_settings_src> <profile>
# Copies the profile-allowed skills into .agents/skills/<name>/ (the cross-tool
# directory read by Gemini CLI, OpenCode, Crush, agy, Pi, Oh My Pi and Cursor) with names normalized.
# Never wipes the directory (other tools install their own skills there); it only
# removes skills this repo manages but the profile excludes.
_llm_init_deploy_shared_skills() {
    local _dry="${1:-false}" _src="${2:-}" _profile="${3:-all}" _sd _n _count=0
    if ! _llm_init_any_tool_enabled gemini opencode crush agy pi omp cursor; then
        echo "   ⏭️  .agents/skills skipped (no selected tool reads it)"
        return 0
    fi
    if [ -z "$_src" ] || [ ! -d "$_src/skills" ]; then
        echo "   ⚠️  skills source not found — .agents/skills not deployed" >&2
        return 0
    fi
    [ "$_dry" = "true" ] || mkdir -p .agents/skills
    _llm_init_skill_map_load "$_src" 2>/dev/null
    local _dn
    for _sd in "$_src/skills"/*/; do
        _n="$(basename "$_sd")"
        [ -f "${_sd}SKILL.md" ] || continue
        _dn="$(_llm_init_skill_name_for "$_n")"
        # legacy folder from before skills were deployed under their name (managed folders only)
        if [ "$_dn" != "$_n" ] && [ "$_dry" != "true" ] && [ -d ".agents/skills/$_n" ]; then
            rm -rf ".agents/skills/$_n"
        fi
        if _llm_init_skill_allowed "$_n" "$_profile" "$_src"; then
            if [ "$_dry" != "true" ]; then
                mkdir -p ".agents/skills/$_dn"
                rsync -a "$_sd" ".agents/skills/$_dn/"
                _llm_init_normalize_skill_name ".agents/skills/$_dn/SKILL.md" "$_dn"
            fi
            _count=$((_count + 1))
        elif [ "$_dry" != "true" ] && [ -d ".agents/skills/$_dn" ]; then
            rm -rf ".agents/skills/$_dn"
        fi
    done
    echo "   ✅ .agents/skills/ synchronized ($_count skills [$_profile profile], names normalized)"
}

# _llm_init_gemini_dedupe_commands <dry_run>
# Gemini CLI turns every .agents/skills/<name> into the slash command /<name>. A generated
# .gemini/commands/<name>.toml with the same name makes Gemini rename both (/workspace.<name>
# and /<name>1), so the command is removed wherever a shared skill provides it. Commands for
# agents without a same-named skill stay.
_llm_init_gemini_dedupe_commands() {
    local _dry="${1:-false}" _c _n _k=0
    _llm_init_tool_enabled gemini || return 0
    [ -d .gemini/commands ] || return 0
    for _c in .gemini/commands/*.toml; do
        [ -f "$_c" ] || continue
        _n="$(basename "$_c" .toml)"
        [ -f ".agents/skills/$_n/SKILL.md" ] || continue
        [ "$_dry" = "true" ] || rm -f "$_c"
        _k=$((_k + 1))
    done
    [ "$_k" -gt 0 ] && echo "   ✅ .gemini/commands: $_k commands left to their .agents/skills skill (no name clashes)"
    return 0
}

# _llm_init_convert_agent <opencode|agy|omp|cursor> <src.md> <dest_dir> [name]
# Writes <dest_dir>/<name>.md with the minimal documented frontmatter for the tool:
#   opencode: description + mode: subagent        (name = filename)
#   agy:      name + description + model: inherit
#   cursor:   name + description + model: inherit   (same shape as agy; .cursor/agents)
#   omp:      name + description                 (reserved names main/sub renamed)
# Input is normalized (BOM/CRLF) and a missing description falls back to the first H1.
_llm_init_convert_agent() {
    local _tool="$1" _src="$2" _dest="$3" _override="${4:-}"
    local _fn _name _norm _desc _body
    _fn="$(basename "$_src")"
    [ "$_fn" = "README.md" ] && return 0
    _name="${_override:-${_fn%.md}}"
    _name="$(printf '%s' "$_name" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9_-]/-/g')"
    if [ "$_tool" = "omp" ]; then
        case "$_name" in main|sub) _name="${_name}-agent" ;; esac
    fi
    _norm="$(mktemp "${TMPDIR:-/tmp}/llm-init-agent.XXXXXX")" || return 0
    _llm_init_normalize_md "$_src" "$_norm"
    if [ "$(head -1 "$_norm")" = "---" ]; then
        _desc="$(awk '
            BEGIN{f=0; in_desc=0; line=""; done=0}
            /^---$/{f++; next}
            f==1 && /^description:/{
                in_desc=1
                sub(/^description:[[:space:]]*/,"")
                sub(/^[>|][[:space:]]*/,"")
                line=$0
                next
            }
            f==1 && in_desc && /^[[:space:]]/{
                sub(/^[[:space:]]*/,"")
                line=line " " $0
                next
            }
            f==1 && in_desc && !done{ done=1; print line; exit }
            f==2 && in_desc && !done{ done=1; print line; exit }
            END{ if(in_desc && !done && line!="") print line }
        ' "$_norm")"
        _body="$(awk 'BEGIN{count=0} /^---$/{count++; if(count==2){found=1; next}} found{print}' "$_norm")"
    else
        _desc=""
        _body="$(cat "$_norm")"
    fi
    [ -n "$_desc" ] || _desc="$(grep -m1 '^# ' "$_norm" | sed 's/^# //')"
    [ -n "$_desc" ] || _desc="${_name} agent"
    _desc="$(printf '%s' "$_desc" | sed "s/^[>|\"'[:space:]]*//" | sed "s/[[:space:]\"']*\$//" | tr '\n' ' ' | sed 's/  */ /g')"
    _desc="${_desc//\\/\\\\}"
    _desc="${_desc//\"/\\\"}"
    mkdir -p "$_dest"
    {
        printf -- '---\n'
        case "$_tool" in
            opencode) printf 'description: "%s"\nmode: subagent\n' "$_desc" ;;
            agy|cursor) printf 'name: %s\ndescription: "%s"\nmodel: inherit\n' "$_name" "$_desc" ;;
            omp)      printf 'name: %s\ndescription: "%s"\n' "$_name" "$_desc" ;;
        esac
        printf -- '---\n\n'
        printf '%s\n' "$_body"
    } > "${_dest}/${_name}.md"
    rm -f "$_norm"
}

# _llm_init_deploy_tool_agents <dry_run> <llm_settings_src> <profile>
# Agents for OpenCode (.opencode/agents), agy (.agents/agents), Oh My Pi (.omp/agents),
# from the same inputs the Gemini/Copilot converters use: allowed skills + agents/*.md.
_llm_init_deploy_tool_agents() {
    local _dry="${1:-false}" _src="${2:-}" _profile="${3:-all}"
    local _tool _dest _sd _n _af _count
    [ -n "$_src" ] || return 0
    for _tool in opencode agy omp cursor; do
        _llm_init_tool_enabled "$_tool" || continue
        case "$_tool" in
            opencode) _dest=".opencode/agents" ;;
            agy)      _dest=".agents/agents" ;;
            cursor)   _dest=".cursor/agents" ;;
            omp)      _dest=".omp/agents" ;;
        esac
        _count=0
        if [ "$_dry" = "true" ]; then
            echo "   ℹ️  [dry-run] Would deploy $_tool agents → $_dest/"
            continue
        fi
        mkdir -p "$_dest"
        _llm_init_skill_map_load "$_src" 2>/dev/null
        local _dn
        for _sd in "$_src/skills"/*/; do
            _n="$(basename "$_sd")"
            [ -f "${_sd}SKILL.md" ] || continue
            _dn="$(_llm_init_skill_name_for "$_n")"
            if [ "$_dn" != "$_n" ]; then rm -f "${_dest}/${_n}.md"; fi
            if _llm_init_skill_allowed "$_n" "$_profile" "$_src"; then
                _llm_init_convert_agent "$_tool" "${_sd}SKILL.md" "$_dest" "$_dn"
                _count=$((_count + 1))
            else
                rm -f "${_dest}/${_dn}.md"
            fi
        done
        if [ -d "$_src/agents" ]; then
            for _af in "$_src/agents"/*.md; do
                [ -f "$_af" ] || continue
                case "$(basename "$_af")" in _*|README.md) continue ;; esac
                _llm_init_convert_agent "$_tool" "$_af" "$_dest"
                _count=$((_count + 1))
            done
        fi
        echo "   ✅ $_dest/ synchronized ($_count agents)"
    done
}

# _llm_init_agent_reference_paths <dry_run> <llm_settings_src>
# An agent is one file, so a skill's `references/…` (shipped next to its SKILL.md) is not
# beside it: point every agent built from such a skill at .llm_settings/skills/<n>/references/.
_llm_init_agent_reference_paths() {
    local _dry="${1:-false}" _src="${2:-}" _sd _n _dn _d _f _k=0
    [ "$_dry" = "true" ] && return 0
    [ -n "$_src" ] && [ -d "$_src/skills" ] || return 0
    _llm_init_skill_map_load "$_src" 2>/dev/null
    for _sd in "$_src/skills"/*/; do
        [ -d "${_sd}references" ] || continue
        _n="$(basename "$_sd")"
        _dn="$(_llm_init_skill_name_for "$_n")"
        for _d in .claude/agents .codex/agents .gemini/agents .gemini/agent-prompts .github/agents \
                  .github/agent-prompts .opencode/agents .agents/agents .omp/agents .cursor/agents; do
            for _f in "$_d/$_n.md" "$_d/$_dn.md" "$_d/$_n.agent.md"; do
                [ -f "$_f" ] && grep -q -e '`references/' -e '(next to this file)' "$_f" || continue
                sed -e "s#\`references/#\`.llm_settings/skills/$_n/references/#g" \
                    -e 's# (next to this file)##g' "$_f" > "$_f.ref.$$" && \mv -f "$_f.ref.$$" "$_f"
                _k=$((_k + 1))
            done
        done
    done
    [ "$_k" -gt 0 ] && echo "   ✅ agents: $_k reference pointers set to .llm_settings/skills/<skill>/references/"
    return 0
}

# ── MCP emitters: derive each tool's MCP file from the canonical .mcp.json ──
# Claude-only keys (timeout, trust) are dropped. Every emitter warns and returns 0
# on problems (never fails llm-init) and never clobbers an unreadable user file.
_LLM_INIT_JQ_STD='def std: with_entries(.value |= ({command: .command, args: (.args // [])} + (if ((.env // {}) | length) > 0 then {env: .env} else {} end)));'

# _llm_init_mcp_src_ok <tool> — rc 0 if .mcp.json is usable; warns otherwise.
_llm_init_mcp_src_ok() {
    if [ -f .mcp.json ] && command -v jq >/dev/null 2>&1 \
        && jq -e '.mcpServers | type == "object"' .mcp.json >/dev/null 2>&1; then
        return 0
    fi
    echo "   ⚠️  [mcp-emit] .mcp.json missing/invalid (or jq not found) — $1 MCP config not written" >&2
    return 1
}

# _llm_init_emit_std_json <tool> <dest> — fully-owned {mcpServers:{n:{command,args,env}}} file.
_llm_init_emit_std_json() {
    local _tool="$1" _dest="$2" _tmp
    _llm_init_mcp_src_ok "$_tool" || return 0
    mkdir -p "$(dirname "$_dest")"
    _tmp="${_dest}.$$.tmp"
    if jq "${_LLM_INIT_JQ_STD}"' {mcpServers: (.mcpServers | std)}' .mcp.json > "$_tmp" 2>/dev/null \
        && jq empty "$_tmp" 2>/dev/null; then
        \mv -f "$_tmp" "$_dest"
        echo "      ✅ $_dest"
    else
        rm -f "$_tmp"
        echo "   ⚠️  [mcp-emit] could not write $_dest" >&2
    fi
    return 0
}

# Antigravity (agy) reads MCP only from ~/.gemini/config/mcp_config.json (user scope) or from a
# plugin's mcp_config.json — a workspace .agents/mcp_config.json is never loaded. So the repo's
# servers ship as the workspace plugin .agents/plugins/llm-settings (tools appear as
# llm-settings_<server>). The plugin's MCP working directory is undocumented, so repo-relative
# commands (./x, .llm_settings/…) are made absolute; bare PATH names (uvx, npx) stay as-is.
_llm_init_mcp_emit_agy() {
    local _dir=".agents/plugins/llm-settings" _dest _tmp
    _dest="${_dir}/mcp_config.json"
    rm -f .agents/mcp_config.json            # legacy llm-init output; agy never read it
    _llm_init_mcp_src_ok agy || return 0
    mkdir -p "$_dir"
    _tmp="${_dest}.$$.tmp"
    # agy starts plugin servers with the plugin folder as cwd: make repo-relative commands
    # relative to it (three levels up is the repo root), never host-specific absolute paths.
    if jq "${_LLM_INIT_JQ_STD}"' {mcpServers: (.mcpServers | std
            | with_entries(.value.command |= (if (startswith("/") | not) and test("/") then "../../../" + ltrimstr("./") else . end)))}' \
            .mcp.json > "$_tmp" 2>/dev/null && jq empty "$_tmp" 2>/dev/null; then
        \mv -f "$_tmp" "$_dest"
        printf '{\n  "name": "llm-settings"\n}\n' > "${_dir}/plugin.json"
        echo "      ✅ $_dest"
    else
        rm -f "$_tmp"
        echo "   ⚠️  [mcp-emit] could not write $_dest" >&2
    fi
    return 0
}

# Cursor CLI: .cursor/mcp.json (fully owned); its interpolation syntax is ${env:VAR}.
_llm_init_mcp_emit_cursor() {
    local _dest=".cursor/mcp.json" _tmp
    _llm_init_mcp_src_ok cursor || return 0
    mkdir -p .cursor
    _tmp="${_dest}.$$.tmp"
    if jq "${_LLM_INIT_JQ_STD}"' def envconv: gsub("\\$\\{(?<v>[A-Za-z_][A-Za-z0-9_]*)\\}"; "${env:\(.v)}");
            def conv: if type == "string" then envconv else . end;
            {mcpServers: (.mcpServers | std | with_entries(.value |= (
                .command |= conv | .args |= map(conv)
                | if has("env") then .env |= map_values(conv) else . end)))}' .mcp.json > "$_tmp" 2>/dev/null \
        && jq empty "$_tmp" 2>/dev/null; then
        \mv -f "$_tmp" "$_dest"
        echo "      ✅ $_dest"
    else
        rm -f "$_tmp"
        echo "   ⚠️  [mcp-emit] could not write $_dest" >&2
    fi
    return 0
}
_llm_init_mcp_emit_pi()  { _llm_init_emit_std_json pi .pi/mcp.json; }
_llm_init_mcp_emit_omp() { _llm_init_emit_std_json omp .omp/mcp.json; }

# _llm_init_emit_merge_json <tool> <dest> <jq-body>
# Keeps every key of <dest> except those <jq-body> sets (it receives the user's file as
# $base and `.mcpServers` as input). Invalid existing file → warn, leave untouched.
_llm_init_emit_merge_json() {
    local _tool="$1" _dest="$2" _body="$3" _base="{}" _tmp
    _llm_init_mcp_src_ok "$_tool" || return 0
    if [ -f "$_dest" ]; then
        if jq -e 'type == "object"' "$_dest" >/dev/null 2>&1; then
            _base="$(cat "$_dest")"
        else
            echo "   ⚠️  [mcp-emit] $_dest is not a valid JSON object — left unchanged" >&2
            return 0
        fi
    fi
    mkdir -p "$(dirname "$_dest")"
    _tmp="${_dest}.$$.tmp"
    if jq --argjson base "$_base" "$_body" .mcp.json > "$_tmp" 2>/dev/null && jq empty "$_tmp" 2>/dev/null; then
        \mv -f "$_tmp" "$_dest"
        echo "      ✅ $_dest"
    else
        rm -f "$_tmp"
        echo "   ⚠️  [mcp-emit] could not write $_dest" >&2
    fi
    return 0
}

_llm_init_mcp_emit_opencode() {
    _llm_init_emit_merge_json opencode opencode.json '
        def envconv: gsub("\\$\\{(?<v>[A-Za-z_][A-Za-z0-9_]*)\\}"; "{env:\(.v)}");
        (.mcpServers | with_entries(.value |= (
            {type: "local", command: ([.command] + (.args // [])), enabled: true}
            + (if ((.env // {}) | length) > 0
               then {environment: (.env | map_values(if type == "string" then envconv else . end))}
               else {} end)))) as $m
        | ({"$schema": "https://opencode.ai/config.json"} + $base)
        | .mcp = $m'
}

_llm_init_mcp_emit_crush() {
    _llm_init_emit_merge_json crush .crush.json '
        def envconv: gsub("\\$\\{(?<v>[A-Za-z_][A-Za-z0-9_]*)\\}"; "$\(.v)");
        (.mcpServers | with_entries(.value |= (
            {type: "stdio", command: .command, args: (.args // [])}
            + (if ((.env // {}) | length) > 0
               then {env: (.env | map_values(if type == "string" then envconv else . end))}
               else {} end)))) as $m
        | $base
        | .mcp = $m
        | .options.context_paths //= ["AGENTS.md", "CLAUDE.md"]'
}

# Grok Build: TOML, edited only between the llm-init markers; the rest of the file is the user's.
_llm_init_mcp_emit_grok() {
    local _dest=".grok/config.toml" _block _tmp _begin="# >>> llm-init mcp >>>" _end="# <<< llm-init mcp <<<"
    _llm_init_mcp_src_ok grok || return 0
    _block="$(jq -r '
        def k: if test("^[A-Za-z0-9_-]+$") then . else @json end;
        .mcpServers | to_entries[] |
            "[mcp_servers.\(.key | k)]",
            "command = \(.value.command | @json)",
            "args = \(.value.args // [] | @json)",
            (if ((.value.env // {}) | length) > 0
             then "", "[mcp_servers.\(.key | k).env]",
                  (.value.env | to_entries[] | "\(.key | k) = \(.value | tostring | @json)")
             else empty end),
            ""' .mcp.json 2>/dev/null)" || { echo "   ⚠️  [mcp-emit] could not render grok MCP block" >&2; return 0; }
    mkdir -p .grok
    _tmp="${_dest}.$$.tmp"
    if [ -f "$_dest" ]; then
        awk -v b="$_begin" -v e="$_end" '
            $0 == b { skip = 1; next }
            $0 == e { skip = 0; next }
            skip    { next }
            /^[[:space:]]*$/ { blank++; next }
                    { while (blank > 0) { print ""; blank-- } print }
        ' "$_dest" > "$_tmp"
    else
        : > "$_tmp"
    fi
    [ -s "$_tmp" ] && printf '\n' >> "$_tmp"
    {
        printf '%s\n' "$_begin"
        printf '# Generated from .mcp.json by llm-init (change with: llm-init --mcp ...). Do not edit inside this block.\n'
        [ -n "$_block" ] && printf '%s\n' "$_block"
        printf '%s\n' "$_end"
    } >> "$_tmp"
    \mv -f "$_tmp" "$_dest"
    echo "      ✅ $_dest"
    return 0
}

# _llm_init_mcp_emit_tools <dry_run> — emits for every selected new tool.
_llm_init_mcp_emit_tools() {
    local _dry="${1:-false}" _t
    for _t in opencode crush agy grok pi omp cursor; do
        _llm_init_tool_enabled "$_t" || continue
        if [ "$_dry" = "true" ]; then
            echo "   ℹ️  [dry-run] Would emit $_t MCP config from .mcp.json"
            continue
        fi
        "_llm_init_mcp_emit_$_t"
    done
    return 0
}

# _llm_init_mcp_prune_unselected <dry_run> — a deselected tool keeps its MCP file, but not
# account servers that are no longer in .mcp.json. Removes nothing else, never adds a server,
# never creates or deletes a file. (_llm_init_render_mcp already filters the Claude, Gemini,
# Copilot and Codex files whether or not those tools are selected.)
_llm_init_mcp_prune_unselected() {
    local _dry="${1:-false}" _t _f _drop="" _s _tmp _hit
    local _begin="# >>> llm-init mcp >>>" _end="# <<< llm-init mcp <<<"
    # Servers that carry an account: current and deprecated names (see _llm_init_mcp_canon).
    local _accounts="github github-idallasj github-labs github-agentshroud github-fluence atlassian-idallasj atlassian-labs atlassian-agentshroud atlassian-fluence awslabs.aws-api-mcp-server"
    # Without a readable .mcp.json the current selection is unknown: prune nothing.
    command -v jq >/dev/null 2>&1 && jq -e '.mcpServers | type == "object"' .mcp.json >/dev/null 2>&1 || return 0
    for _s in $(printf '%s' "$_accounts"); do
        jq -e --arg s "$_s" '.mcpServers | has($s)' .mcp.json >/dev/null 2>&1 || _drop="${_drop:+$_drop }$_s"
    done
    for _t in opencode crush agy grok pi omp cursor; do
        _llm_init_tool_enabled "$_t" && continue
        case "$_t" in
            opencode) _f="opencode.json" ;;
            crush)    _f=".crush.json" ;;
            agy)      _f=".agents/plugins/llm-settings/mcp_config.json" ;;
            grok)     _f=".grok/config.toml" ;;
            *)        _f=".$_t/mcp.json" ;;
        esac
        [ -f "$_f" ] || continue
        _tmp="${_f}.$$.tmp"
        if [ "$_t" = grok ]; then
            # Only between the llm-init markers; a server's sub-tables (.env) go with it.
            awk -v b="$_begin" -v e="$_end" -v drop="$_drop" '
                BEGIN { n = split(drop, a, " "); for (i = 1; i <= n; i++) d[a[i]] = 1 }
                $0 == b { inb = 1 }
                $0 == e { inb = 0; skip = 0 }
                inb && /^\[/ {
                    k = $0; skip = 0
                    if (sub(/^\[mcp_servers\./, "", k)) {
                        if (k ~ /^"/) { sub(/^"/, "", k); sub(/".*$/, "", k) } else sub(/[].].*$/, "", k)
                        skip = (k in d)
                    }
                }
                !skip
            ' "$_f" > "$_tmp" 2>/dev/null || { rm -f "$_tmp"; echo "   ⚠️  [mcp-prune] could not read $_f — left unchanged" >&2; continue; }
            _hit=true; cmp -s "$_f" "$_tmp" && _hit=false
        else
            if ! jq -e 'type == "object"' "$_f" >/dev/null 2>&1; then
                echo "   ⚠️  [mcp-prune] $_f is not a valid JSON object — left unchanged" >&2
                continue
            fi
            _hit="$(jq --arg drop "$_drop" '($drop | split(" ")) as $d
                | [(.mcpServers, .mcp) | objects | keys[] | select(. as $k | $d | index([$k]))] | length > 0' "$_f" 2>/dev/null)" || _hit=false
            if [ "$_hit" = true ] && ! jq --arg drop "$_drop" '($drop | split(" ")) as $d
                | def prune: if type == "object" then with_entries(select(.key as $k | $d | index([$k]) | not)) else . end;
                  (if has("mcpServers") then .mcpServers |= prune else . end)
                | (if has("mcp") then .mcp |= prune else . end)' "$_f" > "$_tmp" 2>/dev/null; then
                rm -f "$_tmp"
                echo "   ⚠️  [mcp-prune] could not rewrite $_f — left unchanged" >&2
                continue
            fi
        fi
        if [ "$_hit" != true ]; then
            rm -f "$_tmp"
        elif [ "$_dry" = "true" ]; then
            rm -f "$_tmp"
            echo "   ℹ️  [dry-run] Would remove old account servers from $_f ($_t is not selected)"
        else
            \mv -f "$_tmp" "$_f"
            echo "   🧹 $_f: removed old account servers ($_t is not selected)"
        fi
    done
    return 0
}

# ─────────────────────────────────────────────────────────────────────────────
# Testing agents (i- suite): agents-src/ is the single source; scripts/render-agents.sh
# renders it into .llm_settings/{agents,skills}, which the per-tool sync below converts for
# Claude, Codex, Gemini, Copilot and the additional CLIs. scripts/testing/ (the gate scripts
# the skills call) is copied into the target repo.
# ─────────────────────────────────────────────────────────────────────────────
_LLM_INIT_TESTING_AGENTS="i-test-architect i-unit-tdd i-code-reviewer i-security-scanner i-integration-qa i-system-nfr i-release-gate i-data-ai-ot"

# _llm_init_render_testing_agents <dry_run> <source_dir> — never fails llm-init.
_llm_init_render_testing_agents() {
    local _dry="${1:-false}" _src="$2" _gen="$2/scripts/render-agents.sh"
    if [ ! -f "$_gen" ] || [ ! -d "$_src/agents-src" ]; then
        echo "   ⏭️  testing agents: no agents-src/ in $_src — using committed .llm_settings files"
        return 0
    fi
    if [ "$_dry" = "true" ]; then
        if bash "$_gen" --root "$_src" --check >/dev/null 2>&1; then
            echo "   ℹ️  [dry-run] Would render testing agents from agents-src/ (generated files already in sync)"
        else
            echo "   ℹ️  [dry-run] Would render testing agents from agents-src/ (generated files differ and would be updated)"
        fi
        return 0
    fi
    if bash "$_gen" --root "$_src" >/dev/null 2>&1; then
        echo "   ✅ testing agents rendered from agents-src/"
    else
        echo "   ⚠️  testing agents: render failed — using committed .llm_settings files" >&2
    fi
    return 0
}

# _llm_init_testing_summary <dry_run> <source_dir> — copies the gate scripts and prints a per-tool summary.
_llm_init_testing_summary() {
    local _dry="${1:-false}" _src="$2" _n _total=0 _c _line="" _t
    local _names="$_LLM_INIT_TESTING_AGENTS"
    if [ -d "$_src/agents-src" ]; then
        _names="$(cd "$_src/agents-src" && ls -d i-*/ 2>/dev/null | tr -d '/' | tr '\n' ' ')"
    fi
    for _n in $_names; do _total=$((_total+1)); done
    if [ -d "$_src/scripts/testing" ]; then
        if [ "$_dry" = "true" ]; then
            echo "   ℹ️  [dry-run] Would copy scripts/testing/ (gate scripts) into the target repo"
        else
            mkdir -p scripts/testing && rsync -a "$_src/scripts/testing/" scripts/testing/ \
                && echo "   ✅ scripts/testing/ (gate scripts, I_GATE=report by default)"
        fi
    fi
    if [ "$_dry" = "true" ]; then
        echo "   ℹ️  [dry-run] Would deploy $_total testing agents + skills to every selected tool"
        return 0
    fi
    _llm_init_count_tool() { # <label> <path-template with %s>
        local _lbl="$1" _tpl="$2" _k=0 _x
        for _x in $_names; do
            # shellcheck disable=SC2059
            [ -s "$(printf "$_tpl" "$_x")" ] && _k=$((_k+1))
        done
        _line="$_line $_lbl $_k/$_total ·"
        [ -z "${_LLM_INIT_TEST_MIN:-}" ] && _LLM_INIT_TEST_MIN="$_k"
        [ "$_k" -lt "$_LLM_INIT_TEST_MIN" ] && _LLM_INIT_TEST_MIN="$_k"
        return 0
    }
    _LLM_INIT_TEST_MIN=""
    _llm_init_count_tool claude-agents ".claude/agents/%s.md"
    _llm_init_count_tool claude-skills ".claude/skills/%s/SKILL.md"
    _llm_init_tool_enabled codex   && _llm_init_count_tool codex   ".codex/agents/%s.md"
    _llm_init_tool_enabled gemini  && _llm_init_count_tool gemini  ".agents/skills/%s/SKILL.md"
    _llm_init_tool_enabled copilot && _llm_init_count_tool copilot ".github/agents/%s.agent.md"
    _c="${_LLM_INIT_TEST_MIN:-0}"
    if [ "$_c" -eq "$_total" ] && [ "$_total" -gt 0 ]; then
        echo "   ✅ Testing agents ($_c/$_total) deployed to every selected tool"
    else
        echo "   ⚠️  Testing agents ($_c/$_total) — some tools are missing agents"
    fi
    echo "      ${_line% ·}"
    unset -f _llm_init_count_tool
    unset _LLM_INIT_TEST_MIN
    return 0
}

# ─────────────────────────────────────────────────────────────────────────────
# Gmail MCP (workspace-mcp, one stdio entry per account: gmail-<alias>)
#
# Accounts live in a per-user, NON-secret file (one alias per line, # comments):
#   ${LLM_INIT_GMAIL_ACCOUNTS:-~/.config/llm-settings/gmail-accounts}
# Each alias becomes an entry "gmail-<alias>" that launches
# .llm_settings/mcp-servers/gmail/mcp-gmail.sh <alias> (own token store, OAuth
# client from env/Keychain — never written to any config). Entries are generated
# (not shipped in the source config files) because the alias list is per-user.
# ─────────────────────────────────────────────────────────────────────────────

# _llm_init_gmail_accounts — prints valid, de-duplicated aliases (one per line).
# Warnings go to stderr; never fails (always returns 0).
_llm_init_gmail_accounts() {
    local _f="${LLM_INIT_GMAIL_ACCOUNTS:-${HOME}/.config/llm-settings/gmail-accounts}"
    local _line _seen="|" _n=0
    if [ ! -f "$_f" ]; then
        echo "   ⚠️  [gmail] No gmail-accounts file at ${_f} — no gmail-<alias> entries rendered." >&2
        echo "       Create it with one account alias per line (e.g. 'personal'), then re-run llm-init." >&2
        return 0
    fi
    while IFS= read -r _line || [ -n "$_line" ]; do
        _line="${_line%%#*}"
        _line="${_line#"${_line%%[![:space:]]*}"}"   # trim leading whitespace
        _line="${_line%"${_line##*[![:space:]]}"}"   # trim trailing whitespace
        [ -z "$_line" ] && continue
        if ! [[ "$_line" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
            echo "   ⚠️  [gmail] Skipping invalid alias '${_line}' in ${_f} (use lowercase letters, digits, '-')" >&2
            continue
        fi
        case "$_seen" in *"|${_line}|"*) continue ;; esac
        _seen="${_seen}${_line}|"
        _n=$((_n + 1))
        printf '%s\n' "$_line"
    done < "$_f"
    if [ "$_n" -eq 0 ]; then
        echo "   ⚠️  [gmail] No valid aliases in the gmail-accounts file (${_f}) — no gmail-<alias> entries rendered." >&2
    fi
    return 0
}

# _llm_init_render_gmail <dry_run>
# Rewrites the gmail-* entries of .mcp.json, .gemini/settings.json, .github/mcp.json
# (jq) and .codex/config.toml (awk): purges every existing gmail-* entry, then adds
# one per current alias — so it is idempotent and removed aliases disappear.
# Sets the global array _LLM_INIT_GMAIL_KEYS to the rendered keys. Always returns 0.
_LLM_INIT_GMAIL_KEYS=()
_llm_init_render_gmail() {
    local _dry_run="${1:-false}"
    local _wrapper=".llm_settings/mcp-servers/gmail/mcp-gmail.sh"
    local -a _aliases=()
    local _a
    _LLM_INIT_GMAIL_KEYS=()
    while IFS= read -r _a; do
        [ -n "$_a" ] && _aliases+=("$_a")
    done < <(_llm_init_gmail_accounts)
    for _a in ${_aliases[@]+"${_aliases[@]}"}; do
        _LLM_INIT_GMAIL_KEYS+=("gmail-${_a}")
    done

    if [ "$_dry_run" = "true" ]; then
        if [ ${#_aliases[@]} -gt 0 ]; then
            echo "   ℹ️  [dry-run] Would render gmail MCP entries: ${_LLM_INIT_GMAIL_KEYS[*]}"
        fi
        return 0
    fi

    local _names_json="[]"
    if [ ${#_aliases[@]} -gt 0 ]; then
        _names_json="$(printf '"%s",' "${_aliases[@]}")"
        _names_json="[${_names_json%,}]"
    fi

    # ── JSON targets ──
    local _jf _tmp
    if command -v jq >/dev/null 2>&1; then
        for _jf in ".mcp.json" ".gemini/settings.json" ".github/mcp.json"; do
            [ -f "$_jf" ] || continue
            _tmp="${_jf}.gm.$$"
            if jq --argjson names "$_names_json" --arg cmd "$_wrapper" '
                    .mcpServers = (
                        ((.mcpServers // {}) | with_entries(select(.key | startswith("gmail-") | not)))
                        + ($names | map({key: ("gmail-" + .),
                                         value: {command: $cmd, args: [.], timeout: 60000, trust: false}})
                                  | from_entries))
                ' "$_jf" > "$_tmp" 2>/dev/null && jq empty "$_tmp" 2>/dev/null; then
                \mv -f "$_tmp" "$_jf"
            else
                rm -f "$_tmp"
                echo "   ⚠️  [gmail] Could not update ${_jf} — left unchanged" >&2
            fi
        done
    else
        echo "   ⚠️  [gmail] jq not found — gmail entries not rendered into JSON configs" >&2
    fi

    # ── Codex TOML: purge gmail-* tables (and their sub-tables), then append ──
    local _tf=".codex/config.toml"
    if [ -f "$_tf" ]; then
        _tmp="${_tf}.gm.$$"
        awk '
            /^\[+mcp_servers\.gmail-/ { skip = 1; next }
            /^\[/                     { skip = 0 }
            skip                      { next }
            /^[[:space:]]*$/          { blank++; next }
                                      { while (blank > 0) { print ""; blank-- } print }
        ' "$_tf" > "$_tmp" || { rm -f "$_tmp"; echo "   ⚠️  [gmail] awk failed for ${_tf} — left unchanged" >&2; return 0; }
        for _a in ${_aliases[@]+"${_aliases[@]}"}; do
            printf '\n[mcp_servers.gmail-%s]\ncommand = "%s"\nargs = ["%s"]\ntimeout = 60000\ntrust = false\n' \
                "$_a" "$_wrapper" "$_a" >> "$_tmp"
        done
        \mv -f "$_tmp" "$_tf"
    fi

    if [ ${#_aliases[@]} -gt 0 ]; then
        echo "      ✅ gmail MCP entries: ${_LLM_INIT_GMAIL_KEYS[*]}"
    fi
    return 0
}

# _llm_init_gmail_global_hint <dry_run>
# Hermes and OpenClaw are not configured per-repo by llm-init (Hermes runs in a
# container, OpenClaw under the agentshroud-bot account) and their MCP config syntax
# is not verified here, so this PRINTS what to add instead of guessing a command.
_llm_init_gmail_global_hint() {
    local _dry_run="${1:-false}"
    local _wrap _a
    local -a _aliases=()
    _wrap="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/mcp-servers/gmail/mcp-gmail.sh"
    while IFS= read -r _a; do
        [ -n "$_a" ] && _aliases+=("$_a")
    done < <(_llm_init_gmail_accounts 2>/dev/null)
    [ ${#_aliases[@]} -gt 0 ] || return 0
    if [ "$_dry_run" = "true" ]; then
        echo "   ℹ️  [dry-run] Would print gmail MCP setup for Hermes / OpenClaw"
        return 0
    fi
    echo "   🧩 gmail → Hermes / OpenClaw (not managed by llm-init)"
    echo "      Add one stdio MCP server per account to each tool's own MCP config"
    echo "      (confirm the exact key names in that tool's docs):"
    for _a in "${_aliases[@]}"; do
        echo "        gmail-${_a}  →  ${_wrap} ${_a}"
    done
    echo "      Hermes runs in a container and OpenClaw under another account: each needs its own"
    echo "      accounts, uvx, OAuth client credentials and one-time consent — this Mac's Keychain is not visible there."
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_mcp_canon <name>
#
# Maps deprecated MCP server names to their current ones, so older
# .llm_settings/repo-mcp-servers markers and --mcp habits keep working:
#   github, github-idallasj → github-labs     (therealidallasj / idallasjlabs)
#   atlassian-idallasj      → atlassian-labs  (idallasjlabs.atlassian.net)
# Any other name is printed unchanged.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_mcp_canon() {
    case "$1" in
        github|github-idallasj) echo "github-labs" ;;
        atlassian-idallasj)     echo "atlassian-labs" ;;
        *)                      echo "$1" ;;
    esac
}

# ─────────────────────────────────────────────────────────────────────────────
# Personas — keep Work (Fluence) and Personal (Labs / AgentShroud) apart.
#
#   work         GitHub idallasj (github-fluence), fluenceenergy.atlassian.net, AWS;
#                tools agy, gemini, codex, copilot — never Claude.
#   labs         GitHub therealidallasj / idallasjlabs, idallasjlabs.atlassian.net;
#                aws allowed when asked for (--mcp aws or the repo's marker).
#   agentshroud  GitHub agentshroud-ai (idallasjlabs/agentshroud*), agentshroudai.atlassian.net;
#                aws allowed when asked for.
#
# Resolution (first match wins; _llm_init_persona_resolve):
#   1. --work / --personal          (--personal picks labs or agentshroud from git)
#   2. .llm_settings/repo-persona   (written only by an explicit flag)
#   3. the repo's resolved git user.email  (same includeIf rules as `git who`)
#   4. the origin URL (SSH host alias, then owner/repo)
#   none → legacy behaviour, nothing filtered.
#
# An explicit persona (1-2) applies the full preset: tools, MCP servers, tenant.
# A detected persona (3-4) only applies the guard: cross-persona MCP servers,
# wrapper folders and credential files are left out, and the tenant is set.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_persona_tools() {
    case "$1" in
        work) echo "agy,gemini,codex,copilot" ;;
        labs|agentshroud) echo "claude,codex,copilot,opencode,crush,grok,pi,omp,cursor" ;;
    esac
}

# macuse and twg stay opt-in (they register or check per machine, not per repo).
_llm_init_persona_mcp() {
    case "$1" in
        work)        echo "github-fluence atlassian-fluence aws" ;;
        labs)        echo "github-labs atlassian-labs xmind safari home-assistant devonthink gmail" ;;
        agentshroud) echo "github-agentshroud atlassian-agentshroud xmind safari home-assistant devonthink gmail" ;;
    esac
}

_llm_init_persona_tenant() {
    case "$1" in
        work) echo "fluenceenergy" ;;
        labs) echo "idallasjlabs" ;;
        agentshroud) echo "agentshroudai" ;;
    esac
}

# _llm_init_persona_forbids <persona> <mcp-server> — rc 0 if the server belongs
# to another persona and must not be deployed.
_llm_init_persona_forbids() {
    local _s
    _s="$(_llm_init_mcp_canon "$2")"
    case "$1" in
        work)
            case "$_s" in
                github-labs|github-agentshroud|atlassian-labs|atlassian-agentshroud|\
                gmail|home-assistant|devonthink) return 0 ;;
            esac ;;
        labs|agentshroud)
            # aws is allowed: opt-in only (not in the preset), AWS_PROFILE=default, --readonly.
            case "$_s" in
                github-fluence|atlassian-fluence) return 0 ;;
            esac ;;
    esac
    return 1
}

# _llm_init_persona_forbidden_paths <persona> — wrapper folders under
# .llm_settings/mcp-servers/ that belong to another persona.
_llm_init_persona_forbidden_paths() {
    case "$1" in
        work)
            echo "github/labs github/agentshroud github/idallasj github/default"
            echo "atlassian/labs atlassian/idallasj atlassian/agentshroud"
            echo "gmail home-assistant devonthink" ;;
        labs|agentshroud)
            echo "github/fluence atlassian/fluence" ;;
    esac
}

# _llm_init_llms_exempt — true when this repo's origin owner is a work org
# (FluenceEnergy, FITDevOps, aeses): those repos use their own Jira key, not LLMS
# (LLMS-54, Isaiah 2026-12-28). Origin only, on purpose: deployment is unchanged.
_llm_init_llms_exempt() {
    local _url _p
    _url="$(git config --get remote.origin.url 2>/dev/null | tr '[:upper:]' '[:lower:]')"
    [ -n "$_url" ] || return 1
    _p="${_url%.git}"; _p="${_p%/}"; _p="${_p//://}"; _p="${_p%/*}"
    case "${_p##*/}" in fluenceenergy|fitdevops|aeses) return 0 ;; esac
    return 1
}

# _llm_init_fanout_stamp <llm_settings_src> — print the branch/commit/PR line for the
# PR that carries this llm-init refresh: LLMS key of the deployed llm_settings commit
# (or $LLM_INIT_TICKET). Work repos get a note instead. Prints only.
_llm_init_fanout_stamp() {
    local _src="${1:-}" _line _sha _subj _key
    if _llm_init_llms_exempt; then
        echo "🏷️  Work repo (FluenceEnergy/FITDevOps/aeses): no LLMS key; use this repo's own Jira key."
        return 0
    fi
    _line="$(git -C "$_src/.." log -1 --format='%h%x09%s' 2>/dev/null || true)"
    _sha="${_line%%$'\t'*}"; _subj="${_line#*$'\t'}"
    _key="${LLM_INIT_TICKET:-}"
    if [ -z "$_key" ]; then
        _key="$(printf '%s' "$_subj" | grep -oE 'LLMS-[0-9]+' | head -1 || true)"
    fi
    if [ -z "$_key" ]; then
        echo "🏷️  Fan-out PR: no LLMS key on llm_settings ${_sha:-HEAD}; set LLM_INIT_TICKET=LLMS-<n> and re-run for the PR line."
        return 0
    fi
    echo "🏷️  Fan-out PR (LLMS-54 rule): branch chore/${_key}-llm-init-refresh"
    echo "    title/commit: chore(${_key}): llm-init refresh to llm_settings ${_sha:-HEAD}"
}

# _llm_init_persona_detect — prints work|labs|agentshroud and the source, from
# git in the current directory, or nothing.
# LLMS-58: put the installed pre-commit hook behind the managed run log
# (.llm_settings/git-hooks/hook-runlog.sh; one line per run in
# ~/Library/Logs/llm-init-git-hooks.log, capped at 1 MiB plus one older copy).
_llm_init_hook_runlog_wrap() {
    if [ -f ".llm_settings/git-hooks/runlog-wrap.sh" ] && [ -f ".llm_settings/git-hooks/hook-runlog.sh" ]; then
        if bash .llm_settings/git-hooks/runlog-wrap.sh wrap pre-commit; then
            echo "   📒 Hook run log: ${LLM_HOOK_RUNLOG:-~/Library/Logs/llm-init-git-hooks.log}"
        else
            echo "   ⚠️  Could not turn on the hook run log (hooks still run)"
        fi
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# LLMS-61: graphify always on, fresh and noise-cut (Isaiah, 2026-12-29, decision 52)
#
# _llm_init_graphify_section <src_claude_md> <tgt_claude_md>
#   Copy the "## graphify" section (written by `graphify claude install` in
#   llm_settings' own CLAUDE.md) into the target: replace the target's section
#   in place, or append it. Same section bounds as graphify's installer (the
#   heading line up to the next "## " heading or EOF), so either tool can
#   refresh it later. Never touches the llm-init block. rc 1 if the source has
#   no section.
_llm_init_graphify_section() {
    local _src="$1" _tgt="$2" _sec _tmp
    _sec="$(awk '/^## graphify[[:space:]]*$/ {on=1; print; next}
                 on && /^## / {exit}
                 on {print}' "$_src" 2>/dev/null)"
    [ -n "$_sec" ] || return 1
    _tmp="$(mktemp "${_tgt}.graphify.XXXXXX")" || return 1
    if grep -q '^## graphify[[:space:]]*$' "$_tgt"; then
        SEC="$_sec" awk '
            /^## graphify[[:space:]]*$/ && !done { printf "%s\n", ENVIRON["SEC"]; skip=1; done=1; next }
            skip && /^## / { skip=0; print ""; }
            !skip { print }' "$_tgt" > "$_tmp"
    else
        { cat "$_tgt"; [ -n "$(tail -c1 "$_tgt")" ] && printf '\n'; printf '\n%s\n' "$_sec"; } > "$_tmp"
    fi
    # Normalise trailing blank lines so re-runs are byte-identical.
    awk '{ lines[NR]=$0 } END { n=NR; while (n>0 && lines[n] ~ /^[[:space:]]*$/) n--; for (i=1;i<=n;i++) print lines[i] }' "$_tmp" > "${_tmp}.n" \
        && \mv -f "${_tmp}.n" "$_tmp"
    if cmp -s "$_tmp" "$_tgt"; then
        rm -f "$_tmp"; return 0
    fi
    \mv -f "$_tmp" "$_tgt"
}

# LLMS-63: paths of llm-init's deployed copies that every other repo's graph must
# leave out. The starter .graphifyignore carries them; doctor checks both the
# ignore file and graph.json against this list (dirs end in /, files are root files).
_LLM_INIT_GRAPHIFY_IGNORES=".agents/ .agent/ .llm_settings/ .claude/skills/ .claude/agents/ .claude/commands/ .claude/scripts/ .opencode/ .omp/ .gemini/ .cursor/ .codex/ .grok/ .pi/ .github/agents/ .github/prompts/ .github/agent-prompts/ .github/copilot-instructions.md .github/COPILOT_CLI_SETUP.md .github/mcp.json .mcp.json .crush.json opencode.json AGENTS.md GEMINI.md CLAUDE.md"

# Changelog rule (PM decision 55): case-insensitive CHANGELOG*, CHANGES*, HISTORY* at any
# depth. Doctor checks these three lines and zero changelog nodes, in every repo
# including llm_settings itself.
_LLM_INIT_GRAPHIFY_CHANGELOG_IGNORES='[Cc][Hh][Aa][Nn][Gg][Ee][Ll][Oo][Gg]* [Cc][Hh][Aa][Nn][Gg][Ee][Ss]* [Hh][Ii][Ss][Tt][Oo][Rr][Yy]*'

# _llm_init_git_hooks_dir — the folder git runs hooks from: core.hooksPath when
# set (a Husky "_" folder resolves to its parent, as graphify does), else .git/hooks.
_llm_init_git_hooks_dir() {
    local _h
    _h="$(git config --get core.hooksPath 2>/dev/null || true)"
    if [ -n "$_h" ]; then
        case "$_h" in "~"/*) _h="$HOME/${_h#\~/}" ;; /*) ;; *) _h="$(git rev-parse --show-toplevel)/$_h" ;; esac
        [ "$(basename "$_h")" = "_" ] && _h="$(dirname "$_h")"
        printf '%s\n' "$_h"
    else
        git rev-parse --path-format=absolute --git-path hooks 2>/dev/null || git rev-parse --git-path hooks
    fi
}

# _llm_init_graphify_evict_ignored [dry_run]
#   graphify 0.8.40 never drops the nodes of a file that .graphifyignore now covers:
#   a full rebuild keeps every old node it did not re-extract, and only a rebuild
#   that lists the file as changed evicts it (the cause behind UBW-19 and the
#   changelog nodes that came back in llm_settings, LLMS-63). This asks graphify's
#   own matcher which graphed files are now ignored and runs graphify's own
#   changed-file rebuild for them. Never edits graphify-out by hand. AST only.
_llm_init_graphify_evict_ignored() {
    local _dry="${1:-false}" _py
    [ -f graphify-out/graph.json ] || return 0
    _py="$(cat graphify-out/.graphify_python 2>/dev/null | tr -d '[:space:]')"
    if { [ -z "$_py" ] || [ ! -x "$_py" ]; } && command -v graphify >/dev/null 2>&1; then
        # CLI-only repos have no .graphify_python: use the launcher's interpreter.
        _py="$(head -1 "$(command -v graphify)" | sed 's/^#![[:space:]]*//' | awk '{print $1}')"
    fi
    if [ -z "$_py" ] || [ ! -x "$_py" ] || ! "$_py" -c 'import graphify' >/dev/null 2>&1; then
        echo "   ℹ️  graphify interpreter not found: ignored-file nodes not checked"
        return 0
    fi
    LLM_INIT_DRY="$_dry" "$_py" - <<'PY' 2>&1 | sed 's/^/   /'
import json, os, sys
from pathlib import Path
try:
    from graphify.detect import _load_graphifyignore, _is_ignored
    from graphify.watch import _rebuild_code
except Exception as e:  # API moved in another graphify version
    print(f"ℹ️  graphify API not available ({e.__class__.__name__}): ignored-file nodes not checked"); sys.exit(0)
root = Path(".").resolve()
pats = _load_graphifyignore(root)
g = json.loads(Path("graphify-out/graph.json").read_text(encoding="utf-8"))
files = set()
for n in g.get("nodes", []):
    s = n.get("source_file") or ""
    if not s:
        continue
    p = Path(s) if os.path.isabs(s) else root / s
    try:
        if pats and _is_ignored(p, root, pats):
            files.add(os.path.relpath(p, root))
    except Exception:
        pass
if not files:
    print("✅ graph holds no nodes from ignored files"); sys.exit(0)
if os.environ.get("LLM_INIT_DRY") == "true":
    print(f"ℹ️  [dry-run] Would evict nodes of {len(files)} ignored file(s)"); sys.exit(0)
before = len(g.get("nodes", []))
_rebuild_code(Path("."), changed_paths=[Path(f) for f in sorted(files)], force=True)
after = len(json.loads(Path("graphify-out/graph.json").read_text(encoding="utf-8")).get("nodes", []))
print(f"✅ evicted nodes of {len(files)} ignored file(s): {before} → {after} nodes")
PY
}

# _llm_init_guard_git_hooks [dry_run]
#   LLMS-65: the default-branch and push rules of the Claude hooks, enforced a second
#   time by git itself, so a command that gets past Claude (or runs outside it) still
#   meets them. Inserts a marked block right after the shebang of pre-commit,
#   pre-merge-commit and pre-push (creating the hook if absent) that runs
#   .claude/scripts/claude-hooks/git_guard.sh; a missing guard blocks. The block goes
#   first because pre-commit's own hook ends in exec. Idempotent: an existing block
#   is replaced in place. Skipped where .claude/ has no git_guard.sh.
_llm_init_guard_git_hooks() {
    local _dry="${1:-false}" _dir _h _f _tmp _changed=0
    [ -f .claude/scripts/claude-hooks/git_guard.sh ] || return 0
    _dir="$(_llm_init_git_hooks_dir)" || return 0
    for _h in pre-commit pre-merge-commit pre-push; do
        _f="$_dir/$_h"
        if [ -f "$_f" ] && grep -q "llm-init-guard-version: ${_LLM_INIT_GUARD_BLOCK_VERSION}" "$_f"; then
            continue
        fi
        _changed=$((_changed + 1))
        $_dry && continue
        mkdir -p "$_dir"
        _tmp="$(mktemp "${TMPDIR:-/tmp}/llm-init-guard.XXXXXX")" || return 1
        if [ -f "$_f" ]; then
            awk '/# llm-init-guard-start/{skip=1} !skip{print} /# llm-init-guard-end/{skip=0}' "$_f" > "$_tmp.body"
        else
            printf '#!/bin/sh\n' > "$_tmp.body"
        fi
        if head -1 "$_tmp.body" | grep -q '^#!'; then
            head -1 "$_tmp.body" > "$_tmp"
            _llm_init_guard_git_block "$_h" >> "$_tmp"
            tail -n +2 "$_tmp.body" >> "$_tmp"
        else
            printf '#!/bin/sh\n' > "$_tmp"
            _llm_init_guard_git_block "$_h" >> "$_tmp"
            cat "$_tmp.body" >> "$_tmp"
        fi
        cat "$_tmp" > "$_f"
        rm -f "$_tmp" "$_tmp.body"
        chmod +x "$_f"
    done
    if [ "$_changed" -eq 0 ]; then
        echo "   ✅ git hooks enforce the default-branch and push rules (llm-init guard)"
    elif $_dry; then
        echo "   ℹ️  [dry-run] Would add the llm-init guard to $_changed git hook(s) (pre-commit, pre-merge-commit, pre-push)"
    else
        echo "   🔒 git hooks now enforce the default-branch and push rules ($_changed hook(s); LLMS-65)"
    fi
}

_LLM_INIT_GUARD_BLOCK_VERSION=2026123001

# _llm_init_guard_git_block <hook> — the marked block (stdout).
_llm_init_guard_git_block() {
    local _h="$1"
    printf '# llm-init-guard-start (LLMS-65) llm-init-guard-version: %s\n' "$_LLM_INIT_GUARD_BLOCK_VERSION"
    printf '# The default-branch and push rules, enforced by git itself. Removing this block\n'
    printf '# or skipping it (--no-verify) is for Isaiah alone; llm-init puts it back.\n'
    # The guard comes from the main checkout first (the copy llm-init installed),
    # then from the worktree's own checkout: a worktree whose branch predates the
    # guard files must still commit (LLMS-80). It judges the branch being committed.
    printf '_llm_guard=""\n'
    printf '_llm_common="$(cd "$(git rev-parse --git-common-dir 2>/dev/null)" 2>/dev/null && pwd -P)"\n'
    printf 'for _llm_d in "$_llm_common/.." "$(git rev-parse --show-toplevel 2>/dev/null)"; do\n'
    printf '    if [ -f "$_llm_d/.claude/scripts/claude-hooks/git_guard.sh" ]; then _llm_guard="$_llm_d/.claude/scripts/claude-hooks/git_guard.sh"; break; fi\n'
    printf 'done\n'
    printf 'if [ -z "$_llm_guard" ]; then echo "BLOCKED: llm-init git guard missing (.claude/scripts/claude-hooks/git_guard.sh); re-run llm-init" >&2; exit 1; fi\n'
    if [ "$_h" = "pre-push" ]; then
        printf '_llm_in="$(mktemp "${TMPDIR:-/tmp}/llm-guard.XXXXXX")" || exit 1\n'
        printf 'cat > "$_llm_in"\n'
        printf 'bash "$_llm_guard" pre-push "$@" < "$_llm_in" || { rm -f "$_llm_in"; exit 1; }\n'
        printf 'exec < "$_llm_in"; rm -f "$_llm_in"\n'
    else
        printf 'bash "$_llm_guard" %s "$@" || exit 1\n' "$_h"
    fi
    printf '# llm-init-guard-end\n'
}

# _llm_init_graphify_post_merge_block — the marked post-merge block (stdout).
#   graphify 0.8.40's own hooks log every repo into one ~/.cache/graphify-rebuild.log
#   with no repo name (LLMS-64, bug 4); that line is hard-coded in the hook files
#   graphify owns, so llm-init leaves them alone and logs its own refresh per repo
#   in graphify-out/llm-init-post-merge.log (date, repo, commit, output; 256 KiB + .1).
_llm_init_graphify_post_merge_block() {
    cat <<'HOOK'
# llm-init-graphify-post-merge-start
# git pull and merges fire neither graphify hook: refresh the graph here (AST only,
# no model calls, runs in the background). Added by llm-init (LLMS-63, LLMS-64).
_gfy="$(command -v graphify 2>/dev/null || echo "$HOME/.local/bin/graphify")"
# LLMS-86: a tracked graph on the default branch can never be committed (commits
# to it are blocked), so a rebuild there only leaves the checkout dirty: skip it,
# writing nothing. Default branch: origin/HEAD, else main or master.
_gfyskip=; _gfybr="$(git branch --show-current 2>/dev/null)"
_gfydef="$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null)"; _gfydef="${_gfydef#origin/}"
if [ -n "$_gfybr" ] && git ls-files --error-unmatch graphify-out/graph.json >/dev/null 2>&1; then
    if [ "$_gfybr" = "$_gfydef" ] || { [ -z "$_gfydef" ] && { [ "$_gfybr" = main ] || [ "$_gfybr" = master ]; }; }; then _gfyskip=1; fi
fi
if [ -z "$_gfyskip" ] && [ -f graphify-out/graph.json ] && [ -x "$_gfy" ]; then
    _gfylog=graphify-out/llm-init-post-merge.log
    if [ -f "$_gfylog" ] && [ "$(wc -c < "$_gfylog")" -gt 262144 ]; then mv -f "$_gfylog" "$_gfylog.1"; fi
    ( { printf '%s %s post-merge %s\n' "$(date '+%Y-%m-%dT%H:%M:%S%z')" "$PWD" "$(git rev-parse --short HEAD 2>/dev/null)"
        "$_gfy" update . 2>&1; } >> "$_gfylog" 2>&1 & )
fi
# llm-init-graphify-post-merge-end
HOOK
}

# _llm_init_graphify_post_merge [dry_run]
#   graphify's own hooks cover commit and checkout only; `git pull` and merges
#   fire post-merge, so without this the graph goes stale after every pull
#   (found in ubersicht-widgets, UBW-20). Appends a marked block to the
#   post-merge hook (creating it if absent) that refreshes the graph in the
#   background, AST only, no model calls. Idempotent; leaves other hook lines alone.
_llm_init_graphify_post_merge() {
    local _dry="${1:-false}" _dir _hook
    _dir="$(_llm_init_git_hooks_dir)" || return 1
    _hook="$_dir/post-merge"
    if grep -q 'llm-init-graphify-post-merge-start' "$_hook" 2>/dev/null; then
        if grep -q 'LLMS-86' "$_hook"; then
            echo "   ✅ post-merge hook refreshes the graph after git pull"
            return 0
        fi
        # An older block (LLMS-63 without the per-repo log, or LLMS-64 without the
        # default-branch check): replace it in place.
        if $_dry; then
            echo "   ℹ️  [dry-run] Would upgrade the graphify post-merge block in $_hook"
            return 0
        fi
        local _tmp
        _tmp="$(mktemp "${TMPDIR:-/tmp}/llm-init-pm.XXXXXX")" || return 1
        awk '/llm-init-graphify-post-merge-start/{skip=1} !skip{print} /llm-init-graphify-post-merge-end/{skip=0}' "$_hook" > "$_tmp"
        _llm_init_graphify_post_merge_block >> "$_tmp"
        cat "$_tmp" > "$_hook"; rm -f "$_tmp"
        echo "   ✅ post-merge hook upgraded: per-repo log; no rebuild of a tracked graph on the default branch (LLMS-86)"
        return 0
    fi
    if $_dry; then
        echo "   ℹ️  [dry-run] Would add the graphify refresh to $_hook"
        return 0
    fi
    mkdir -p "$_dir" || return 1
    if [ ! -s "$_hook" ]; then
        printf '#!/bin/sh\n' > "$_hook"
    elif [ -n "$(tail -c1 "$_hook")" ]; then
        printf '\n' >> "$_hook"
    fi
    _llm_init_graphify_post_merge_block >> "$_hook"
    chmod +x "$_hook"
    echo "   ✅ post-merge hook added: the graph refreshes after git pull ($_hook)"
}

# _llm_init_graphify_setup <source_dir> <dry_run>
#   Personal repos only (work repos: FluenceEnergy, FITDevOps, aeses are skipped).
#   1. Starter .graphifyignore (templates/.graphifyignore): deployed when absent,
#      otherwise only missing lines are appended.
#   2. CLAUDE.md "## graphify" section from llm_settings' CLAUDE.md.
#   3. git hooks via `graphify hook install` (post-commit + post-checkout; it
#      follows core.hooksPath and appends to existing hooks; the pre-commit
#      framework only owns pre-commit, so nothing collides). Only once the repo
#      has a graph: on a repo without graphify-out/graph.json the hook would
#      start a first full build on the next commit or checkout.
#   1b. The repo's .gitignore patterns (no "!" lines) appended to .graphifyignore,
#      because graphify reads .graphifyignore instead of .gitignore (LLMS-63).
#   4. post-merge hook that refreshes the graph after git pull (LLMS-63).
#   The Claude Code PreToolUse hooks need no step here: they live in llm_settings'
#   .claude/settings.json, and the settings merge keeps llm_settings' hooks.
#   Installs nothing: without the graphify CLI only step 1 runs.
_llm_init_graphify_setup() {
    local _src="$1" _dry="${2:-false}" _tpl
    echo "🕸️  graphify (knowledge graph, LLMS-61)"
    if _llm_init_llms_exempt; then
        echo "   ℹ️  Work repo (FluenceEnergy/FITDevOps/aeses): graphify setup skipped"
        return 0
    fi
    if [ "$(pwd -P)" = "$(cd "$_src" 2>/dev/null && pwd -P)" ]; then
        echo "   ℹ️  This is llm_settings itself: its graphify setup is maintained by hand"
        if [ -f graphify-out/graph.json ] && git rev-parse --git-dir >/dev/null 2>&1; then
            _llm_init_graphify_post_merge "$_dry"
            _llm_init_graphify_evict_ignored "$_dry"
        fi
        return 0
    fi
    _tpl="$_src/.llm_settings/templates/.graphifyignore"
    if [ -f "$_tpl" ]; then
        if [ -f .graphifyignore ]; then
            _llm_init_append_missing_lines "$_tpl" .graphifyignore "$_dry" .graphifyignore
        elif $_dry; then
            echo "   ℹ️  [dry-run] Would deploy .graphifyignore (starter)"
        else
            cp "$_tpl" .graphifyignore && echo "   ✅ .graphifyignore deployed (starter; add your own lines freely)"
        fi
    fi
    # graphify reads .graphifyignore INSTEAD of .gitignore (LLMS-63): without this,
    # deploying the starter re-admits everything only .gitignore excluded. Negation
    # lines are skipped so a .gitignore "!" rule cannot pull deployed copies back in.
    if [ -f .gitignore ] && { [ -f .graphifyignore ] || $_dry; }; then
        local _gi
        _gi="$(mktemp "${TMPDIR:-/tmp}/llm-init-gi.XXXXXX")" || return 1
        grep -v '^[[:space:]]*!' .gitignore > "$_gi" || true
        if [ -f .graphifyignore ]; then
            _llm_init_append_missing_lines "$_gi" .graphifyignore "$_dry" ".graphifyignore (patterns from .gitignore)"
        else
            echo "   ℹ️  [dry-run] Would append the .gitignore patterns to .graphifyignore"
        fi
        rm -f "$_gi"
    fi
    if ! command -v graphify >/dev/null 2>&1; then
        echo "   ⚠️  graphify CLI not on PATH: CLAUDE.md section and git hooks skipped (llm-init installs nothing)"
        return 0
    fi
    if [ -f CLAUDE.md ] && [ -f "$_src/CLAUDE.md" ]; then
        if $_dry; then
            echo "   ℹ️  [dry-run] Would write the ## graphify section to CLAUDE.md"
        elif _llm_init_graphify_section "$_src/CLAUDE.md" CLAUDE.md; then
            echo "   ✅ CLAUDE.md: ## graphify section in place (llm-init block untouched)"
        else
            echo "   ⚠️  llm_settings CLAUDE.md has no ## graphify section; skipped"
        fi
    fi
    if ! git rev-parse --git-dir >/dev/null 2>&1; then
        echo "   ⚠️  Not a git repository: graphify git hooks skipped"
    elif [ ! -f graphify-out/graph.json ]; then
        echo "   💡 No graph yet: run /graphify once, then 'graphify hook install' (or re-run llm-init)"
    elif $_dry; then
        echo "   ℹ️  [dry-run] Would run: graphify hook install"
    elif graphify hook install >/dev/null 2>&1; then
        echo "   ✅ graphify git hooks (post-commit, post-checkout) in place"
        _llm_init_graphify_post_merge "$_dry"
        _llm_init_graphify_evict_ignored "$_dry"
    else
        echo "   ⚠️  graphify hook install failed; run it by hand"
    fi
}

# _llm_init_doctor_graphify [target_dir]
#   READ-ONLY check that a repo has every LLMS-61 graphify piece. Prints one
#   OK/FAIL line per piece and the fix. rc 0 all present (or a work repo),
#   1 something missing, 2 not a git repository.
# _llm_init_doctor_guards [target] — read-only (LLMS-65, HK-001..003).
_LLM_INIT_GUARD_FILES="guard_lib.sh block_main_commits.sh require_impact_analysis.sh protect_guards.sh git_guard.sh block_credential_read.sh block_credential_write.sh"
_llm_init_doctor_guards() {
    local _target="${1:-.}" _root _src_ver
    _root="$(cd "$_target" 2>/dev/null && git rev-parse --show-toplevel 2>/dev/null)" || {
        echo "❌ doctor: '$_target' is not inside a git repository" >&2
        return 2
    }
    _src_ver="$(sed -n 's/^GUARD_VERSION=\([0-9]*\).*/\1/p' "$(dirname "${BASH_SOURCE[0]}")/../../.claude/scripts/claude-hooks/guard_lib.sh" 2>/dev/null | head -1)"
    echo "🩺 guards doctor — repo: $_root"
    (
        cd "$_root" || exit 2
        _fail=0
        _ok()  { echo "OK    $1"; }
        _bad() { echo "FAIL  $1"; echo "      fix: $2"; _fail=1; }
        _d=.claude/scripts/claude-hooks
        if [ ! -d .claude ]; then
            echo "ℹ️  No .claude/ here (Claude not deployed): nothing to check"
            exit 0
        fi
        _missing=""; _noexec=""
        for _g in $_LLM_INIT_GUARD_FILES; do
            if [ ! -f "$_d/$_g" ]; then _missing="$_missing $_g"
            elif [ "$_g" != guard_lib.sh ] && [ ! -x "$_d/$_g" ]; then _noexec="$_noexec $_g"; fi
        done
        if [ -z "$_missing" ]; then _ok "guard hooks present ($_d)"
        else _bad "guard hooks missing:$_missing" "re-run llm-init"; fi
        if [ -z "$_noexec" ]; then _ok "guard hooks executable"
        else _bad "guard hooks not executable:$_noexec" "re-run llm-init (a hook that cannot run is a hook switched off)"; fi
        _ver="$(sed -n 's/^GUARD_VERSION=\([0-9]*\).*/\1/p' "$_d/guard_lib.sh" 2>/dev/null | head -1)"
        if [ -n "$_ver" ] && [ -n "$_src_ver" ] && [ "$_ver" -ge "$_src_ver" ] 2>/dev/null; then _ok "guard version $_ver (released $_src_ver)"
        elif [ -n "$_ver" ] && [ -z "$_src_ver" ]; then _ok "guard version $_ver (released version unknown here)"
        else _bad "guard version ${_ver:-none} is older than the released ${_src_ver:-version}" "re-run llm-init"; fi
        if command -v jq >/dev/null 2>&1 && [ -f .claude/settings.json ]; then
            _bad_allow="$(jq -r --argjson rm "$_LLM_INIT_CLAUDE_REMOVED_ALLOWS" '[(.permissions.allow // [])[] | select(. as $e | any($rm[]; . == $e))] | join(", ")' .claude/settings.json 2>/dev/null)"
            if [ -z "$_bad_allow" ]; then _ok ".claude/settings.json allow list has no entry that lets a session switch hooks off"
            else _bad ".claude/settings.json allows: $_bad_allow" "re-run llm-init (removes them), or remove them by hand"; fi
            _bad_local="$( [ -f .claude/settings.local.json ] && jq -r --argjson rm "$_LLM_INIT_CLAUDE_REMOVED_ALLOWS" '[(.permissions.allow // [])[] | select(. as $e | any($rm[]; . == $e))] | join(", ")' .claude/settings.local.json 2>/dev/null)"
            if [ -z "$_bad_local" ]; then _ok ".claude/settings.local.json allow list clean"
            else _bad ".claude/settings.local.json allows: $_bad_local" "remove them by hand (llm-init does not edit your local settings)"; fi
            _open="$(jq -r '[.hooks.PreToolUse[]? | .hooks[]?.command | select(test("(block_main_commits|require_impact_analysis|protect_guards|block_credential_read|block_credential_write)\\.sh")) | select(test("exit 2") | not)] | length' .claude/settings.json 2>/dev/null || echo 1)"
            _wired="$(jq -r '[.hooks.PreToolUse[]? | .hooks[]?.command | select(test("protect_guards\\.sh"))] | length' .claude/settings.json 2>/dev/null || echo 0)"
            if [ "$_open" = 0 ] && [ "${_wired:-0}" -ge 1 ]; then _ok "guard hooks wired to fail closed (missing, crashed or timed-out guard blocks)"
            else _bad "guard hooks not wired to fail closed, or protect_guards.sh not wired" "re-run llm-init (hooks: llm_settings wins)"; fi
            _asks="$(jq -r '[(.permissions.ask // [])[] | select(test("^(Edit|Write)\\(\\*\\*/\\.claude/(scripts|settings)"))] | length' .claude/settings.json 2>/dev/null || echo 0)"
            if [ "${_asks:-0}" -ge 4 ]; then _ok "Edit and Write on guard files and settings ask first"
            else _bad "no ask rules for Edit/Write on guard files and settings" "re-run llm-init"; fi
        else
            _bad "cannot read .claude/settings.json (jq missing or no file)" "install jq, then re-run llm-init"
        fi
        _hd="$(_llm_init_git_hooks_dir 2>/dev/null)"
        _nog=""
        for _h in pre-commit pre-merge-commit pre-push; do
            grep -q "llm-init-guard-version: ${_LLM_INIT_GUARD_BLOCK_VERSION}" "$_hd/$_h" 2>/dev/null && [ -x "$_hd/$_h" ] || _nog="$_nog $_h"
        done
        if [ -z "$_nog" ]; then _ok "git hooks enforce the default-branch and push rules ($_hd)"
        else _bad "git hooks lack the current llm-init guard:$_nog" "re-run llm-init"; fi
        if [ -n "$(git config --get core.hooksPath 2>/dev/null)" ]; then
            echo "INFO  core.hooksPath is set ($(git config --get core.hooksPath)); the guard is checked there"
        fi
        # Worktrees belong under the repo's own .claude/worktrees/ (LLMS-80, decision 59).
        # Inside the command substitution below: no case statement and no closing
        # parenthesis in comments, because bash 3.2, the macOS /bin/bash, would end the
        # substitution there (LLMS-81).
        _wt_main="$(git rev-parse --show-toplevel 2>/dev/null)"
        _wt_out="$(git worktree list --porcelain 2>/dev/null | sed -n 's/^worktree //p' \
            | while IFS= read -r _w; do
                  [ "$_w" = "$_wt_main" ] && continue
                  [ "${_w#"$_wt_main"/.claude/worktrees/}" != "$_w" ] || printf ' %s' "$_w"
              done)"
        if [ -n "$_wt_out" ]; then
            echo "WARN  worktrees outside .claude/worktrees/:$_wt_out"
            echo "      fix: when its branch is merged, remove it (git worktree remove <path>); create new ones under .claude/worktrees/"
        fi
        exit "$_fail"
    )
}

_llm_init_doctor_graphify() {
    local _target="${1:-.}" _root _fail=0 _hooks _n _self _miss _p _built _head _cnt _base
    _root="$(cd "$_target" 2>/dev/null && git rev-parse --show-toplevel 2>/dev/null)" || {
        echo "❌ doctor: '$_target' is not inside a git repository" >&2
        return 2
    }
    echo "🩺 graphify doctor — repo: $_root"
    (
        cd "$_root" || exit 2
        if _llm_init_llms_exempt; then
            echo "ℹ️  Work repo (FluenceEnergy/FITDevOps/aeses): graphify standard not applied"
            exit 0
        fi
        _ok()   { echo "OK    $1"; }
        _bad()  { echo "FAIL  $1"; echo "      fix: $2"; _fail=1; }
        if command -v graphify >/dev/null 2>&1; then _ok "graphify CLI on PATH"
        else _bad "graphify CLI not on PATH" "install graphify (uv tool install graphifyy), then re-run llm-init"; fi
        if [ -f graphify-out/graph.json ]; then _ok "graph built (graphify-out/graph.json)"
        else _bad "no graph (graphify-out/graph.json)" "run /graphify once in this repo"; fi
        if [ -f .graphifyignore ]; then _ok ".graphifyignore present"
        else _bad ".graphifyignore missing" "re-run llm-init (deploys the starter)"; fi
        if [ -f CLAUDE.md ] && grep -q '^## graphify[[:space:]]*$' CLAUDE.md; then _ok "CLAUDE.md has the ## graphify section"
        else _bad "CLAUDE.md has no ## graphify section" "re-run llm-init, or: graphify claude install"; fi
        if [ -f CLAUDE.md ] && grep -q 'Ask the knowledge graph first' CLAUDE.md && grep -q 'Let the graph learn' CLAUDE.md; then
            _ok "CLAUDE.md llm-init block has rules 8-9 (graph first, affected, save-result)"
        else _bad "CLAUDE.md llm-init block lacks the graph rules 8-9" "re-run llm-init"; fi
        if [ -f CLAUDE.md ] && grep -q 'graphify 0.8.40 tool bugs' CLAUDE.md; then
            _ok "CLAUDE.md llm-init block has rule 10 (graphify 0.8.40 bug workarounds)"
        else _bad "CLAUDE.md llm-init block lacks rule 10 (graphify 0.8.40 bug workarounds)" "re-run llm-init"; fi
        _n=0
        if [ -f .claude/settings.json ] && command -v jq >/dev/null 2>&1; then
            _n="$(jq '[.hooks.PreToolUse[]? | select((.matcher=="Bash" or .matcher=="Read|Glob") and (tostring|test("graphify-out/graph.json")))] | length' .claude/settings.json 2>/dev/null || echo 0)"
        elif [ -f .claude/settings.json ]; then
            _n="$(grep -c 'graphify-out/graph.json' .claude/settings.json || true)"
        fi
        if [ "${_n:-0}" -ge 2 ]; then _ok ".claude/settings.json has the graphify PreToolUse hooks (Bash, Read|Glob)"
        else _bad ".claude/settings.json lacks the graphify PreToolUse hooks" "re-run llm-init, or: graphify claude install"; fi
        _hooks="$(_llm_init_git_hooks_dir)"
        if grep -q 'graphify-hook-start' "$_hooks/post-commit" 2>/dev/null && grep -q 'graphify-checkout-hook-start' "$_hooks/post-checkout" 2>/dev/null; then
            _ok "git hooks post-commit and post-checkout run graphify ($_hooks)"
        else _bad "graphify git hooks missing in $_hooks" "graphify hook install (after the first /graphify)"; fi
        if grep -q 'llm-init-graphify-post-merge-start' "$_hooks/post-merge" 2>/dev/null; then
            _ok "git hook post-merge refreshes the graph after git pull"
        else _bad "no post-merge graph refresh in $_hooks (git pull leaves the graph stale)" "re-run llm-init"; fi
        # llm_settings itself graphs its own sources; every other repo must not.
        _self=false
        case "$(git config --get remote.origin.url 2>/dev/null | tr '[:upper:]' '[:lower:]')" in
            */llm_settings|*/llm_settings.git|*:llm_settings|*:llm_settings.git) _self=true ;;
        esac
        if $_self; then
            echo "INFO  llm_settings itself: its own sources belong in its graph (ignore-list and llm-init-node checks skipped)"
        else
            _miss=""
            for _p in $_LLM_INIT_GRAPHIFY_IGNORES; do
                grep -qxF -e "$_p" -e "/$_p" .graphifyignore 2>/dev/null || _miss="$_miss $_p"
            done
            if [ -z "$_miss" ]; then _ok ".graphifyignore lists every llm-init deployed path"
            else _bad ".graphifyignore misses llm-init paths:$_miss" "re-run llm-init (appends the missing lines)"; fi
        fi
        _miss=""
        set -f   # the patterns are globs: keep the shell from expanding them
        for _p in $_LLM_INIT_GRAPHIFY_CHANGELOG_IGNORES; do
            grep -qxF -e "$_p" .graphifyignore 2>/dev/null || _miss="$_miss $_p"
        done
        set +f
        if [ -z "$_miss" ]; then _ok ".graphifyignore skips changelogs (CHANGELOG*, CHANGES*, HISTORY*, any case)"
        else _bad ".graphifyignore lacks the changelog rule:$_miss" "re-run llm-init (appends the missing lines)"; fi
        if [ -f graphify-out/graph.json ] && command -v jq >/dev/null 2>&1; then
            # LLMS-64 bug 1: a semantic --update can empty the graph.
            _cnt="$(jq '.nodes | length' graphify-out/graph.json 2>/dev/null || echo 0)"
            if [ "${_cnt:-0}" -gt 0 ] 2>/dev/null; then _ok "graph not empty ($_cnt nodes)"
            else _bad "graph is empty (0 nodes)" "restore graphify-out from git or a backup, then graphify update . (never commit an emptied graph)"; fi
            if git ls-files --error-unmatch graphify-out/graph.json >/dev/null 2>&1; then
                _base="$(git show HEAD:graphify-out/graph.json 2>/dev/null | jq '.nodes | length' 2>/dev/null || echo 0)"
                if [ "${_base:-0}" -gt 0 ] && [ $(( _cnt * 100 )) -lt $(( _base * 80 )) ]; then
                    _bad "graph has $_cnt nodes, more than 20% below the committed graph ($_base)" "stop: restore graphify-out/graph.json from git unless an ignore rule changed"
                else _ok "node count $_cnt against the committed graph ($_base): within 20%"; fi
            else
                echo "INFO  graph.json is not committed here: no committed baseline for the node count (compare with your last report)"
            fi
            _n="$(jq '[.nodes[]? | (.source_file // "") | select(test("(^|/)(changelog|changes|history)[^/]*$"; "i"))] | length' graphify-out/graph.json 2>/dev/null || echo "?")"
            if [ "$_n" = "0" ]; then _ok "graph holds no changelog nodes"
            else _bad "graph holds $_n changelog node(s)" "re-run llm-init (adds the changelog rule and evicts nodes of ignored files; a plain graphify update keeps them)"; fi
            if ! $_self; then
                _n="$(jq --arg root "$PWD/" --arg list "$_LLM_INIT_GRAPHIFY_IGNORES" '
                    ($list | split(" ")) as $l
                    | [.nodes[]? | (.source_file // "") | ltrimstr($root) | ltrimstr("./")
                       | select(. as $s | any($l[]; . as $p | if ($p | endswith("/")) then ($s | startswith($p)) else $s == $p end))]
                    | length' graphify-out/graph.json 2>/dev/null || echo "?")"
                if [ "$_n" = "0" ]; then _ok "graph holds no nodes from llm-init deployed files"
                else _bad "graph holds $_n node(s) from llm-init deployed files" "re-run llm-init (adds the ignore lines and evicts nodes of ignored files; a plain graphify update keeps them)"; fi
            fi
            _n="$(jq '[(.links // .edges // [])[] | select(.confidence == "AMBIGUOUS")] | length' graphify-out/graph.json 2>/dev/null || echo "?")"
            if [ "$_n" = "0" ]; then _ok "graph has no AMBIGUOUS edges"
            else _bad "graph has $_n AMBIGUOUS edge(s)" "fix the source so the relation is explicit, then graphify update . (list them: jq on graphify-out/graph.json)"; fi
            _built="$(jq -r '.built_at_commit // .graph.built_at_commit // empty' graphify-out/graph.json 2>/dev/null)"
            _head="$(git rev-parse HEAD 2>/dev/null)"
            if [ -n "$_built" ] && [ "$_built" = "$_head" ]; then _ok "graph built from HEAD (${_head:0:8})"
            elif [ -n "$_built" ] && git cat-file -e "$_built^{commit}" 2>/dev/null && git diff --quiet "$_built" HEAD 2>/dev/null; then
                # graphify 0.8.40 leaves graph.json (and its stamp) untouched when a
                # rebuild finds the same topology, e.g. after a squash merge of
                # already-graphed content. Same tree = same graph.
                _ok "graph built from ${_built:0:8}, which has the same tree as HEAD (${_head:0:8})"
            else _bad "graph built from ${_built:0:8} but HEAD is ${_head:0:8}" "graphify update . (graphify keeps the old stamp when the code topology is unchanged; the graph is then current)"; fi
        elif [ -f graphify-out/graph.json ]; then
            _bad "jq not on PATH: graph content checks skipped" "install jq, then re-run the doctor"
        fi
        _n="$(ls graphify-out/memory 2>/dev/null | wc -l | tr -d ' ')"
        echo "INFO  saved results in graphify-out/memory: ${_n:-0}"
        # LLMS-64 bug 4: graphify's own hook log is shared and names no repo.
        if [ -r graphify-out/llm-init-post-merge.log ]; then
            _ok "per-repo rebuild log readable: graphify-out/llm-init-post-merge.log (last: $(grep -E '^[0-9]{4}-' graphify-out/llm-init-post-merge.log | tail -1 | cut -c1-24))"
        else
            echo "INFO  per-repo rebuild log graphify-out/llm-init-post-merge.log not written yet (first git pull writes it)"
        fi
        echo "INFO  graphify's commit/checkout log ~/.cache/graphify-rebuild.log is shared by every repo and names none (graphify 0.8.40)"
        exit "$_fail"
    )
}

_llm_init_persona_detect() {
    local _email _url _p _repo _owner _host
    _email="$(git config user.email 2>/dev/null | tr '[:upper:]' '[:lower:]')"
    case "$_email" in
        *@fluenceenergy.com)                              echo "work git-email"; return 0 ;;
        *+agentshroud-ai@users.noreply.github.com|agentshroud.ai@gmail.com)
                                                          echo "agentshroud git-email"; return 0 ;;
        # therealidallasj (was therealidallasj-bot): match the account id, which a rename keeps.
        261914081+*@users.noreply.github.com)             echo "labs git-email"; return 0 ;;
    esac
    _url="$(git config --get remote.origin.url 2>/dev/null | tr '[:upper:]' '[:lower:]')"
    [ -n "$_url" ] || return 0
    _host=""
    case "$_url" in
        git@*:*) _host="${_url#git@}"; _host="${_host%%:*}" ;;
        ssh://*) _host="${_url#ssh://}"; _host="${_host#*@}"; _host="${_host%%[:/]*}" ;;
    esac
    case "$_host" in
        github-work) echo "work git-origin"; return 0 ;;
        github-as)   echo "agentshroud git-origin"; return 0 ;;
        github-labs) echo "labs git-origin"; return 0 ;;
    esac
    _p="${_url%.git}"; _p="${_p%/}"; _p="${_p//://}"
    _repo="${_p##*/}"; _p="${_p%/*}"; _owner="${_p##*/}"
    case "$_owner/$_repo" in
        idallasjlabs/agentshroud*|agentshroud-ai/*)      echo "agentshroud git-origin" ;;
        idallasjlabs/*|therealidallasj/*|therealidallasj-bot/*|brettg2018/matic|idallasj/pke)
                                                          echo "labs git-origin" ;;
        fluenceenergy/*|fitdevops/*|aeses/*|idallasj/*)   echo "work git-origin" ;;
    esac
}

# _llm_init_persona_resolve <flag: work|personal|""> — prints "<persona> <source>"
# or nothing.
_llm_init_persona_resolve() {
    local _flag="${1:-}" _det _m
    _det="$(_llm_init_persona_detect)"
    case "$_flag" in
        work) echo "work flag"; return 0 ;;
        personal)
            case "$_det" in agentshroud*) echo "agentshroud flag" ;; *) echo "labs flag" ;; esac
            return 0 ;;
    esac
    if [ -f .llm_settings/repo-persona ]; then
        _m="$(grep -v '^#' .llm_settings/repo-persona | tr -d '[:space:]' | head -c 20)"
        case "$_m" in work|labs|agentshroud) echo "$_m marker"; return 0 ;; esac
    fi
    [ -n "$_det" ] && echo "$_det"
    return 0
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_render_mcp [--dry-run]
#
# Reads .llm_settings/repo-tenants (in the current directory) and filters the
# three agent MCP registry files to retain only the selected atlassian-* entries.
# Non-atlassian entries (github, aws-api, xmind, etc.) are always preserved.
#
# Requires: jq (for .mcp.json / .gemini/settings.json); awk for .codex/config.toml.
# If jq is absent, JSON files are left unfiltered with a warning.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_render_mcp() {
    local _dry_run="${1:-false}"
    local _mcp_marker=".llm_settings/repo-mcp-servers"
    local _tenant_marker=".llm_settings/repo-tenants"

    # ── Decide filtering mode ─────────────────────────────────────────
    # If repo-mcp-servers exists → explicit server selection (new mode).
    # Otherwise fall back to Atlassian-only tenant filtering (legacy mode).

    if [ -f "$_mcp_marker" ]; then
        # ── NEW MODE: explicit MCP server selection ───────────────────
        local -a _selected_names=()
        while IFS= read -r _line; do
            _line="${_line%%#*}"           # strip inline comments
            _line="${_line//[[:space:]]/}" # strip whitespace
            [ -z "$_line" ] && continue
            _line="$(_llm_init_mcp_canon "$_line")"
            case " ${_selected_names[*]-} " in *" $_line "*) continue ;; esac   # old + new name → one entry
            _selected_names+=("$_line")
        done < "$_mcp_marker"

        # Map short names → JSON keys and TOML keys
        local -a _json_keys=()
        local -a _toml_keys=()
        local _sn _jk _tk
        local _gmail_selected=false
        for _sn in "${_selected_names[@]}"; do
            case "$_sn" in
                github-fluence)        _jk="github-fluence";            _tk="github-fluence" ;;
                github-agentshroud)    _jk="github-agentshroud";        _tk="github-agentshroud" ;;
                github-labs)           _jk="github-labs";               _tk="github-labs" ;;
                aws)                   _jk="awslabs.aws-api-mcp-server"; _tk="awslabs.aws-api-mcp-server" ;;
                xmind)                 _jk="xmind";                     _tk="xmind" ;;
                safari)                _jk="safari";                    _tk="safari" ;;
                home-assistant)        _jk="home-assistant";            _tk="home-assistant" ;;
                devonthink)            _jk="devonthink";                _tk="devonthink" ;;
                atlassian-fluence)     _jk="atlassian-fluence";         _tk="atlassian-fluence" ;;
                atlassian-agentshroud) _jk="atlassian-agentshroud";     _tk="atlassian-agentshroud" ;;
                atlassian-labs)        _jk="atlassian-labs";            _tk="atlassian-labs" ;;
                macuse) continue ;;  # global user-scope registration (_llm_init_ensure_macuse) — no per-repo file entry
                gmail) _gmail_selected=true; continue ;;  # generated per account (_llm_init_render_gmail) — no static entry
                twg) continue ;;  # global per-machine CLI, not an MCP server (_llm_init_check_twg) — no per-repo file entry
                *) echo "   ⚠️  [render-mcp] Unknown server '$_sn' in $_mcp_marker — skipping" >&2; continue ;;
            esac
            _json_keys+=("$_jk")
            _toml_keys+=("$_tk")
        done

        local _keys_str="${_selected_names[*]}"

        if [ "$_dry_run" = "true" ]; then
            echo "   ℹ️  [dry-run] Would render MCP configs (explicit selection): ${_keys_str}"
            $_gmail_selected && _llm_init_render_gmail true
            return 0
        fi

        echo "   🎛️  Rendering MCP configs — selected server(s): ${_keys_str}"

        # ── Filter JSON files with jq ─────────────────────────────────
        if command -v jq >/dev/null 2>&1; then
            if [ ${#_json_keys[@]} -eq 0 ] && ! $_gmail_selected; then
                echo "   ⚠️  [render-mcp] No valid servers selected — JSON files left unchanged" >&2
            else
                local _keys_json="[]"   # gmail-only selection: keep nothing static; gmail-* are added below
                if [ ${#_json_keys[@]} -gt 0 ]; then
                    _keys_json="$(printf '"%s",' "${_json_keys[@]}")"
                    _keys_json="[${_keys_json%,}]"
                fi
                # Keep ONLY entries whose key is in the explicit selection
                local _jq_filter='.mcpServers |= with_entries(select(.key as $k | $keep | any(. == $k)))'
                local _jf _tmp _err
                for _jf in ".mcp.json" ".gemini/settings.json" ".github/mcp.json"; do
                    if [ -f "$_jf" ]; then
                        # Validate JSON before filtering
                        if ! jq empty "$_jf" 2>/dev/null; then
                            echo "   ⚠️  [render-mcp] $_jf is not valid JSON — skipping filter" >&2
                            continue
                        fi
                        _tmp="${_jf}.rnd.$$"
                        _err="${_jf}.err.$$"
                        if jq --argjson keep "$_keys_json" "$_jq_filter" "$_jf" > "$_tmp" 2>"$_err"; then
                            # Validate jq output before overwriting
                            if jq empty "$_tmp" 2>/dev/null; then
                                # Use \mv -f to bypass 'mv -i' aliases (common in interactive shells)
                                \mv -f "$_tmp" "$_jf"
                                rm -f "$_err"
                                echo "      ✅ $_jf"
                            else
                                rm -f "$_tmp"
                                echo "   ❌ [render-mcp] jq produced invalid JSON for $_jf" >&2
                                [ -s "$_err" ] && cat "$_err" >&2
                                rm -f "$_err"
                            fi
                        else
                            rm -f "$_tmp"
                            echo "   ❌ [render-mcp] jq filter failed for $_jf — file unchanged" >&2
                            [ -s "$_err" ] && cat "$_err" >&2
                            rm -f "$_err"
                        fi
                    fi
                done
            fi
        else
            echo "   ⚠️  [render-mcp] jq not found — .mcp.json, .gemini/settings.json, and .github/mcp.json unfiltered" >&2
            echo "   ⚠️              Install jq for full per-server filtering" >&2
        fi

        # ── Filter TOML with awk — ALL [mcp_servers.*] sections ───────
        local _tf=".codex/config.toml"
        if [ -f "$_tf" ]; then
            local _toml_str="${_toml_keys[*]:-}"
            local _tmp="${_tf}.rnd.$$"
            # Handles [mcp_servers.key] (codex >= 0.154) and legacy [[mcp_servers.key]],
            # bare and quoted keys ("awslabs.aws-api-mcp-server"), and .env sub-tables.
            awk -v keep="$_toml_str" '
                BEGIN {
                    n = split(keep, arr, " ")
                    for (i = 1; i <= n; i++) keep_set[arr[i]] = 1
                    in_skip = 0
                }
                function out(line) { while (blank > 0) { print ""; blank-- } print line }
                function server_key(line,    k) {
                    k = line
                    sub(/^\[+mcp_servers\./, "", k)
                    sub(/\]+.*$/, "", k)
                    gsub(/"/, "", k)
                    return k
                }
                # Sub-table of a server (e.g. [mcp_servers.xmind.env] or
                # [mcp_servers."a.b".env]) — quoted keys hide their dots, so a
                # sub-table is: (quoted or dotless key) followed by ".something"
                /^\[mcp_servers\.("[^"]+"|[A-Za-z0-9_-]+)\.[A-Za-z0-9_.-]+\]/ {
                    if (!in_skip) out($0)
                    next
                }
                # Server header: single or double brackets, quoted or bare key
                /^\[+mcp_servers\.("[^"]+"|[A-Za-z0-9_-]+)\]+/ {
                    in_skip = (server_key($0) in keep_set) ? 0 : 1
                    if (!in_skip) out($0)
                    next
                }
                /^\[/ {
                    in_skip = 0
                    out($0)
                    next
                }
                # Blank lines wait for the next kept line: a dropped last server leaves no trailing blank
                !in_skip && /^[[:space:]]*$/ { blank++; next }
                !in_skip { out($0) }
            ' "$_tf" > "$_tmp" && \mv -f "$_tmp" "$_tf" && echo "      ✅ $_tf" || {
                rm -f "$_tmp"
                echo "   ⚠️  [render-mcp] awk filter failed for $_tf — file unchanged" >&2
            }
        fi

        # ── Reconcile .claude/settings.local.json ─────────────────────
        # Ensure selected servers are enabled (not in disabledMcpjsonServers)
        # and enabledMcpjsonServers reflects the current live .mcp.json keys.
        # ── Gmail: one generated entry per account (after filtering, before reconcile) ──
        if $_gmail_selected; then
            _llm_init_render_gmail "$_dry_run"
            _json_keys+=(${_LLM_INIT_GMAIL_KEYS[@]+"${_LLM_INIT_GMAIL_KEYS[@]}"})
        fi

        _llm_init_reconcile_settings_local "$_dry_run" ${_json_keys[@]+"${_json_keys[@]}"}

    else
        # ── LEGACY MODE: Atlassian-only tenant filtering ──────────────
        # repo-mcp-servers absent; filter only atlassian-* entries using repo-tenants.
        # All non-Atlassian servers are preserved unchanged (backward compatible).

        local -a _active_keys=()
        if [ -f "$_tenant_marker" ]; then
            while IFS= read -r _line; do
                _line="${_line%%#*}"           # strip inline comments
                _line="${_line//[[:space:]]/}" # strip whitespace
                [ -z "$_line" ] && continue
                case "$_line" in
                    fluenceenergy)   _active_keys+=("atlassian-fluence") ;;
                    therealidallasj|idallasjlabs) _active_keys+=("atlassian-labs") ;;
                    agentshroudai)   _active_keys+=("atlassian-agentshroud") ;;
                    *) echo "   ⚠️  [render-mcp] Unknown tenant '$_line' in $_tenant_marker — skipping" >&2 ;;
                esac
            done < "$_tenant_marker"
        fi
        [ ${#_active_keys[@]} -eq 0 ] && _active_keys=("atlassian-fluence")  # safe default

        local _keys_str="${_active_keys[*]}"

        if [ "$_dry_run" = "true" ]; then
            echo "   ℹ️  [dry-run] Would render MCP configs (Atlassian tenant filter): ${_keys_str}"
            return 0
        fi

        echo "   🎛️  Rendering MCP configs — active tenant(s): ${_keys_str}"

        # ── Filter JSON files with jq ─────────────────────────────────
        if command -v jq >/dev/null 2>&1; then
            local _keys_json
            _keys_json="$(printf '"%s",' "${_active_keys[@]}")"
            _keys_json="[${_keys_json%,}]"
            local _jq_filter
            _jq_filter='.mcpServers |= with_entries(select(
                (.key | startswith("atlassian-") | not) or
                (.key as $k | $keep | any(. == $k))
            ))'
            local _jf _tmp _err
            for _jf in ".mcp.json" ".gemini/settings.json" ".github/mcp.json"; do
                if [ -f "$_jf" ]; then
                    # Validate JSON before filtering
                    if ! jq empty "$_jf" 2>/dev/null; then
                        echo "   ⚠️  [render-mcp] $_jf is not valid JSON — skipping filter" >&2
                        continue
                    fi
                    _tmp="${_jf}.rnd.$$"
                    _err="${_jf}.err.$$"
                    if jq --argjson keep "$_keys_json" "$_jq_filter" "$_jf" > "$_tmp" 2>"$_err"; then
                        # Validate jq output before overwriting
                        if jq empty "$_tmp" 2>/dev/null; then
                            # Use \mv -f to bypass 'mv -i' aliases (common in interactive shells)
                            \mv -f "$_tmp" "$_jf"
                            rm -f "$_err"
                            echo "      ✅ $_jf"
                        else
                            rm -f "$_tmp"
                            echo "   ❌ [render-mcp] jq produced invalid JSON for $_jf" >&2
                            [ -s "$_err" ] && cat "$_err" >&2
                            rm -f "$_err"
                        fi
                    else
                        rm -f "$_tmp"
                        echo "   ❌ [render-mcp] jq filter failed for $_jf — file unchanged" >&2
                        [ -s "$_err" ] && cat "$_err" >&2
                        rm -f "$_err"
                    fi
                fi
            done
        else
            echo "   ⚠️  [render-mcp] jq not found — .mcp.json, .gemini/settings.json, and .github/mcp.json unfiltered" >&2
            echo "   ⚠️              Install jq for full per-tenant filtering" >&2
        fi

        # ── Filter TOML — only atlassian-* sections (legacy behavior) ─
        local _tf=".codex/config.toml"
        if [ -f "$_tf" ]; then
            local _tmp="${_tf}.rnd.$$"
            # Handles [mcp_servers.atlassian-*] (codex >= 0.154) and legacy [[...]]
            awk -v keep="$_keys_str" '
                BEGIN {
                    n = split(keep, arr, " ")
                    for (i = 1; i <= n; i++) keep_set[arr[i]] = 1
                    in_skip = 0
                }
                function out(line) { while (blank > 0) { print ""; blank-- } print line }
                /^\[mcp_servers\.atlassian-[A-Za-z_-]+\.[A-Za-z0-9_.-]+\]/ {
                    if (!in_skip) out($0)
                    next
                }
                /^\[+mcp_servers\.atlassian-[A-Za-z_-]+\]+/ {
                    key = $0
                    sub(/^\[+mcp_servers\./, "", key)
                    sub(/\]+.*$/, "", key)
                    in_skip = (key in keep_set) ? 0 : 1
                    if (!in_skip) out($0)
                    next
                }
                /^\[/ {
                    in_skip = 0
                    out($0)
                    next
                }
                # Blank lines wait for the next kept line: a dropped last server leaves no trailing blank
                !in_skip && /^[[:space:]]*$/ { blank++; next }
                !in_skip { out($0) }
            ' "$_tf" > "$_tmp" && \mv -f "$_tmp" "$_tf" && echo "      ✅ $_tf" || {
                rm -f "$_tmp"
                echo "   ⚠️  [render-mcp] awk filter failed for $_tf — file unchanged" >&2
            }
        fi
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_codex_has_mcp <name>
#
# Returns 0 when Codex's user config (${CODEX_HOME:-~/.codex}/config.toml) has
# an [mcp_servers.<name>] (or [mcp_servers."<name>"]) table. Reads the file
# only: running `codex mcp get` starts the codex binary, which raises a macOS
# security prompt on every llm-init run. Sub-tables such as
# [mcp_servers.<name>.env] and longer names such as <name>-x do not match.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_codex_has_mcp() {
    local _cfg="${CODEX_HOME:-$HOME/.codex}/config.toml"
    [ -f "$_cfg" ] || return 1
    grep -Eq "^[[:space:]]*\[mcp_servers\.(\"$1\"|$1)\][[:space:]]*(#.*)?$" "$_cfg"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_ensure_macuse <dry_run>
#
# macuse (https://macuse.app/) is a single macOS native-app MCP server. Unlike
# every other --mcp value it has no per-repo .mcp.json / .gemini/settings.json /
# .codex/config.toml entry — it registers once, globally, per machine via each
# CLI's own `mcp add --scope user` command. This function is idempotent (safe
# to call on every llm-init run) and macOS-only; it no-ops elsewhere.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_ensure_macuse() {
    local _dry_run="${1:-false}"
    local _bin="/Applications/Macuse.app/Contents/MacOS/macuse"

    if [ "$(uname -s)" != "Darwin" ]; then
        echo "   ℹ️  [macuse] Not on macOS — skipping (macuse is a macOS-only app)"
        return 0
    fi

    if [ ! -x "$_bin" ]; then
        echo "   ⚠️  [macuse] Not installed — skipping. Download from https://macuse.app/" >&2
        return 0
    fi

    echo "   🧩 macuse (global user-scope MCP registration)"

    # claude
    if command -v claude >/dev/null 2>&1; then
        if claude mcp list 2>/dev/null | grep -q '^macuse:'; then
            echo "      ✅ claude: already registered"
        elif [ "$_dry_run" = "true" ]; then
            echo "      ℹ️  [dry-run] Would run: claude mcp add --scope user macuse -- $_bin mcp"
        elif claude mcp add --scope user macuse -- "$_bin" mcp >/dev/null 2>&1; then
            echo "      ✅ claude: registered"
        else
            echo "      ⚠️  claude: registration failed" >&2
        fi
    else
        echo "      ⚠️  claude not found on PATH — skipping" >&2
    fi

    # gemini
    if command -v gemini >/dev/null 2>&1; then
        if gemini mcp list 2>/dev/null | grep -qi 'macuse'; then
            echo "      ✅ gemini: already registered"
        elif [ "$_dry_run" = "true" ]; then
            echo "      ℹ️  [dry-run] Would run: gemini mcp add --scope user macuse $_bin mcp"
        elif gemini mcp add --scope user macuse "$_bin" mcp >/dev/null 2>&1; then
            echo "      ✅ gemini: registered"
        else
            echo "      ⚠️  gemini: registration failed (or already present — 'gemini mcp list' syntax unverified)" >&2
        fi
    else
        echo "      ⚠️  gemini not found on PATH — skipping" >&2
    fi

    # codex (no --scope flag — mcp add is always global). Read config.toml first:
    # starting the codex binary is what raises the macOS "codex" security prompt.
    if command -v codex >/dev/null 2>&1; then
        if _llm_init_codex_has_mcp macuse || codex mcp get macuse >/dev/null 2>&1; then
            echo "      ✅ codex: already registered"
        elif [ "$_dry_run" = "true" ]; then
            echo "      ℹ️  [dry-run] Would run: codex mcp add macuse -- $_bin mcp"
        elif codex mcp add macuse -- "$_bin" mcp >/dev/null 2>&1; then
            echo "      ✅ codex: registered"
        else
            echo "      ⚠️  codex: registration failed" >&2
        fi
    else
        echo "      ⚠️  codex not found on PATH — skipping" >&2
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_bounded <seconds> <command...>
#
# Runs an external CLI with stdin closed and a hard time limit, so a stalled
# network call (twg / sf) can never hang llm-init. Pure bash (macOS has no
# `timeout`). stdout/stderr pass through; the exit status is the command's, or
# 124 if it was killed for exceeding the limit.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_bounded() {
    local _secs="$1"; shift
    local _flag
    _flag="$(mktemp "${TMPDIR:-/tmp}/llm-init-bounded.XXXXXX")" || { "$@" </dev/null; return $?; }
    "$@" </dev/null &
    local _pid=$!
    ( sleep "$_secs"; if kill "$_pid" 2>/dev/null; then : > "$_flag.timeout"; fi ) >/dev/null 2>&1 &
    local _wd=$!
    local _rc=0
    wait "$_pid" 2>/dev/null || _rc=$?
    kill "$_wd" 2>/dev/null
    wait "$_wd" 2>/dev/null || true
    if [ -f "$_flag.timeout" ]; then _rc=124; fi
    rm -f "$_flag" "$_flag.timeout"
    return "$_rc"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_mcp_context [server...]
#
# Classifies an (already group-expanded) MCP server selection so the twg / sf
# auth checks know which account scope the repo belongs to. Prints one of:
#   fluence   — only Fluence servers (github-fluence / atlassian-fluence)
#   personal  — only personal servers (github, *-idallasj, *-agentshroud)
#   mixed     — both (e.g. --mcp all)
#   none      — neither (neutral servers like aws/xmind/safari/twg only)
# Derived from the selection rather than stored, so the marker file format and
# the --mcp group definitions stay unchanged.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_mcp_context() {
    local _s _fl=false _pe=false
    for _s in "$@"; do
        case "$_s" in
            github-fluence|atlassian-fluence)
                _fl=true ;;
            github|github-idallasj|github-labs|github-agentshroud|atlassian-idallasj|atlassian-labs|atlassian-agentshroud)
                _pe=true ;;
        esac
    done
    if $_fl && $_pe; then echo "mixed"
    elif $_fl; then echo "fluence"
    elif $_pe; then echo "personal"
    else echo "none"
    fi
}

# _llm_init_email_scope <email>
# Prints "fluence" if the address is on the Fluence domain, else "personal".
# Domain is overridable via LLM_INIT_FLUENCE_EMAIL_DOMAIN. Exact-domain match
# (case-insensitive) so look-alike domains are NOT treated as Fluence.
_llm_init_email_scope() {
    local _email _domain _want
    _email="$(printf '%s' "${1:-}" | tr '[:upper:]' '[:lower:]')"
    _domain="${_email##*@}"
    _want="$(printf '%s' "${LLM_INIT_FLUENCE_EMAIL_DOMAIN:-fluenceenergy.com}" | tr '[:upper:]' '[:lower:]')"
    if [ "$_domain" = "$_want" ]; then echo "fluence"; else echo "personal"; fi
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_check_twg <dry_run> [context]
#
# Atlassian Teamwork Graph CLI (https://teamwork-graph.atlassian.com/cli) is a
# single native binary, installed once per machine via its own OAuth 2.1 login
# flow — it is NOT an MCP server and has no per-repo .mcp.json /
# .gemini/settings.json / .codex/config.toml / .github/mcp.json entry. It ships
# its own "skills" that its installer drops into the GLOBAL ~/.agents/skills
# (read by Codex, Gemini CLI, GitHub Copilot, Cursor, Rovo Dev) and
# ~/.claude/skills (Claude Code) — distinct from the per-repo .claude/skills/
# this script manages, so there is nothing to rsync or convert here.
#
# This function only detects/reports status — it never runs the installer or
# logs in, since first-time setup requires a controlling terminal for OAuth
# consent. Idempotent (safe to call on every llm-init run).
#
# Account separation: twg holds ONE login per machine, and Fluence and personal
# Atlassian accounts must never be mixed. With context fluence|personal the
# logged-in account's email domain must match the repo scope; on mismatch it
# warns loudly and tells the user to re-authenticate. It never switches
# accounts and never fails llm-init (always returns 0). With context mixed
# (--mcp all) one login cannot satisfy both scopes, so it only reports which
# scope is active.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_check_twg() {
    local _dry_run="${1:-false}"
    local _ctx="${2:-none}"

    if ! command -v twg >/dev/null 2>&1; then
        echo "   ⚠️  [twg] Not installed — skipping. Install with:" >&2
        echo "       curl -fsSL --retry 2 https://teamwork-graph.atlassian.com/cli/install | bash" >&2
        echo "       (or paste into any agent: Install/setup TWG using https://teamwork-graph.atlassian.com/cli/AGENTS.md)" >&2
        return 0
    fi

    if [ "$_dry_run" = "true" ]; then
        echo "   ℹ️  [dry-run] Would run: twg doctor; twg whoami (account-scope check: ${_ctx})"
        return 0
    fi

    echo "   🧩 twg (Atlassian Teamwork Graph CLI, global per-machine install)"
    local _rc=0
    _llm_init_bounded "${LLM_INIT_CHECK_TIMEOUT:-20}" twg doctor >/dev/null 2>&1 || _rc=$?
    if [ "$_rc" -eq 0 ]; then
        echo "      ✅ twg doctor: passed"
    elif [ "$_rc" -eq 124 ]; then
        echo "      ⚠️  twg doctor: timed out after ${LLM_INIT_CHECK_TIMEOUT:-20}s — skipping twg checks (network?)" >&2
        return 0
    else
        echo "      ⚠️  twg doctor: reported issues — run 'twg doctor' directly for details" >&2
    fi

    [ "$_ctx" = "none" ] && return 0

    local _email _scope _who
    _rc=0
    _who="$(_llm_init_bounded "${LLM_INIT_CHECK_TIMEOUT:-20}" twg whoami 2>/dev/null)" || _rc=$?
    if [ "$_rc" -eq 124 ]; then
        echo "      ⚠️  twg whoami: timed out after ${LLM_INIT_CHECK_TIMEOUT:-20}s — account scope not verified" >&2
        return 0
    fi
    _email="$(printf '%s\n' "$_who" | sed -n 's/^[[:space:]]*Email:[[:space:]]*//p' | head -1)"
    if [ -z "$_email" ]; then
        echo "      ⚠️  twg: not authenticated. Run 'twg setup' in your own terminal (interactive browser login)" >&2
        echo "         using the ${_ctx/mixed/correct} Atlassian account for this repo." >&2
        return 0
    fi
    _scope="$(_llm_init_email_scope "$_email")"

    case "$_ctx" in
        mixed)
            echo "      ℹ️  twg account: ${_email} (${_scope} scope). This repo is mixed (fluence + personal):"
            echo "         one twg login serves both — confirm it is the right account before each twg use."
            ;;
        fluence|personal)
            if [ "$_scope" = "$_ctx" ]; then
                echo "      ✅ twg account: ${_email} (${_scope}) matches this repo's ${_ctx} scope"
            else
                echo "      ❌ twg account MISMATCH: logged in as ${_email} (${_scope}) but this repo is ${_ctx}-scoped." >&2
                echo "         Fluence and personal Atlassian accounts are not mixed. Do NOT use twg here until you" >&2
                echo "         re-authenticate with the ${_ctx} account: run 'twg setup' in your own terminal." >&2
            fi
            ;;
    esac
    return 0
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_check_sf <dry_run> [context]
#
# Salesforce CLI (sf) auth status for the Fluence org (alias ${SFQ_ORG:-fluence},
# Entra SSO login). Read-only: never logs in or opens a browser — when the org is
# not connected it prints the exact login command for the user to run. The org is
# Fluence-only, so a personal-scope repo skips the check. sf is provisioned via
# Nix/Home Manager; no install hint is given. Always returns 0.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_check_sf() {
    local _dry_run="${1:-false}"
    local _ctx="${2:-none}"
    local _org="${SFQ_ORG:-fluence}"
    local _url="${SFQ_INSTANCE_URL:-https://na2btfluence.my.salesforce.com}"

    case "$_ctx" in
        none) return 0 ;;
        personal)
            echo "   ℹ️  [sf] Skipped — Salesforce org '${_org}' is Fluence-only and this repo is personal-scoped."
            return 0 ;;
    esac

    if ! command -v sf >/dev/null 2>&1; then
        echo "   ⚠️  [sf] Salesforce CLI not found on PATH — skipping (provision via Nix/Home Manager)." >&2
        return 0
    fi

    if [ "$_dry_run" = "true" ]; then
        echo "   ℹ️  [dry-run] Would run: sf org display -o ${_org} --json"
        return 0
    fi

    echo "   🧩 sf (Salesforce CLI, org '${_org}')"
    local _status _json _rc=0
    _json="$(_llm_init_bounded "${LLM_INIT_CHECK_TIMEOUT:-20}" sf org display -o "$_org" --json 2>/dev/null)" || _rc=$?
    if [ "$_rc" -eq 124 ]; then
        echo "      ⚠️  sf org display: timed out after ${LLM_INIT_CHECK_TIMEOUT:-20}s — auth status not verified" >&2
        return 0
    fi
    _status="$(printf '%s' "$_json" \
        | python3 -c 'import json,sys; print(json.load(sys.stdin).get("result",{}).get("connectedStatus",""))' 2>/dev/null || true)"
    if [ "$_status" = "Connected" ]; then
        echo "      ✅ sf org '${_org}': Connected"
    else
        echo "      ⚠️  sf org '${_org}': not authenticated (${_status:-no saved login}). Authorize with:" >&2
        echo "         sf org login web -a ${_org} --instance-url ${_url}" >&2
        echo "         (Entra SSO, interactive — run it in your own terminal)" >&2
    fi
    return 0
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_normalize_md <src_file> <out_file>
#
# Normalizes a markdown file for the Gemini agent loader: strips a UTF-8 BOM,
# converts CRLF to LF, and drops leading blank lines. Gemini's frontmatter
# regex (^---) fails on a BOM and on blank lines before the fence; CRLF is
# tolerated by Gemini but normalized here so downstream awk/grep is exact.
# (gemini-cli packages/core/src/agents/agentLoader.ts + skillLoader.ts:34)
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_normalize_md() {
    local _src="$1" _out="$2"
    local _bom
    _bom="$(printf '\357\273\277')"
    sed "1s/^${_bom}//" "$_src" | sed $'s/\r$//' | awk 'p||NF{p=1; print}' > "$_out"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_gemini_excluded <name>
#
# Returns 0 if <name> is listed in .llm_settings/gemini-agent-exclude.txt
# (reference material that must not be deployed as an invocable agent).
# Checked against the deployed agent name; comments/blank lines ignored.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_gemini_excluded() {
    local _name="$1"
    local _list=".llm_settings/gemini-agent-exclude.txt"
    [ -f "$_list" ] || return 1
    grep -v '^[[:space:]]*#' "$_list" | grep -qxF "$_name"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_convert_for_gemini <src_file> <dest_dir> [override_name]
#
# Writes a Gemini CLI-compatible agent file to dest_dir. Gemini validates
# frontmatter with a STRICT zod schema (unknown keys are rejected):
# localAgentSchema in packages/core/src/agents/agentLoader.ts (v0.59.0,
# lines 92-116). Accepted keys: kind, name, description, display_name,
# tools, mcp_servers, model, temperature, max_turns, timeout_mins.
# We emit only name + description; every other source key is preserved as
# a YAML comment inside the frontmatter (js-yaml discards comments before
# validation, so they are safe).
#   - name must match ^[a-z0-9-_]+$ (digit-prefixed names are rewritten)
#   - file must start with --- at byte 0 (no BOM, no leading blanks)
#   - No README.md in the agents directory
#
# Hosts run different Gemini CLI versions (e.g. 0.46.0 vs 0.59.0): the name+description-only
# frontmatter is accepted by every strict-schema version. Hosts whose CLI cannot load
# .gemini/agents/ at all can set LLM_INIT_GEMINI_AGENTS=off — the agent files are then skipped and
# the .gemini/commands/*.toml slash commands provide the same capabilities (a command whose name
# matches a .agents/skills skill is dropped: Gemini serves that skill as the slash command).
#
# <src_file>     : source .md file (agent stub or SKILL.md)
# <dest_dir>     : target directory (e.g. .gemini/agents)
# [override_name]: use this as the agent name instead of deriving from filename
#                  (needed for skills whose filename is always SKILL.md)
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_convert_for_gemini() {
    local src_file="$1"
    local dest_dir="$2"
    local override_name="${3:-}"

    local filename agent_name dest_file desc body existing_desc

    # Per-host opt-out for Gemini CLI versions without subagent support (commands still deploy).
    [ "${LLM_INIT_GEMINI_AGENTS:-on}" = "off" ] && return 0

    filename=$(basename "$src_file")

    # Skip README
    [[ "$filename" == "README.md" ]] && return 0

    # Derive agent name from override or filename
    if [[ -n "$override_name" ]]; then
        agent_name="$override_name"
    else
        agent_name="${filename%.md}"
    fi

    # Enforce Gemini's name slug: ^[a-z0-9-_]+$ (agentLoader.ts:96)
    agent_name="$(printf '%s' "$agent_name" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9_-]/-/g')"

    # Rewrite names starting with a digit (e.g. 8d → eightd)
    if [[ "$agent_name" =~ ^[0-9] ]]; then
        case "${agent_name:0:1}" in
            0) agent_name="zero${agent_name:1}" ;;
            1) agent_name="one${agent_name:1}"  ;;
            2) agent_name="two${agent_name:1}"  ;;
            3) agent_name="three${agent_name:1}";;
            4) agent_name="four${agent_name:1}" ;;
            5) agent_name="five${agent_name:1}" ;;
            6) agent_name="six${agent_name:1}"  ;;
            7) agent_name="seven${agent_name:1}";;
            8) agent_name="eight${agent_name:1}";;
            9) agent_name="nine${agent_name:1}" ;;
        esac
    fi

    dest_file="${dest_dir}/${agent_name}.md"

    # Normalize BEFORE the frontmatter gate: a BOM, CRLF, or leading blank line
    # would silently misroute a frontmattered file to the no-frontmatter branch,
    # which then concatenates a second --- block — the exact failure Gemini
    # reports as "Missing mandatory YAML frontmatter" or garbage descriptions.
    local _norm
    _norm="$(mktemp "${TMPDIR:-/tmp}/llm-init-gemini.XXXXXX")"
    _llm_init_normalize_md "$src_file" "$_norm"

    local _weak_reason=""

    if head -1 "$_norm" | grep -q '^---$'; then
        # File has frontmatter — extract description, keep other keys as comments
        # description may span multiple lines (YAML block scalar with >)
        # Note: awk's END block runs even after exit, so use a printed flag to avoid double output
        existing_desc=$(awk '
            BEGIN{f=0; in_desc=0; line=""; done=0}
            /^---$/{f++; next}
            f==1 && /^description:/{
                in_desc=1
                sub(/^description:[[:space:]]*/,"")
                sub(/^[>|][[:space:]]*/,"")
                line=$0
                next
            }
            f==1 && in_desc && /^[[:space:]]/{
                sub(/^[[:space:]]*/,"")
                line=line " " $0
                next
            }
            f==1 && in_desc && !done{ done=1; print line; exit }
            f==2 && in_desc && !done{ done=1; print line; exit }
            END{ if(in_desc && !done && line!="") print line }
        ' "$_norm")

        # Preserve every non-name/description source key as a YAML comment
        # (js-yaml strips comments before zod validation — verified safe).
        # Continuation/list lines under a preserved key are commented too.
        local extra_keys_comments
        extra_keys_comments=$(awk '
            BEGIN{f=0; skip=1}
            /^---$/{f++; next}
            f==1 {
                if ($0 ~ /^[A-Za-z_][A-Za-z0-9_-]*:/) {
                    key=$0; sub(/:.*/,"",key)
                    skip = (key=="name" || key=="description") ? 1 : 0
                    if (!skip) print "# " $0
                } else if (!skip) {
                    print "# " $0
                }
                next
            }
            f>=2{exit}
        ' "$_norm")

        # Extract body (content after closing ---)
        body=$(awk 'BEGIN{count=0} /^---$/{count++; if(count==2){found=1; next}} found{print}' "$_norm")

        # Fallback: pull description from first H1 in the body
        if [[ -z "$existing_desc" ]]; then
            existing_desc=$(grep '^# ' "$_norm" | head -1 | sed 's/^# //')
            _weak_reason="description derived from first heading"
        fi
        if [[ -z "$existing_desc" ]]; then
            existing_desc="${agent_name} agent"
            _weak_reason="description is a generated placeholder"
        fi

        # Sanitize: strip YAML block scalar indicators and surrounding quotes, collapse whitespace
        existing_desc=$(printf '%s' "$existing_desc" \
            | sed 's/^[>|"[:space:]]*//' \
            | sed 's/[[:space:]"]*$//' \
            | tr '\n' ' ' \
            | sed 's/  */ /g')

        # Escape any remaining double-quotes inside the value
        existing_desc="${existing_desc//\"/\\\"}"

        # Always use the (possibly digit-fixed) agent_name as the frontmatter name
        {
            printf -- '---\n'
            printf 'name: %s\n' "$agent_name"
            printf 'description: "%s"\n' "$existing_desc"
            [[ -n "$extra_keys_comments" ]] && printf '%s\n' "$extra_keys_comments"
            printf -- '---\n'
            printf '\n'
            printf '> **[Gemini Standalone Mode]** Complete this task using direct MCP tool calls.\n'
            printf '> Do **not** invoke or reference other agents by name — all capabilities are\n'
            printf '> available through the MCP tools configured in `.gemini/settings.json`.\n'
            printf '\n'
            printf '%s\n' "$body"
        } > "$dest_file"
        desc="$existing_desc"
    else
        # No frontmatter — extract description from first H1 heading
        desc=$(grep '^# ' "$_norm" | head -1 | sed 's/^# //')
        _weak_reason="source has no frontmatter; description derived from first heading"
        if [[ -z "$desc" ]]; then
            desc="${agent_name} agent"
            _weak_reason="source has no frontmatter; description is a generated placeholder"
        fi
        desc="${desc//\"/\\\"}"

        {
            printf -- '---\n'
            printf 'name: %s\n' "$agent_name"
            printf 'description: "%s"\n' "$desc"
            printf -- '---\n'
            printf '\n'
            printf '> **[Gemini Standalone Mode]** Complete this task using direct MCP tool calls.\n'
            printf '> Do **not** invoke or reference other agents by name — all capabilities are\n'
            printf '> available through the MCP tools configured in `.gemini/settings.json`.\n'
            printf '\n'
            cat "$_norm"
        } > "$dest_file"
    fi
    rm -f "$_norm"

    # Gemini routes delegation off description — flag weak ones for rewrite
    if [[ -z "$_weak_reason" && ${#desc} -lt 80 ]]; then
        _weak_reason="description under 80 chars (${#desc})"
    fi
    if [[ -n "$_weak_reason" ]]; then
        echo "   ⚠️  [gemini-agent] '$agent_name': weak routing description — $_weak_reason" >&2
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_convert_for_copilot <src_file> <dest_dir> [override_name]
#
# Writes a GitHub Copilot CLI-compatible custom agent file to dest_dir.
# Copilot's documented frontmatter (docs.github.com/en/copilot/reference/
# custom-agents-configuration, verified Sept 2026): description is required;
# name, tools, model, disable-model-invocation, user-invocable, mcp-servers,
# metadata are optional — tools defaults to "all tools" if omitted, which we
# rely on rather than mapping Claude/Gemini tool names to Copilot aliases.
# File convention: <name>.agent.md (confirmed against the repo's existing
# hand-written .github/agents/*.agent.md files).
#
# Mirrors _llm_init_convert_for_gemini's normalize-then-extract pipeline
# (same repo convention of per-format duplication over a shared helper) but
# differs in: destination filename suffix (.agent.md, not .md), the banner
# text (references .github/mcp.json), and omits the `tools` key entirely.
#
# <src_file>     : source .md file (agent stub or SKILL.md)
# <dest_dir>     : target directory (e.g. .github/agents)
# [override_name]: use this as the agent name instead of deriving from filename
#                  (needed for skills whose filename is always SKILL.md)
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_convert_for_copilot() {
    local src_file="$1"
    local dest_dir="$2"
    local override_name="${3:-}"

    local filename agent_name dest_file desc body existing_desc

    filename=$(basename "$src_file")

    # Skip README
    [[ "$filename" == "README.md" ]] && return 0

    # Derive agent name from override or filename
    if [[ -n "$override_name" ]]; then
        agent_name="$override_name"
    else
        agent_name="${filename%.md}"
    fi

    # Defensive slug sanitization (Copilot's accepted charset for `name` is
    # undocumented beyond "derived from filename" — applying the same safety
    # net as Gemini since skill directory names are already slug-safe today).
    agent_name="$(printf '%s' "$agent_name" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9_-]/-/g')"

    # Rewrite names starting with a digit (e.g. 8d → eightd)
    if [[ "$agent_name" =~ ^[0-9] ]]; then
        case "${agent_name:0:1}" in
            0) agent_name="zero${agent_name:1}" ;;
            1) agent_name="one${agent_name:1}"  ;;
            2) agent_name="two${agent_name:1}"  ;;
            3) agent_name="three${agent_name:1}";;
            4) agent_name="four${agent_name:1}" ;;
            5) agent_name="five${agent_name:1}" ;;
            6) agent_name="six${agent_name:1}"  ;;
            7) agent_name="seven${agent_name:1}";;
            8) agent_name="eight${agent_name:1}";;
            9) agent_name="nine${agent_name:1}" ;;
        esac
    fi

    dest_file="${dest_dir}/${agent_name}.agent.md"

    # Normalize BEFORE the frontmatter gate (see _llm_init_convert_for_gemini
    # for why: a BOM/CRLF/leading blank line would misroute a frontmattered
    # file to the no-frontmatter branch and produce a duplicate --- block).
    local _norm
    _norm="$(mktemp "${TMPDIR:-/tmp}/llm-init-copilot.XXXXXX")"
    _llm_init_normalize_md "$src_file" "$_norm"

    local _weak_reason=""

    if head -1 "$_norm" | grep -q '^---$'; then
        # File has frontmatter — extract description, keep other keys as comments
        existing_desc=$(awk '
            BEGIN{f=0; in_desc=0; line=""; done=0}
            /^---$/{f++; next}
            f==1 && /^description:/{
                in_desc=1
                sub(/^description:[[:space:]]*/,"")
                sub(/^[>|][[:space:]]*/,"")
                line=$0
                next
            }
            f==1 && in_desc && /^[[:space:]]/{
                sub(/^[[:space:]]*/,"")
                line=line " " $0
                next
            }
            f==1 && in_desc && !done{ done=1; print line; exit }
            f==2 && in_desc && !done{ done=1; print line; exit }
            END{ if(in_desc && !done && line!="") print line }
        ' "$_norm")

        # Preserve every non-name/description source key as a YAML comment
        # (Copilot's schema is more permissive than Gemini's strict zod
        # schema, but comments are inert either way).
        local extra_keys_comments
        extra_keys_comments=$(awk '
            BEGIN{f=0; skip=1}
            /^---$/{f++; next}
            f==1 {
                if ($0 ~ /^[A-Za-z_][A-Za-z0-9_-]*:/) {
                    key=$0; sub(/:.*/,"",key)
                    skip = (key=="name" || key=="description") ? 1 : 0
                    if (!skip) print "# " $0
                } else if (!skip) {
                    print "# " $0
                }
                next
            }
            f>=2{exit}
        ' "$_norm")

        # Extract body (content after closing ---)
        body=$(awk 'BEGIN{count=0} /^---$/{count++; if(count==2){found=1; next}} found{print}' "$_norm")

        # Fallback: pull description from first H1 in the body
        if [[ -z "$existing_desc" ]]; then
            existing_desc=$(grep '^# ' "$_norm" | head -1 | sed 's/^# //')
            _weak_reason="description derived from first heading"
        fi
        if [[ -z "$existing_desc" ]]; then
            existing_desc="${agent_name} agent"
            _weak_reason="description is a generated placeholder"
        fi

        # Sanitize: strip YAML block scalar indicators and surrounding quotes, collapse whitespace
        existing_desc=$(printf '%s' "$existing_desc" \
            | sed 's/^[>|"[:space:]]*//' \
            | sed 's/[[:space:]"]*$//' \
            | tr '\n' ' ' \
            | sed 's/  */ /g')

        # Escape any remaining double-quotes inside the value
        existing_desc="${existing_desc//\"/\\\"}"

        {
            printf -- '---\n'
            printf 'name: %s\n' "$agent_name"
            printf 'description: "%s"\n' "$existing_desc"
            [[ -n "$extra_keys_comments" ]] && printf '%s\n' "$extra_keys_comments"
            printf -- '---\n'
            printf '\n'
            printf '> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.\n'
            printf '> Do **not** invoke or reference other agents by name — all capabilities are\n'
            printf '> available through the MCP tools configured in `.github/mcp.json`.\n'
            printf '\n'
            printf '%s\n' "$body"
        } > "$dest_file"
        desc="$existing_desc"
    else
        # No frontmatter — extract description from first H1 heading
        desc=$(grep '^# ' "$_norm" | head -1 | sed 's/^# //')
        _weak_reason="source has no frontmatter; description derived from first heading"
        if [[ -z "$desc" ]]; then
            desc="${agent_name} agent"
            _weak_reason="source has no frontmatter; description is a generated placeholder"
        fi
        desc="${desc//\"/\\\"}"

        {
            printf -- '---\n'
            printf 'name: %s\n' "$agent_name"
            printf 'description: "%s"\n' "$desc"
            printf -- '---\n'
            printf '\n'
            printf '> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.\n'
            printf '> Do **not** invoke or reference other agents by name — all capabilities are\n'
            printf '> available through the MCP tools configured in `.github/mcp.json`.\n'
            printf '\n'
            cat "$_norm"
        } > "$dest_file"
    fi
    rm -f "$_norm"

    # Copilot's docs don't specify a minimum description length, but weak
    # descriptions hurt automatic agent routing there too — flag consistently.
    if [[ -z "$_weak_reason" && ${#desc} -lt 80 ]]; then
        _weak_reason="description under 80 chars (${#desc})"
    fi
    if [[ -n "$_weak_reason" ]]; then
        echo "   ⚠️  [copilot-agent] '$agent_name': weak routing description — $_weak_reason" >&2
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_convert_for_gemini_command <src_file> <dest_dir> [override_name]
#
# Writes a Gemini CLI custom slash-command TOML file to dest_dir, so skills
# are invocable as /i-agile etc. (not just @i-agile via .gemini/agents/
# subagents — see _llm_init_convert_for_gemini above). Gemini custom
# commands require a top-level `prompt` string; `description` is optional
# but included for /help. See https://geminicli.com/docs/cli/custom-commands/
#
# <src_file>     : source .md file (agent stub or SKILL.md)
# <dest_dir>     : target directory (e.g. .gemini/commands)
# [override_name]: use this as the command name instead of deriving from filename
#                  (needed for skills whose filename is always SKILL.md)
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_convert_for_gemini_command() {
    local src_file="$1"
    local dest_dir="$2"
    local override_name="${3:-}"

    local filename agent_name dest_file desc body existing_desc

    filename=$(basename "$src_file")

    # Skip README
    [[ "$filename" == "README.md" ]] && return 0

    # Derive command name from override or filename
    if [[ -n "$override_name" ]]; then
        agent_name="$override_name"
    else
        agent_name="${filename%.md}"
    fi

    # Rewrite names starting with a digit (e.g. 8d → eightd)
    if [[ "$agent_name" =~ ^[0-9] ]]; then
        case "${agent_name:0:1}" in
            0) agent_name="zero${agent_name:1}" ;;
            1) agent_name="one${agent_name:1}"  ;;
            2) agent_name="two${agent_name:1}"  ;;
            3) agent_name="three${agent_name:1}";;
            4) agent_name="four${agent_name:1}" ;;
            5) agent_name="five${agent_name:1}" ;;
            6) agent_name="six${agent_name:1}"  ;;
            7) agent_name="seven${agent_name:1}";;
            8) agent_name="eight${agent_name:1}";;
            9) agent_name="nine${agent_name:1}" ;;
        esac
    fi

    dest_file="${dest_dir}/${agent_name}.toml"

    # Normalize BOM/CRLF/leading blanks before the frontmatter gate (same
    # misroute hazard as _llm_init_convert_for_gemini).
    local _norm
    _norm="$(mktemp "${TMPDIR:-/tmp}/llm-init-gemini-cmd.XXXXXX")"
    _llm_init_normalize_md "$src_file" "$_norm"

    if head -1 "$_norm" | grep -q '^---$'; then
        # File has frontmatter — extract description, strip all other keys
        existing_desc=$(awk '
            BEGIN{f=0; in_desc=0; line=""; done=0}
            /^---$/{f++; next}
            f==1 && /^description:/{
                in_desc=1
                sub(/^description:[[:space:]]*/,"")
                sub(/^[>|][[:space:]]*/,"")
                line=$0
                next
            }
            f==1 && in_desc && /^[[:space:]]/{
                sub(/^[[:space:]]*/,"")
                line=line " " $0
                next
            }
            f==1 && in_desc && !done{ done=1; print line; exit }
            f==2 && in_desc && !done{ done=1; print line; exit }
            END{ if(in_desc && !done && line!="") print line }
        ' "$_norm")

        # Extract body (content after closing ---)
        body=$(awk 'BEGIN{count=0} /^---$/{count++; if(count==2){found=1; next}} found{print}' "$_norm")

        # Fallback: pull description from first H1 in the body
        if [[ -z "$existing_desc" ]]; then
            existing_desc=$(grep '^# ' "$_norm" | head -1 | sed 's/^# //')
        fi
        [[ -z "$existing_desc" ]] && existing_desc="${agent_name} agent"

        # Sanitize: strip YAML block scalar indicators and surrounding quotes, collapse whitespace
        existing_desc=$(printf '%s' "$existing_desc" \
            | sed 's/^[>|"[:space:]]*//' \
            | sed 's/[[:space:]"]*$//' \
            | tr '\n' ' ' \
            | sed 's/  */ /g')
    else
        # No frontmatter — extract description from first H1 heading
        existing_desc=$(grep '^# ' "$_norm" | head -1 | sed 's/^# //')
        [[ -z "$existing_desc" ]] && existing_desc="${agent_name} agent"
        body=$(cat "$_norm")
    fi
    rm -f "$_norm"

    # Escape any remaining double-quotes for the TOML basic-string `description`
    existing_desc="${existing_desc//\"/\\\"}"

    local banner full_body
    banner=$(printf '> **[Gemini Standalone Mode]** Complete this task using direct MCP tool calls.\n> Do **not** invoke or reference other agents by name — all capabilities are\n> available through the MCP tools configured in `.gemini/settings.json`.\n')
    full_body="${banner}
${body}"

    {
        printf 'description = "%s"\n' "$existing_desc"
        if [[ "$full_body" == *"'''"* ]]; then
            # Rare fallback: body contains a literal ''' (the TOML literal
            # multi-line string delimiter) — switch to a basic multi-line
            # string and escape backslashes plus any run of 3+ double-quotes.
            local escaped="${full_body//\\/\\\\}"
            while [[ "$escaped" == *'"""'* ]]; do
                escaped="${escaped/\"\"\"/\"\"\\\"}"
            done
            printf 'prompt = """\n%s\n"""\n' "$escaped"
        else
            printf "prompt = '''\n%s\n'''\n" "$full_body"
        fi
    } > "$dest_file"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_doctor_gemini <dry_run> [target_dir]
#
# Idempotent repair + validation for an already-deployed repo's Gemini config.
# Invoked via: llm-init doctor --gemini [--dry-run] [target_dir]
#
# Repairs (timestamped backup taken before the first change; restore command
# printed): BOM / CRLF / leading blank lines; missing frontmatter (name from
# filename slug, description from first heading or first non-blank line, cut
# to 200 chars); unknown frontmatter keys commented out (allowlist replicates
# gemini-cli v0.59.0 localAgentSchema, packages/core/src/agents/agentLoader.ts
# lines 92-116, .strict()); files listed in .llm_settings/gemini-agent-exclude.txt
# moved to .gemini/agent-prompts/; ui.theme removed from repo settings.json
# (theme is per-user — belongs in ~/.gemini/settings.json only).
# Flags (no autofix): weak routing descriptions, double-frontmatter artifacts,
# reference-material candidates, MCP servers whose command would fail.
# ─────────────────────────────────────────────────────────────────────────────
_LLM_GEMINI_AGENT_KEYS="kind name description display_name tools mcp_servers model temperature max_turns timeout_mins"

_llm_init_doctor_gemini() {
    local _dry="$1"
    local _target="${2:-.}"

    local _root
    _root="$(cd "$_target" 2>/dev/null && git rev-parse --show-toplevel 2>/dev/null)" || {
        echo "❌ doctor: '$_target' is not inside a git repository (repo root is resolved from git, never hardcoded)" >&2
        return 2
    }

    echo "🩺 Gemini doctor — repo: $_root"
    $_dry && echo "   ⚠️  DRY RUN — reporting only, no files will be modified"
    echo "   Schema: gemini-cli v0.59.0 localAgentSchema (packages/core/src/agents/agentLoader.ts:92-116, strict)"
    echo ""

    local _agents_dir="$_root/.gemini/agents"
    local _prompts_dir="$_root/.gemini/agent-prompts"
    local _settings="$_root/.gemini/settings.json"
    local _exclude_list="$_root/.llm_settings/gemini-agent-exclude.txt"
    local _backup_dir=""
    local _fixed=0 _flagged=0 _failed=0

    _doctor_backup() {
        # Lazily snapshot .gemini/ before the first mutation
        [ -n "$_backup_dir" ] && return 0
        _backup_dir="$_root/.llm_settings/backups/gemini-doctor-$(date +%Y%m%d-%H%M%S)"
        mkdir -p "$_backup_dir"
        cp -R "$_root/.gemini" "$_backup_dir/"
        echo "   💾 Backup: $_backup_dir"
        echo "      Restore with: rsync -a --delete '$_backup_dir/.gemini/' '$_root/.gemini/'"
    }

    # ── 1. Agent files ────────────────────────────────────────────────
    if [ -d "$_agents_dir" ]; then
        local _f _base _issues _norm _changed
        for _f in "$_agents_dir"/*.md; do
            [ -e "$_f" ] || continue
            _base="$(basename "$_f")"
            _issues=""

            # Encoding/layout problems the loader hard-fails on
            [ "$(head -c 3 "$_f" | od -An -tx1 | tr -d ' \n')" = "efbbbf" ] && _issues="${_issues}BOM "
            LC_ALL=C grep -q $'\r' "$_f" && _issues="${_issues}CRLF "
            [ -z "$(head -1 "$_f")" ] && [ -s "$_f" ] && _issues="${_issues}leading-blank "

            if [ -n "$_issues" ]; then
                if $_dry; then
                    echo "   🔧 [would fix] $_base: ${_issues}"
                else
                    _doctor_backup
                    _norm="$(mktemp "${TMPDIR:-/tmp}/gemini-doctor.XXXXXX")"
                    _llm_init_normalize_md "$_f" "$_norm"
                    \mv -f "$_norm" "$_f"
                    echo "   🔧 Fixed $_base: ${_issues}"
                fi
                _fixed=$((_fixed+1))
            fi

            # Missing frontmatter → generate (name from filename slug,
            # description from first heading / first non-blank line, ≤200 chars)
            if ! head -1 "$_f" | grep -q '^---$'; then
                local _gname _gdesc
                _gname="$(printf '%s' "${_base%.md}" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9_-]/-/g')"
                _gdesc="$(grep -m1 '^# ' "$_f" | sed 's/^# //')"
                [ -z "$_gdesc" ] && _gdesc="$(grep -m1 -v '^[[:space:]]*$' "$_f")"
                _gdesc="$(printf '%.200s' "$_gdesc" | sed 's/"/\\"/g')"
                if $_dry; then
                    echo "   🔧 [would fix] $_base: missing frontmatter (name: $_gname)"
                else
                    _doctor_backup
                    _norm="$(mktemp "${TMPDIR:-/tmp}/gemini-doctor.XXXXXX")"
                    {
                        printf -- '---\nname: %s\ndescription: "%s"\n---\n\n' "$_gname" "$_gdesc"
                        cat "$_f"
                    } > "$_norm"
                    \mv -f "$_norm" "$_f"
                    echo "   🔧 Fixed $_base: added frontmatter (name: $_gname) — description is a fallback, rewrite it"
                fi
                _fixed=$((_fixed+1)); _flagged=$((_flagged+1))
            fi

            # Unknown frontmatter keys → comment out (incl. continuation lines)
            local _bad_keys
            _bad_keys="$(awk -v allow="$_LLM_GEMINI_AGENT_KEYS" '
                BEGIN{ n=split(allow, a, " "); for(i=1;i<=n;i++) ok[a[i]]=1; f=0 }
                /^---$/{ f++; next }
                f==1 && /^[A-Za-z_][A-Za-z0-9_-]*:/ {
                    key=$0; sub(/:.*/,"",key)
                    if (!(key in ok)) print key
                }
                f>=2{ exit }
            ' "$_f" | sort -u | tr '\n' ' ')"
            if [ -n "${_bad_keys% }" ]; then
                if $_dry; then
                    echo "   🔧 [would fix] $_base: comment out unknown key(s): ${_bad_keys}"
                else
                    _doctor_backup
                    _norm="$(mktemp "${TMPDIR:-/tmp}/gemini-doctor.XXXXXX")"
                    awk -v allow="$_LLM_GEMINI_AGENT_KEYS" '
                        BEGIN{ n=split(allow, a, " "); for(i=1;i<=n;i++) ok[a[i]]=1; f=0; skip=0 }
                        /^---$/{ f++; print; next }
                        f==1 {
                            if ($0 ~ /^[A-Za-z_][A-Za-z0-9_-]*:/) {
                                key=$0; sub(/:.*/,"",key)
                                skip = (key in ok) ? 0 : 1
                            }
                            if (skip) print "# " $0; else print
                            next
                        }
                        { print }
                    ' "$_f" > "$_norm"
                    \mv -f "$_norm" "$_f"
                    echo "   🔧 Fixed $_base: commented out unknown key(s): ${_bad_keys}"
                fi
                _fixed=$((_fixed+1))
            fi

            # Double-frontmatter artifact (old converter bug: a second ---
            # block whose next line is name:) — flag only, never autofix
            local _dupline
            _dupline="$(awk 'BEGIN{f=0} /^---$/{f++; if(f>=3){print NR; exit}}' "$_f")"
            if [ -n "$_dupline" ] && sed -n "$((_dupline+1))p" "$_f" | grep -q '^name:'; then
                echo "   🚩 $_base: possible double-frontmatter artifact (extra --- + name: at line $_dupline) — inspect manually"
                _flagged=$((_flagged+1))
            fi

            # Validation replicating the loader (fail = Gemini would reject)
            local _vname _vdesc
            _vname="$(awk 'BEGIN{f=0} /^---$/{f++; next} f==1 && /^name:/{sub(/^name:[[:space:]]*/,""); print; exit}' "$_f")"
            _vdesc="$(awk 'BEGIN{f=0} /^---$/{f++; next} f==1 && /^description:/{sub(/^description:[[:space:]]*/,""); print; exit}' "$_f")"
            if ! head -1 "$_f" | grep -q '^---$'; then
                echo "   ❌ $_base: does not start with --- (loader: 'Missing mandatory YAML frontmatter')"
                _failed=$((_failed+1))
            elif [ -z "$_vname" ]; then
                echo "   ❌ $_base: missing required 'name'"
                _failed=$((_failed+1))
            elif ! printf '%s' "$_vname" | grep -Eq '^[a-z0-9_-]+$'; then
                echo "   ❌ $_base: name '$_vname' violates slug ^[a-z0-9-_]+\$"
                _failed=$((_failed+1))
            elif [ -z "$_vdesc" ] || [ "$_vdesc" = '""' ]; then
                echo "   ❌ $_base: missing/empty required 'description'"
                _failed=$((_failed+1))
            fi

            # Weak routing description — flag
            local _dlen
            _dlen="$(printf '%s' "$_vdesc" | sed 's/^"//; s/"$//' | wc -c | tr -d ' ')"
            if [ -n "$_vdesc" ] && [ "$_dlen" -lt 80 ]; then
                echo "   🚩 $_base: weak routing description (${_dlen} chars) — rewrite for delegation quality"
                _flagged=$((_flagged+1))
            fi

            # Reference-material handling: move ONLY if explicitly listed
            local _aname="${_base%.md}"
            if [ -f "$_exclude_list" ] && grep -v '^[[:space:]]*#' "$_exclude_list" | grep -qxF "$_aname"; then
                if $_dry; then
                    echo "   🔧 [would fix] $_base: listed as reference material → move to .gemini/agent-prompts/"
                else
                    _doctor_backup
                    mkdir -p "$_prompts_dir"
                    \mv -f "$_f" "$_prompts_dir/$_base"
                    echo "   🔧 Moved $_base → .gemini/agent-prompts/ (reference material, per exclude list)"
                fi
                _fixed=$((_fixed+1))
                continue
            elif ! grep -Eiq 'you are|your role|act as|you will|your (task|job|responsibility)' "$_f"; then
                echo "   🚩 $_base: no agent framing detected — reference material? Add to $_exclude_list to relocate"
                _flagged=$((_flagged+1))
            fi
        done
    else
        echo "   ⚠️  No .gemini/agents/ directory — nothing to check"
    fi
    echo ""

    # ── 2. settings.json ──────────────────────────────────────────────
    echo "   ⚙️  .gemini/settings.json"
    if [ -f "$_settings" ]; then
        if command -v jq >/dev/null 2>&1; then
            if ! jq empty "$_settings" 2>/dev/null; then
                echo "   ❌ settings.json: invalid JSON"
                _failed=$((_failed+1))
            else
                # ui.theme must never be committed at repo level (per-user setting)
                if [ "$(jq -r '.ui.theme // empty' "$_settings")" != "" ]; then
                    if $_dry; then
                        echo "   🔧 [would fix] settings.json: remove repo-level ui.theme (theme is per-user)"
                    else
                        _doctor_backup
                        local _tmp="$_settings.doc.$$"
                        jq 'del(.ui.theme) | if .ui == {} then del(.ui) else . end' "$_settings" > "$_tmp" \
                            && \mv -f "$_tmp" "$_settings" \
                            && echo "   🔧 Fixed settings.json: removed repo-level ui.theme"
                    fi
                    _fixed=$((_fixed+1))
                fi
                # MCP server launchability
                local _srv _cmd _url
                while IFS= read -r _srv; do
                    _cmd="$(jq -r --arg s "$_srv" '.mcpServers[$s].command // empty' "$_settings")"
                    _url="$(jq -r --arg s "$_srv" '.mcpServers[$s].url // .mcpServers[$s].httpUrl // empty' "$_settings")"
                    if [ -n "$_url" ]; then
                        echo "      ℹ️  $_srv: remote ($_url) — reachability not checked"
                    elif [ -z "$_cmd" ]; then
                        echo "      ❌ $_srv: no command and no url"
                        _failed=$((_failed+1))
                    elif [ -x "$_cmd" ] || [ -x "$_root/$_cmd" ] || command -v "$_cmd" >/dev/null 2>&1; then
                        echo "      ✅ $_srv: command resolves"
                    else
                        echo "      ❌ $_srv: command not found/executable: $_cmd"
                        _failed=$((_failed+1))
                    fi
                done < <(jq -r '.mcpServers // {} | keys[]' "$_settings")
            fi
        else
            echo "   ⚠️  jq not found — settings.json checks skipped"
        fi
    else
        echo "   ⚠️  No .gemini/settings.json"
    fi
    echo ""

    # ── 3. Your Gemini CLI sign-in (user scope, report only) ─────────
    # A saved "gemini-api-key" overrides GOOGLE_GENAI_USE_VERTEXAI=true, so requests
    # skip Vertex AI and go to AI Studio. Never changed here: llm-init --gemini-setup fixes it.
    local _usf="$HOME/.gemini/settings.json" _uauth="none"
    if command -v jq >/dev/null 2>&1 && [ -s "$_usf" ]; then
        _uauth="$(jq -r '.security.auth.selectedType // "none"' "$_usf" 2>/dev/null || echo unreadable)"
    fi
    if [ "$_uauth" = "vertex-ai" ]; then
        echo "   ✅ Your Gemini CLI auth: vertex-ai ($_usf)"
    else
        echo "   ⚠️  Your Gemini CLI auth: ${_uauth:-unreadable} (not vertex-ai) — run: llm-init --gemini-setup"
        _flagged=$((_flagged+1))
    fi
    echo ""

    # ── Summary ───────────────────────────────────────────────────────
    echo "   ── doctor summary ──────────────────────────────"
    echo "   fixes applied/planned: $_fixed   flags: $_flagged   validation failures: $_failed"
    [ -n "$_backup_dir" ] && echo "   restore: rsync -a --delete '$_backup_dir/.gemini/' '$_root/.gemini/'"
    echo ""
    echo "   📋 git status (repo changes here affect everyone who pulls):"
    git -C "$_root" status --short | sed 's/^/      /'
    echo ""
    [ "$_failed" -gt 0 ] && return 1
    return 0
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_doctor_mcp_jobs [target_dir]
#
# READ-ONLY check that scheduled (unattended) Claude jobs for this checkout do
# not depend on the project-server approval dialog (LLMS-52 item 1; the cause of
# SCRUM-842: a job's .mcp.json servers were unapproved, so `claude -p` ran
# without them). Invoked via: llm-init doctor --mcp-jobs [target_dir]
#
# Finds jobs in launchd (${LLM_INIT_LAUNCHAGENTS_DIR:-~/Library/LaunchAgents}),
# systemd user units (~/.config/systemd/user/*.service) and `crontab -l` whose
# working directory, program/script path or command text points into this
# checkout, and whose command or script runs `claude -p`/`--print`.
# Per job: OK when it passes --mcp-config (the rule: name your own MCP config);
# otherwise FAIL when any .mcp.json server is not approved in
# .claude/settings.local.json / settings.json (enabledMcpjsonServers, or
# enableAllProjectMcpServers), else WARN (works today, but relies on approval).
# Prints job labels and script paths only, never full command lines (they can
# hold secrets). rc 0 healthy or warnings only, 1 a job would run without its
# MCP servers, 2 usage/not a repo.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_doctor_mcp_jobs() {
    local _target="${1:-.}"
    local _root
    _root="$(cd "$_target" 2>/dev/null && git rev-parse --show-toplevel 2>/dev/null)" || {
        echo "❌ doctor: '$_target' is not inside a git repository" >&2
        return 2
    }
    echo "🩺 Scheduled-job MCP doctor — repo: $_root"
    local _cron=""
    _cron="$(crontab -l 2>/dev/null || true)"
    LLM_DOC_ROOT="$_root" LLM_DOC_CRON="$_cron" \
    LLM_DOC_LA="${LLM_INIT_LAUNCHAGENTS_DIR:-$HOME/Library/LaunchAgents}" \
    LLM_DOC_SD="${LLM_INIT_SYSTEMD_USER_DIR:-$HOME/.config/systemd/user}" \
    python3 - <<'PY'
import glob, json, os, plistlib, re, shlex, sys

root = os.path.realpath(os.environ["LLM_DOC_ROOT"])
CLAUDE_P = re.compile(r'(^|[\s/;&|(`"\'])claude\s+([^\n]*\s)?(-p|--print)(\s|$)', re.M)

def inside(p):
    try:
        rp = os.path.realpath(os.path.expanduser(p))
    except Exception:
        return False
    return rp == root or rp.startswith(root + os.sep)

def read(p):
    try:
        with open(os.path.expanduser(p), errors="replace") as f:
            return f.read(200_000)
    except Exception:
        return ""

def scripts_in(tokens):
    return [os.path.expanduser(t) for t in tokens
            if os.path.isfile(os.path.expanduser(t)) and os.path.getsize(os.path.expanduser(t)) < 2_000_000]

PATH_RE = re.compile(r'(?:"|\'|\s|^)((?:~|/|\$HOME)[^\s"\'`;|&)]+\.(?:sh|bash|zsh|py))', re.M)
def follow(scripts, depth=2):
    """Scripts plus the scripts they call (by literal path), up to `depth` levels."""
    seen, todo = [], list(scripts)
    for _ in range(depth):
        nxt = []
        for s in todo:
            if s in seen: continue
            seen.append(s)
            for m in PATH_RE.findall(read(s)):
                q = os.path.expanduser(m.replace("$HOME", "~"))
                if os.path.isfile(q) and q not in seen: nxt.append(q)
        todo = nxt
    return seen + [t for t in todo if t not in seen]

jobs = []  # (label, workdir, tokens, text)
for p in sorted(glob.glob(os.path.join(os.environ["LLM_DOC_LA"], "*.plist"))):
    try:
        with open(p, "rb") as f:
            d = plistlib.load(f)
    except Exception:
        continue
    args = d.get("ProgramArguments") or ([d["Program"]] if d.get("Program") else [])
    args = [str(a) for a in args]
    jobs.append((d.get("Label") or os.path.basename(p), d.get("WorkingDirectory", ""), args, " ".join(args)))
for p in sorted(glob.glob(os.path.join(os.environ["LLM_DOC_SD"], "*.service"))):
    txt = read(p); wd = ""; cmd = ""
    for line in txt.splitlines():
        if line.startswith("WorkingDirectory="): wd = line.split("=", 1)[1].strip()
        if line.startswith("ExecStart="): cmd = line.split("=", 1)[1].strip().lstrip("-@")
    try: toks = shlex.split(cmd)
    except ValueError: toks = cmd.split()
    jobs.append(("systemd:" + os.path.basename(p), wd, toks, cmd))
for i, line in enumerate(os.environ.get("LLM_DOC_CRON", "").splitlines(), 1):
    s = line.strip()
    if not s or s.startswith("#") or re.match(r"^[A-Za-z_][A-Za-z0-9_]*=", s):
        continue
    parts = s.split(None, 1 if s.startswith("@") else 5)
    cmd = parts[-1] if len(parts) > (1 if s.startswith("@") else 5) else ""
    try: toks = shlex.split(cmd)
    except ValueError: toks = cmd.split()
    jobs.append((f"crontab line {i}", "", toks, cmd))

def servers():
    try:
        with open(os.path.join(root, ".mcp.json")) as f:
            return sorted((json.load(f).get("mcpServers") or {}).keys())
    except Exception:
        return []

def approved():
    ok, allp = set(), False
    for n in ("settings.local.json", "settings.json"):
        try:
            with open(os.path.join(root, ".claude", n)) as f:
                d = json.load(f)
        except Exception:
            continue
        ok |= set(d.get("enabledMcpjsonServers") or [])
        allp = allp or d.get("enableAllProjectMcpServers") is True
    return ok, allp

srv = servers(); ok, allp = approved()
unapproved = [] if allp else [s for s in srv if s not in ok]
fails = warns = found = 0
for label, wd, toks, text in jobs:
    scr = follow(scripts_in(toks))
    body = text + "\n" + "\n".join(read(s) for s in scr)
    touches = (wd and inside(wd)) or any(inside(t) for t in toks if "/" in t) or any(inside(s) for s in scr) or (root in body)
    if not touches or not CLAUDE_P.search(body):
        continue
    found += 1
    where = ", ".join(s for s in scr if s) or "(inline command)"
    if "--mcp-config" in body:
        print(f"   ✅ {label}: names its own MCP config ({where})")
    elif unapproved:
        fails += 1
        print(f"   ❌ {label}: runs claude -p without --mcp-config, and these .mcp.json servers are not approved: {', '.join(unapproved)} ({where})")
    else:
        warns += 1
        print(f"   ⚠️  {label}: runs claude -p without --mcp-config; works only while the project servers stay approved ({where})")
if not found:
    print("   ✅ no scheduled Claude job runs in this checkout")
print(f"   jobs={found} fail={fails} warn={warns} mcp_servers={len(srv)} unapproved={len(unapproved)}")
if fails:
    print("   Fix: pass --mcp-config <file> --strict-mcp-config in the launcher (preferred), or approve the servers.")
sys.exit(1 if fails else 0)
PY
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_doctor_agy [target_dir]
#
# READ-ONLY diagnostics for "agy (Antigravity CLI) does not see this repo's
# skills/agents". Invoked via: llm-init doctor --agy [target_dir]
#
# Checks: host + llm_settings commit; agy binary/version (vs the version the
# .agents/ layout was tested with) and PATH shadowing; ~/.gemini/antigravity-cli
# trustedWorkspaces; .agents/{skills,agents,plugins/llm-settings} layout and
# repo-tools selection; per-skill frontmatter (name == folder, description) and
# the 24000-byte SKILL.md limit; agent frontmatter; broken symlinks; drift vs a
# fresh render from llm_settings; `agy plugin validate`; name collisions with
# ~/.agents/skills; recent skill/agent/plugin errors in cli.log (redacted).
# Ends with a sorted key=value fingerprint — diff it between a working and a
# failing host. Writes nothing, makes no auth calls, never prints settings.json
# contents or tokens. rc 0 healthy, 1 problems found, 2 usage/not a repo.
# ─────────────────────────────────────────────────────────────────────────────
_LLM_INIT_AGY_TESTED_VERSION="1.4.2"   # the agy release the .agents/ layout was verified with
_LLM_INIT_AGY_SKILL_LIMIT=24000        # agy loads only the first 24000 bytes of a SKILL.md

_llm_init_doctor_agy() {
    local _target="${1:-.}"
    local _root
    _root="$(cd "$_target" 2>/dev/null && git rev-parse --show-toplevel 2>/dev/null)" || {
        echo "❌ doctor: '$_target' is not inside a git repository" >&2
        return 2
    }
    _root="$(cd "$_root" && pwd -P)"

    local _failed=0 _warned=0 _suspect=""
    local _state="$HOME/.gemini/antigravity-cli"
    _agy_doc_bad()  { echo "   ❌ $*"; _failed=$((_failed+1)); }
    _agy_doc_warn() { echo "   ⚠️  $*"; _warned=$((_warned+1)); }
    _agy_doc_ok()   { echo "   ✅ $*"; }
    local _shown=0
    _agy_doc_item() { # per-skill/agent failure: counted always, printed for the first 20
        _failed=$((_failed+1)); _shown=$((_shown+1))
        [ "$_shown" -le 20 ] && echo "   ❌ $*"
        [ "$_shown" -eq 21 ] && echo "   ❌ … more skill/agent problems (counted in the summary, not shown)"
        return 0
    }
    _agy_doc_fm()   { # <file> <key> — frontmatter value, quotes/CR stripped
        tr -d '\r' < "$1" | awk -v k="$2" 'NR==1 && $0!="---"{exit} NR==1{next} /^---[[:space:]]*$/{exit}
            $0 ~ "^"k":" { sub("^"k":[[:space:]]*",""); gsub(/^["'"'"']|["'"'"'][[:space:]]*$/,""); print; exit }'
    }

    echo "🩺 agy doctor — repo: $_root (read-only)"
    echo ""

    # ── 1. Host + llm_settings source ─────────────────────────────────
    local _host _os _src_root="" _src="" _c _src_commit="none" _repo_commit
    _host="$(hostname -s 2>/dev/null || hostname)"
    if [ "$(uname -s)" = "Darwin" ]; then
        _os="Darwin-$(uname -m)-$(sw_vers -productVersion 2>/dev/null)"
    else
        _os="$(uname -s)-$(uname -m)-$(uname -r)"
    fi
    for _c in "${LLM_SETTINGS_DIR:-}" \
              "$(cd "$(dirname "${BASH_SOURCE[0]:-.}")/../.." 2>/dev/null && pwd -P)" \
              "$HOME/Development/llm_settings"; do
        [ -n "$_c" ] || continue
        if [ -d "$_c/.llm_settings/skills" ]; then _src_root="$_c"; _src="$_c/.llm_settings"; break; fi
        if [ -d "$_c/llm_settings/skills" ];  then _src_root="$_c"; _src="$_c/llm_settings";  break; fi
    done
    _repo_commit="$(git -C "$_root" rev-parse --short HEAD 2>/dev/null || echo none)"
    echo "🖥️  Host: $_host  ($_os, bash $BASH_VERSION)"
    if [ -n "$_src_root" ]; then
        _src_commit="$(git -C "$_src_root" rev-parse --short HEAD 2>/dev/null || echo unknown)"
        echo "      llm_settings: $_src_root @ $_src_commit"
        if [ -n "$(git -C "$_src_root" status --porcelain --untracked-files=no 2>/dev/null)" ]; then
            _agy_doc_warn "llm_settings checkout has uncommitted changes — hosts may not be deploying the same source"
        fi
        local _behind
        _behind="$(git -C "$_src_root" rev-list --count HEAD..origin/main 2>/dev/null || echo 0)"
        if [ "${_behind:-0}" -gt 0 ] 2>/dev/null; then
            _agy_doc_warn "llm_settings is $_behind commit(s) behind origin/main (as of the last fetch) — git pull, then re-run llm-init"
        fi
    else
        _agy_doc_bad "llm_settings source not found — set LLM_SETTINGS_DIR (drift check skipped)"
    fi
    echo "      repo commit: $_repo_commit"
    echo ""

    # ── 2. agy binary + version ───────────────────────────────────────
    echo "🔎 agy binary"
    local _bin="" _ver="none" _p _sums=""
    if [ -x "$HOME/.local/bin/agy" ]; then
        _bin="$HOME/.local/bin/agy"           # same resolution order as _agy_bin in ~/.aliasesrc
    else
        _bin="$(type -P agy 2>/dev/null || true)"
    fi
    if [ -z "$_bin" ]; then
        _agy_doc_bad "agy binary not found (~/.local/bin/agy or PATH)"
    else
        _ver="$(_llm_init_bounded 10 "$_bin" --version 2>/dev/null | grep -Eo '[0-9]+(\.[0-9]+)+' | head -1)"
        [ -n "$_ver" ] || _ver="unknown"
        if [ "$_ver" = "$_LLM_INIT_AGY_TESTED_VERSION" ]; then
            _agy_doc_ok "agy $_ver at $_bin (the version llm-init's agy layout was tested with)"
        else
            _agy_doc_warn "agy $_ver at $_bin — llm-init's agy layout was tested with $_LLM_INIT_AGY_TESTED_VERSION"
            _suspect="agy $_ver (tested: $_LLM_INIT_AGY_TESTED_VERSION)"
        fi
        echo "      binary modified: $(date -r "$_bin" '+%Y-%m-%d %H:%M' 2>/dev/null || stat -c %y "$_bin" 2>/dev/null | cut -c1-16) (agy self-updates — see ~/.gemini/antigravity-cli/updater)"
        if [ -f "$_state/updater/update_status.json" ] && command -v jq >/dev/null 2>&1; then
            echo "      updater: $(jq -r '.message // empty' "$_state/updater/update_status.json" 2>/dev/null | cut -c1-120)"
        fi
        # Several different agy binaries on PATH → which one runs depends on the shell
        for _p in "$HOME/.local/bin/agy" $(type -aP agy 2>/dev/null); do
            [ -x "$_p" ] || continue
            _sums="${_sums}$(cksum < "$_p" | awk '{print $1}') $_p"$'\n'
        done
        if [ "$(printf '%s' "$_sums" | awk 'NF{print $1}' | sort -u | wc -l | tr -d ' ')" -gt 1 ]; then
            _agy_doc_warn "different agy binaries found — the one that runs depends on PATH:"
            printf '%s' "$_sums" | awk 'NF{print "      • " $2}' | sort -u
        fi
    fi
    echo ""

    # ── 3. agy user state: trusted workspaces ─────────────────────────
    echo "🗂️  agy state (~/.gemini/antigravity-cli)"
    local _settings="$_state/settings.json" _trusted="no"
    if [ ! -f "$_settings" ]; then
        _agy_doc_bad "no ~/.gemini/antigravity-cli/settings.json — has agy been started on this host?"
        _trusted="unknown"
    elif ! command -v jq >/dev/null 2>&1; then
        _agy_doc_warn "jq not found — trustedWorkspaces check skipped"
        _trusted="unknown"
    elif ! jq empty "$_settings" 2>/dev/null; then
        _agy_doc_bad "settings.json is not valid JSON"
        _trusted="unknown"
    else
        local _w _wp
        while IFS= read -r _w; do
            [ -n "$_w" ] || continue
            _wp="$(cd "$_w" 2>/dev/null && pwd -P || printf '%s' "${_w%/}")"
            case "$_root/" in "$_wp"/*) _trusted="yes"; break ;; esac
        done < <(jq -r '.trustedWorkspaces // [] | .[]' "$_settings" 2>/dev/null)
        if [ "$_trusted" = "yes" ]; then
            _agy_doc_ok "repo is trusted (covered by trustedWorkspaces entry $_wp)"
        else
            _agy_doc_bad "repo is not in trustedWorkspaces — agy may ignore workspace skills/agents/plugins; start agy in $_root once and accept the trust prompt"
        fi
        echo "      permissions.allow entries: $(jq '.permissions.allow // [] | length' "$_settings" 2>/dev/null)"
        local _gp _gl
        _gp="$(jq -r '.gcp.project // empty' "$_settings" 2>/dev/null)"
        _gl="$(jq -r '.gcp.location // empty' "$_settings" 2>/dev/null)"
        if [ -n "$_gp" ] && [ "$_gl" = "global" ]; then
            _agy_doc_ok "gcp.project=$_gp, gcp.location=global"
        else
            _agy_doc_warn "gcp.project/gcp.location not set (got '${_gp:-none}'/'${_gl:-none}') — run: llm-init --agy-setup"
        fi
    fi
    if [ -f "$HOME/.agy-vertex.sh" ]; then
        echo "      agy wrapper: ~/.agy-vertex.sh installed"
    else
        echo "      agy wrapper: ~/.agy-vertex.sh not installed (llm-init --agy-setup; not needed if you define agy() yourself)"
    fi
    if [ -f "$HOME/.config/gcloud/application_default_credentials.json" ]; then
        echo "      ADC credentials file: present (validity not checked)"
    else
        echo "      ADC credentials file: absent (the agy wrapper needs it to chat; listing skills does not)"
    fi
    echo ""

    # ── 4. Layout ─────────────────────────────────────────────────────
    echo "📁 Layout (.agents/)"
    local _sk="$_root/.agents/skills" _ag="$_root/.agents/agents" _pl="$_root/.agents/plugins/llm-settings"
    [ -d "$_sk" ] && _agy_doc_ok ".agents/skills present" || _agy_doc_bad ".agents/skills missing — run llm-init in this repo"
    [ -d "$_ag" ] && _agy_doc_ok ".agents/agents present" || _agy_doc_bad ".agents/agents missing — run llm-init in this repo"
    if [ -f "$_pl/plugin.json" ] && [ -f "$_pl/mcp_config.json" ]; then
        _agy_doc_ok ".agents/plugins/llm-settings/{plugin.json,mcp_config.json} present"
    else
        _agy_doc_bad ".agents/plugins/llm-settings incomplete (plugin.json + mcp_config.json) — run llm-init"
    fi
    # Plugin MCP commands: agy starts them with the plugin folder as cwd, so a repo-relative
    # command must resolve from there (../../../<path>); an absolute path only works on the
    # host that wrote it.
    if [ -f "$_pl/mcp_config.json" ] && command -v jq >/dev/null 2>&1; then
        local _srv _cmd _mcp_ok=0 _mcp_bad=0
        while IFS=$'\t' read -r _srv _cmd; do
            [ -n "$_srv" ] || continue
            case "$_cmd" in
                "") ;;   # url-based server — nothing to resolve
                /*)  if [ -x "$_cmd" ]; then _mcp_ok=$((_mcp_ok+1)); else
                         _agy_doc_bad "MCP server $_srv: $_cmd does not exist here — absolute path written on another host? re-run llm-init"
                         _mcp_bad=$((_mcp_bad+1)); fi ;;
                */*) if [ -x "$_pl/$_cmd" ]; then _mcp_ok=$((_mcp_ok+1)); else
                         _agy_doc_bad "MCP server $_srv: $_cmd does not resolve from .agents/plugins/llm-settings/"
                         _mcp_bad=$((_mcp_bad+1)); fi ;;
                *)   if command -v "$_cmd" >/dev/null 2>&1; then _mcp_ok=$((_mcp_ok+1)); else
                         _agy_doc_warn "MCP server $_srv: $_cmd not on this shell's PATH (agy's PATH may differ)"; fi ;;
            esac
        done < <(jq -r '.mcpServers // {} | to_entries[] | "\(.key)\t\(.value.command // "")"' "$_pl/mcp_config.json" 2>/dev/null)
        [ "$_mcp_bad" -eq 0 ] && _agy_doc_ok "plugin MCP commands resolve ($_mcp_ok checked)"
    fi
    [ -f "$_root/.agents/mcp_config.json" ] && _agy_doc_warn "legacy .agents/mcp_config.json present (agy ignores it; llm-init removes it)"
    [ -d "$_root/.agent" ] && _agy_doc_warn ".agent/ (singular) exists — llm-init deploys to .agents/; check which one this agy version reads"
    local _rt="$_root/.llm_settings/repo-tools"
    if [ -f "$_rt" ]; then
        if grep -v '^#' "$_rt" | tr -d '[:blank:]' | grep -qxE 'agy|all'; then
            _agy_doc_ok ".llm_settings/repo-tools selects agy"
        else
            _agy_doc_bad "agy is not selected in .llm_settings/repo-tools — run: llm-init --tools <current list>,agy ."
        fi
    else
        _agy_doc_warn "no .llm_settings/repo-tools — repo was deployed by an older llm-init; re-run llm-init"
    fi
    echo ""

    # ── 5. Skills ─────────────────────────────────────────────────────
    echo "📚 Skills"
    local _skills_count=0 _oversize=0 _d _f _n _v _sz
    if [ -d "$_sk" ]; then
        for _d in "$_sk"/*/; do
            [ -d "$_d" ] || continue
            _n="$(basename "$_d")"; _f="${_d}SKILL.md"
            if [ ! -f "$_f" ]; then _agy_doc_item "skill $_n: no SKILL.md"; continue; fi
            _skills_count=$((_skills_count+1))
            [ "$(head -c 3 "$_f" | od -An -tx1 | tr -d ' \n')" = "efbbbf" ] && _agy_doc_item "skill $_n: UTF-8 BOM before frontmatter"
            LC_ALL=C grep -q $'\r' "$_f" && _agy_doc_item "skill $_n: CRLF line endings"
            if [ "$(head -1 "$_f" | tr -d '\r' | sed $'s/^\xef\xbb\xbf//')" != "---" ]; then
                _agy_doc_item "skill $_n: no YAML frontmatter"
            else
                _v="$(_agy_doc_fm "$_f" name)"
                if [ -z "$_v" ]; then
                    _agy_doc_item "skill $_n: frontmatter has no name"
                elif [ "$_v" != "$_n" ]; then
                    _agy_doc_item "skill $_n: frontmatter name '$_v' ≠ folder '$_n' (agy requires them equal)"
                elif [ "${#_v}" -gt 64 ] || ! [[ "$_v" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
                    _agy_doc_item "skill $_n: name is not lowercase-hyphen ≤64 chars"
                fi
                [ -n "$(_agy_doc_fm "$_f" description)" ] || _agy_doc_item "skill $_n: frontmatter has no description"
            fi
            _sz="$(wc -c < "$_f" | tr -d ' ')"
            if [ "$_sz" -gt "$_LLM_INIT_AGY_SKILL_LIMIT" ]; then
                _agy_doc_item "skill $_n: SKILL.md is $_sz bytes > $_LLM_INIT_AGY_SKILL_LIMIT (agy reads only the first $_LLM_INIT_AGY_SKILL_LIMIT) — move sections to references/"
                _oversize=$((_oversize+1))
            fi
        done
        echo "      $_skills_count skill(s) checked"
    fi

    # ── 6. Agents ─────────────────────────────────────────────────────
    echo "🤖 Agents"
    local _agents_count=0
    if [ -d "$_ag" ]; then
        for _f in "$_ag"/*.md; do
            [ -f "$_f" ] || continue
            _n="$(basename "$_f" .md)"
            _agents_count=$((_agents_count+1))
            if [ "$(head -1 "$_f" | tr -d '\r')" != "---" ]; then
                _agy_doc_item "agent $_n: no YAML frontmatter"
                continue
            fi
            _v="$(_agy_doc_fm "$_f" name)"
            [ -n "$_v" ] || _agy_doc_item "agent $_n: frontmatter has no name"
            [ -z "$_v" ] || [ "$_v" = "$_n" ] || _agy_doc_item "agent $_n: frontmatter name '$_v' ≠ filename"
            [ -n "$(_agy_doc_fm "$_f" description)" ] || _agy_doc_item "agent $_n: frontmatter has no description"
        done
        echo "      $_agents_count agent(s) checked"
    fi

    # ── 7. Broken symlinks ────────────────────────────────────────────
    local _l
    if [ -d "$_root/.agents" ]; then
        while IFS= read -r _l; do
            _agy_doc_bad "broken symlink: ${_l#"$_root"/}"
        done < <(find "$_root/.agents" -type l ! -exec test -e {} \; -print 2>/dev/null)
    fi
    echo ""

    # ── 8. Drift vs a fresh render from llm_settings ──────────────────
    echo "🔁 Drift (deployed vs llm_settings @ $_src_commit)"
    local _drift=0 _missing=0 _exp _e _rel
    if [ -n "$_src" ] && [ -d "$_sk" ]; then
        _exp="$(mktemp -d "${TMPDIR:-/tmp}/agy-doctor.XXXXXX")"
        ( cd "$_exp" \
            && _LLM_INIT_TOOLS=" claude agy " _llm_init_deploy_shared_skills false "$_src" all \
            && _LLM_INIT_TOOLS=" claude agy " _llm_init_deploy_tool_agents false "$_src" all \
            && _llm_init_agent_reference_paths false "$_src" ) >/dev/null 2>&1
        for _d in "$_exp/.agents/skills"/*/; do
            [ -d "$_d" ] || continue
            _n="$(basename "$_d")"
            if [ ! -d "$_sk/$_n" ]; then _missing=$((_missing+1)); continue; fi
            while IFS= read -r _e; do
                _rel="${_e#"$_exp"/}"
                if ! cmp -s "$_e" "$_root/$_rel"; then
                    _drift=$((_drift+1))
                    [ "$_drift" -le 10 ] && echo "      ≠ $_rel"
                fi
            done < <(find "$_d" -type f 2>/dev/null)
        done
        for _e in "$_exp/.agents/agents"/*.md; do
            [ -f "$_e" ] || continue
            _rel="${_e#"$_exp"/}"
            if [ ! -f "$_root/$_rel" ]; then _missing=$((_missing+1))
            elif ! cmp -s "$_e" "$_root/$_rel"; then
                _drift=$((_drift+1))
                [ "$_drift" -le 10 ] && echo "      ≠ $_rel"
            fi
        done
        rm -rf "$_exp"
        if [ "$_drift" -gt 0 ]; then
            _agy_doc_bad "$_drift deployed file(s) differ from llm_settings — re-run llm-init in $_root"
        else
            _agy_doc_ok "deployed skills/agents match llm_settings"
        fi
        [ "$_missing" -gt 0 ] && _agy_doc_warn "$_missing skill(s)/agent(s) in llm_settings are not deployed here (expected with a --skills profile; otherwise re-run llm-init)"
    else
        echo "      skipped (no llm_settings source or no .agents/skills)"
    fi
    echo ""

    # ── 9. agy's own view ─────────────────────────────────────────────
    echo "🔌 agy plugin check"
    local _pv="skipped" _vj _errs
    if [ -n "$_bin" ] && command -v jq >/dev/null 2>&1; then
        _vj="$(cd "$_root" && _llm_init_bounded 20 "$_bin" plugin validate .agents/plugins/llm-settings --json 2>/dev/null)"
        if printf '%s' "$_vj" | jq -e 'type == "object"' >/dev/null 2>&1; then
            _errs="$(printf '%s' "$_vj" | jq '[.findings[]? | select(.severity == "error")] | length')"
            if [ "$_errs" = "0" ]; then
                _pv="ok"
                _agy_doc_ok "agy plugin validate: ok $(printf '%s' "$_vj" | jq -c '.components // {}')"
            else
                _pv="fail"
                _agy_doc_bad "agy plugin validate: $_errs error(s)"
                printf '%s' "$_vj" | jq -r '.findings[]? | "      • \(.severity): \(.file): \(.message)"' | head -5
            fi
        else
            _pv="unknown"
            _agy_doc_warn "agy plugin validate returned no JSON (agy $_ver may not support it)"
        fi
        if (cd "$_root" && _llm_init_bounded 20 "$_bin" plugin list --json 2>/dev/null) \
                | jq -e 'map(.name) | index("llm-settings") != null' >/dev/null 2>&1; then
            echo "      ℹ️  agy plugin list includes llm-settings"
        else
            echo "      ℹ️  agy plugin list does not include llm-settings (it may only list installed plugins)"
        fi
    else
        echo "      skipped (no agy binary or no jq)"
    fi
    echo ""

    # ── 10. Collisions with user-level skills ─────────────────────────
    local _col=""
    if [ -d "$HOME/.agents/skills" ] && [ -d "$_sk" ]; then
        for _d in "$HOME/.agents/skills"/*/; do
            [ -d "$_d" ] || continue
            _n="$(basename "$_d")"
            [ -d "$_sk/$_n" ] && _col="${_col} $_n"
        done
        [ -n "$_col" ] && _agy_doc_warn "skill name(s) in both ~/.agents/skills and the repo:${_col} — agy may load either copy"
    fi

    # ── 11. Recent agy log errors (redacted) ──────────────────────────
    local _hits
    if [ -f "$_state/cli.log" ]; then
        _hits="$(tail -n 300 "$_state/cli.log" 2>/dev/null \
            | grep -E '^[EWF][0-9]{4} ' | grep -iE 'skill|agent|plugin|workspace' | tail -n 10 \
            | sed -E 's/(ya29\.|sk-|ghp_|gho_|github_pat_|AIza)[A-Za-z0-9._-]+/\1<redacted>/g;
                      s/(([Tt]oken|TOKEN|[Kk]ey|KEY|[Ss]ecret|SECRET|[Pp]assword|PASSWORD|[Aa]uthorization)[=:][[:space:]]*)[^[:space:]]+/\1<redacted>/g;
                      s/[A-Za-z0-9+\/_=-]{40,}/<redacted>/g' \
            | cut -c1-200)"
        if tail -n 300 "$_state/cli.log" 2>/dev/null | grep -q 'not logged into Antigravity'; then
            _agy_doc_warn "agy's last session logged 'You are not logged into Antigravity' — start agy and sign in, then re-check (workspace loading may depend on it)"
        fi
        if [ -n "$_hits" ]; then
            _agy_doc_warn "recent ~/.gemini/antigravity-cli/cli.log errors/warnings about skills/agents/plugins/workspace:"
            printf '%s\n' "$_hits" | sed 's/^/      │ /'
        fi
    fi
    echo ""

    # ── Fingerprint (diff between hosts) ──────────────────────────────
    local _sksha="none" _agsha="none"
    [ -d "$_sk" ] && _sksha="$(cd "$_root/.agents" && find skills -type f 2>/dev/null | LC_ALL=C sort \
        | while IFS= read -r _f; do cksum "$_f"; done | cksum | awk '{print $1}')"
    [ -d "$_ag" ] && _agsha="$(cd "$_root/.agents" && find agents -type f 2>/dev/null | LC_ALL=C sort \
        | while IFS= read -r _f; do cksum "$_f"; done | cksum | awk '{print $1}')"
    echo "--- agy-doctor fingerprint ---"
    {
        echo "agents_count=$_agents_count"
        echo "agents_sha=$_agsha"
        echo "agy_path=$(printf '%s' "$_bin" | sed "s|^$HOME|~|")"
        echo "agy_version=$_ver"
        echo "drift_count=$_drift"
        echo "host=$_host"
        echo "llm_settings_commit=$_src_commit"
        echo "os=$_os"
        echo "oversize_count=$_oversize"
        echo "plugin_validate=$_pv"
        echo "repo_commit=$_repo_commit"
        echo "skills_count=$_skills_count"
        echo "skills_sha=$_sksha"
        echo "trusted=$_trusted"
    } | LC_ALL=C sort
    echo "--- end fingerprint ---"
    echo ""

    # ── Summary ───────────────────────────────────────────────────────
    echo "   ── agy doctor summary ──────────────────────────"
    echo "   ❌ Failures: $_failed   ⚠️  Warnings: $_warned"
    if [ "$_failed" -eq 0 ] && [ -n "$_suspect" ]; then
        echo "   🧭 The deploy is correct on disk; the remaining difference is $_suspect."
        echo "      Compare with a working host:"
        echo "      diff <(ssh <good-host> 'cd <repo> && llm-init doctor --agy' | sed -n '/fingerprint ---/,/end fingerprint/p') \\"
        echo "           <(ssh <bad-host>  'cd <repo> && llm-init doctor --agy' | sed -n '/fingerprint ---/,/end fingerprint/p')"
    fi
    echo ""
    [ "$_failed" -gt 0 ] && return 1
    return 0
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_shell_bootstrap [--theme <name>]
#
# OPT-IN user-level bootstrap (never run by a repo deploy): installs the
# shell-matched gemini/vertex wrapper snippet to ~/.gemini-vertex.<shell> and
# adds a guarded source line to the matching rc file. Optionally sets
# ui.theme in ~/.gemini/settings.json (user scope ONLY — theme depends on
# each person's terminal background and must never land in repo settings).
# Detects the user's shell from $SHELL; never assumes zsh. The snippets are
# side-effect free at source time (no venv creation, no gcloud calls).
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_shell_bootstrap() {
    local _theme=""
    while [ $# -gt 0 ]; do
        case "$1" in
            --theme) shift; _theme="${1:-}"; [ -z "$_theme" ] && { echo "llm-init: --theme requires a value (e.g. 'ANSI Light')" >&2; return 2; }; shift ;;
            *) echo "llm-init: unknown --shell-bootstrap arg: '$1'" >&2; return 2 ;;
        esac
    done

    local _src_dir=""
    if [ -n "${BASH_SOURCE[0]:-}" ]; then
        _src_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../shell" 2>/dev/null && pwd)"
    fi
    [ -z "$_src_dir" ] && [ -d ".llm_settings/shell" ] && _src_dir="$(cd .llm_settings/shell && pwd)"
    if [ -z "$_src_dir" ] || [ ! -d "$_src_dir" ]; then
        echo "❌ shell-bootstrap: snippet directory not found (.llm_settings/shell/)" >&2
        return 1
    fi

    local _shell_name _rc _snippet
    case "${SHELL:-}" in
        */zsh)  _shell_name="zsh";  _rc="$HOME/.zshrc";  _snippet="gemini-vertex.zsh" ;;
        */bash) _shell_name="bash"; _rc="$HOME/.bashrc"; _snippet="gemini-vertex.bash" ;;
        *)
            echo "❌ shell-bootstrap: unsupported \$SHELL '${SHELL:-unset}' (zsh and bash supported)" >&2
            return 1 ;;
    esac

    local _dest="$HOME/.gemini-vertex.$_shell_name"
    echo "🐚 Shell bootstrap ($_shell_name)"
    cp "$_src_dir/$_snippet" "$_dest"
    if [ "$_shell_name" = "bash" ]; then
        bash -n "$_dest" || { echo "❌ $_dest failed bash -n" >&2; return 1; }
    else
        zsh -n "$_dest" 2>/dev/null || { echo "❌ $_dest failed zsh -n" >&2; return 1; }
    fi
    echo "   ✅ Installed $_dest (syntax-checked)"

    local _guard="[ -f \"\$HOME/.gemini-vertex.$_shell_name\" ] && . \"\$HOME/.gemini-vertex.$_shell_name\""
    if [ -f "$_rc" ] && grep -qF ".gemini-vertex.$_shell_name" "$_rc"; then
        echo "   ✅ $_rc already sources the snippet"
    else
        printf '\n# Gemini CLI via Vertex AI (installed by llm-init --shell-bootstrap)\n%s\n' "$_guard" >> "$_rc"
        echo "   ✅ Added guarded source line to $_rc"
    fi

    if [ -n "$_theme" ]; then
        local _usettings="$HOME/.gemini/settings.json"
        if command -v jq >/dev/null 2>&1; then
            mkdir -p "$HOME/.gemini"
            [ -f "$_usettings" ] || printf '{}' > "$_usettings"
            local _tmp="$_usettings.sb.$$"
            jq --arg t "$_theme" '.ui.theme = $t' "$_usettings" > "$_tmp" && \mv -f "$_tmp" "$_usettings" \
                && echo "   ✅ Set ui.theme='$_theme' in $_usettings (user scope only)"
        else
            echo "   ⚠️  jq not found — set ui.theme manually in $_usettings" >&2
        fi
    fi
    echo "   Done. Open a new shell (or: . $_rc) to pick up the wrapper."
    echo ""
    echo "♊ Gemini CLI user setup"
    _llm_init_gemini_user_setup false
    echo ""
    echo "🛰️  Antigravity CLI (agy) user setup"
    _llm_init_agy_user_setup false
    echo ""
    echo "⌨️  Vim mode defaults"
    _llm_init_vim_setup false claude agy
    echo ""
    echo "📊 Status line"
    _llm_init_statusline_setup false "$(cd "$_src_dir/../.." 2>/dev/null && pwd)" claude agy grok
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_agy_user_setup <dry_run> [llm_settings_root]
#
# User-level Antigravity CLI (agy) setup for the person running llm-init — the
# agy counterpart of the gemini/vertex wrapper. Runs on every deploy that has agy
# in the tool selection, from --shell-bootstrap, and as `llm-init --agy-setup`.
# Touches only $HOME, never the repo, and writes no secrets:
#   1. installs agy to ~/.local/bin with Google's installer when no agy exists
#      (never reinstalls or updates one: agy self-updates)
#   2. sets gcp.project / gcp.location in ~/.gemini/antigravity-cli/settings.json,
#      keeping every other key (trustedWorkspaces, permissions, ...)
#   3. installs ~/.agy-vertex.sh (ADC login check + default model) and one guarded
#      source line in ~/.zshrc or ~/.bashrc — not when agy() is already defined
#      in the rc file or ~/.aliasesrc (the user's own wrapper wins)
# Idempotent; dry-run writes nothing. Failures warn and never abort the deploy.
#   LLM_INIT_NO_AGY_SETUP=1    skip all of it      (also: llm-init --no-agy-setup)
#   LLM_INIT_NO_AGY_INSTALL=1  skip only the binary install
#   AGY_VERTEX_PROJECT         project  (default: $GEMINI_VERTEX_PROJECT, then ot-data-rca-dev)
#   AGY_DEFAULT_MODEL          model    (default: gemini-4-carbon-high)
# Rollback: delete ~/.agy-vertex.sh and its line in the rc file; the gcp keys are
# the same ones agy's own /settings writes.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_agy_user_setup() {
    local _dry="${1:-false}" _root="${2:-}"
    if [ "${LLM_INIT_NO_AGY_SETUP:-}" = "1" ]; then
        echo "   ⏭️  skipped (LLM_INIT_NO_AGY_SETUP=1)"
        return 0
    fi
    local _project="${AGY_VERTEX_PROJECT:-${GEMINI_VERTEX_PROJECT:-ot-data-rca-dev}}"
    local _model="${AGY_DEFAULT_MODEL:-gemini-4-carbon-high}"
    local _url="https://antigravity.google/cli/install.sh"   # Google's official agy installer
    local _install="curl -fsSL $_url | bash"

    # ── 1. binary ──
    local _bin="$HOME/.local/bin/agy"
    [ -x "$_bin" ] || _bin="$(type -P agy 2>/dev/null || true)"
    if [ -n "$_bin" ]; then
        echo "   ✅ agy present: $_bin"
    elif [ "${LLM_INIT_NO_AGY_INSTALL:-}" = "1" ]; then
        echo "   ⚠️  agy not installed (LLM_INIT_NO_AGY_INSTALL=1) — install: $_install"
    elif [ "$_dry" = true ]; then
        echo "   [dry-run] would install agy: $_install"
    elif ! command -v curl >/dev/null 2>&1; then
        echo "   ⚠️  agy not installed and curl not found — install: $_install"
    else
        echo "   ⬇️  Installing agy with Google's installer (→ ~/.local/bin)..."
        curl -fsSL "$_url" | bash
        _bin="$HOME/.local/bin/agy"
        [ -x "$_bin" ] || _bin="$(type -P agy 2>/dev/null || true)"
        if [ -n "$_bin" ]; then
            echo "   ✅ agy installed: $_bin"
        else
            echo "   ⚠️  agy install failed — retry: $_install"
        fi
    fi

    # ── 2. settings.json: gcp project + location ──
    local _sf="$HOME/.gemini/antigravity-cli/settings.json"
    if ! command -v jq >/dev/null 2>&1; then
        echo "   ⚠️  jq not found — set gcp.project=$_project and gcp.location=global in $_sf yourself"
    elif [ -s "$_sf" ] && ! jq empty "$_sf" >/dev/null 2>&1; then
        echo "   ⚠️  $_sf is not valid JSON — left unchanged; fix it, then re-run llm-init"
    elif [ -s "$_sf" ] && jq -e --arg p "$_project" '.gcp.project == $p and .gcp.location == "global"' "$_sf" >/dev/null 2>&1; then
        echo "   ✅ agy settings: gcp.project=$_project, gcp.location=global"
    elif [ "$_dry" = true ]; then
        echo "   [dry-run] would set gcp.project=$_project, gcp.location=global in $_sf"
    else
        local _tmp="$_sf.llm-init.$$" _filter='.gcp = ((.gcp // {}) + {project: $p, location: "global"})'
        mkdir -p "${_sf%/*}"
        if [ -s "$_sf" ]; then
            jq --arg p "$_project" "$_filter" "$_sf" > "$_tmp" 2>/dev/null
        else
            jq -n --arg p "$_project" "{} | $_filter" > "$_tmp" 2>/dev/null
        fi
        if [ -s "$_tmp" ] && jq empty "$_tmp" >/dev/null 2>&1; then
            \mv -f "$_tmp" "$_sf"
            echo "   ✅ agy settings: gcp.project=$_project, gcp.location=global ($_sf)"
        else
            rm -f "$_tmp"
            echo "   ⚠️  could not update $_sf"
        fi
    fi

    # ── 3. shell wrapper + rc line ──
    local _snip="" _dest="$HOME/.agy-vertex.sh" _rc=""
    if [ -n "$_root" ] && [ -f "$_root/.llm_settings/shell/agy-vertex.sh" ]; then
        _snip="$_root/.llm_settings/shell/agy-vertex.sh"
    elif [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "$(dirname "${BASH_SOURCE[0]}")/../shell/agy-vertex.sh" ]; then
        _snip="$(cd "$(dirname "${BASH_SOURCE[0]}")/../shell" && pwd)/agy-vertex.sh"
    fi
    case "${SHELL:-}" in
        */zsh)  _rc="$HOME/.zshrc" ;;
        */bash) _rc="$HOME/.bashrc" ;;
    esac
    # shellcheck disable=SC2016  # $HOME must stay literal in the rc line
    local _line='[ -f "$HOME/.agy-vertex.sh" ] && . "$HOME/.agy-vertex.sh"'
    if [ -z "$_snip" ]; then
        echo "   ⚠️  agy-vertex.sh not found in llm_settings — shell wrapper skipped"
    else
        if cmp -s "$_snip" "$_dest"; then
            echo "   ✅ $_dest up to date"
        elif [ "$_dry" = true ]; then
            echo "   [dry-run] would install $_dest"
        elif bash -n "$_snip" && cp "$_snip" "$_dest"; then
            echo "   ✅ installed $_dest"
        else
            echo "   ⚠️  could not install $_dest"
        fi
        if [ -z "$_rc" ]; then
            echo "   ⚠️  unsupported shell '${SHELL:-unset}' (zsh and bash supported) — add to your rc: $_line"
        elif [ -f "$_rc" ] && grep -qF '.agy-vertex.sh' "$_rc"; then
            echo "   ✅ $_rc sources $_dest"
        elif grep -Eqs '^[[:space:]]*(function[[:space:]]+agy([[:space:]]|\(|\{|$)|agy[[:space:]]*\(\))' "$_rc" "$HOME/.aliasesrc"; then
            echo "   ℹ️  agy() is already defined in your shell setup — $_dest not sourced; make its default model $_model there"
        elif [ "$_dry" = true ]; then
            echo "   [dry-run] would add to $_rc: $_line"
        else
            printf '\n# Antigravity CLI (agy) on the team Google Cloud project (added by llm-init)\n%s\n' "$_line" >> "$_rc"
            echo "   ✅ $_rc sources $_dest (open a new shell)"
        fi
    fi

    # ── 4. summary (read-only) ──
    local _ver="not installed" _adc="gcloud not found — https://cloud.google.com/sdk/docs/install"
    if [ -n "$_bin" ] && [ -x "$_bin" ]; then _ver="$("$_bin" --version 2>/dev/null | head -1)"; fi
    if command -v gcloud >/dev/null 2>&1; then
        if gcloud auth application-default print-access-token >/dev/null 2>&1; then
            _adc="valid"
        else
            _adc="missing — the first agy run logs in (gcloud auth application-default login)"
        fi
    fi
    echo "   agy ${_ver:-unknown} | project $_project | default model $_model | ADC $_adc"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_vim_setup <dry_run> <tool>...   (tools: claude, agy)
#
# Vim mode as the default prompt editor for the person running llm-init. Runs on
# every deploy (claude always; agy when it is in the tool selection) and from
# --shell-bootstrap. Touches only $HOME, never the repo, and writes no secrets:
#   claude → ~/.claude/settings.json                   editorMode=vim, vimInsertModeRemaps {jj: <Esc>}
#   agy    → ~/.gemini/antigravity-cli/settings.json   editorMode=vim, vimInsertFirst=true
# A key is added only when it is absent: a choice the person already made (for
# example editorMode "normal") is never changed. Every other key is kept.
# Idempotent; dry-run writes nothing. Failures warn and never abort the deploy.
#   LLM_INIT_NO_VIM=1   skip all of it   (also: llm-init --no-vim)
# Rollback: /config (Claude Code) or /settings (agy), or delete those keys.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_vim_setup() {
    local _dry="${1:-false}"; shift || true
    if [ "${LLM_INIT_NO_VIM:-}" = "1" ]; then
        echo "   ⏭️  Vim mode defaults: skipped (LLM_INIT_NO_VIM=1)"
        return 0
    fi
    local _t
    for _t in "$@"; do
        case "$_t" in
            claude) _llm_init_vim_defaults "$_dry" "$HOME/.claude/settings.json" "Claude Code" \
                        '{"editorMode":"vim","vimInsertModeRemaps":{"jj":"<Esc>"}}' ;;
            agy)    _llm_init_vim_defaults "$_dry" "$HOME/.gemini/antigravity-cli/settings.json" "agy" \
                        '{"editorMode":"vim","vimInsertFirst":true}' ;;
        esac
    done
}

# _llm_init_vim_defaults <dry_run> <settings_file> <label> <defaults_json>
# Adds each top-level key of <defaults_json> that <settings_file> lacks, keeping
# the file's own keys and their order. Missing file → created. Invalid JSON or a
# non-object → left unchanged with a warning.
_llm_init_vim_defaults() {
    local _dry="$1" _sf="$2" _label="$3" _defs="$4"
    if ! command -v jq >/dev/null 2>&1; then
        echo "   ⚠️  $_label: jq not found — set vim mode yourself in $_sf"
        return 0
    fi
    local _cur='{}'
    if [ -s "$_sf" ]; then
        if ! jq -e 'type == "object"' "$_sf" >/dev/null 2>&1; then
            echo "   ⚠️  $_label: $_sf is not valid JSON (or not an object) — left unchanged; fix it, then re-run llm-init"
            return 0
        fi
        _cur="$(cat "$_sf")"
    fi
    local _missing
    _missing="$(jq -r --argjson d "$_defs" '. as $o | [$d | keys_unsorted[] | select(. as $k | $o | has($k) | not)] | join(", ")' <<<"$_cur" 2>/dev/null)"
    if [ -z "$_missing" ]; then
        echo "   ✅ $_label: vim defaults already set (editorMode=$(jq -r '.editorMode | tostring' <<<"$_cur" 2>/dev/null)), left as is"
        return 0
    fi
    if [ "$_dry" = true ]; then
        echo "   [dry-run] $_label: would add $_missing (vim mode) to $_sf"
        return 0
    fi
    local _tmp="$_sf.llm-init.$$"
    mkdir -p "${_sf%/*}"
    if jq --argjson d "$_defs" '. as $o | . + ($d | with_entries(select(.key as $k | ($o | has($k)) | not)))' <<<"$_cur" > "$_tmp" 2>/dev/null \
       && [ -s "$_tmp" ] && jq empty "$_tmp" >/dev/null 2>&1; then
        \mv -f "$_tmp" "$_sf"
        echo "   ✅ $_label: vim mode on (added $_missing) → $_sf"
    else
        rm -f "$_tmp"
        echo "   ⚠️  $_label: could not update $_sf"
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_statusline_setup <dry_run> <llm_settings_root> <tool>...   (claude, agy, grok)
#
# One status line for every CLI that runs a status-line command (LLMS-85). Runs on
# every deploy (claude always; agy and grok when selected) and from
# --shell-bootstrap. Touches only $HOME, never the repo, writes no secrets:
#   claude → ~/.claude/statusline.sh;  statusLine {type:command} in ~/.claude/settings.json
#   agy    → ~/.gemini/antigravity-cli/statusline.sh;  statusLine {…, stack_with_default:true}
#            and usageIndicators ["context","quota","reset"] in its settings.json
#   grok   → ~/.grok/statusline.sh;  [ui.status_line] type="command" in ~/.grok/config.toml
#            (Grok reads a command status line only from the user's own config)
# The script (.llm_settings/statusline/statusline.sh) carries a marker line. A script
# without it is the person's own: the first time it is kept as <file>.pre-llm-init and
# replaced; once that backup exists, a markerless script is left alone. A setting is
# added only when absent; a statusLine that already runs another command is kept.
# Codex (MCP provider only), Gemini CLI, Pi, Oh My Pi (built-in footers), Copilot and
# Crush have no status-line command, so they get nothing.
# Idempotent; dry-run writes nothing. Failures warn and never abort the deploy.
#   LLM_INIT_NO_STATUSLINE=1   skip all of it   (also: llm-init --no-statusline)
# Rollback: delete the statusLine key / [ui.status_line] section and the script;
# restore <file>.pre-llm-init if present.
# ─────────────────────────────────────────────────────────────────────────────
_LLM_INIT_STATUSLINE_MARKER="# llm-init statusline (LLMS-85)"

_llm_init_statusline_setup() {
    local _dry="${1:-false}" _root="${2:-}"; shift 2 || true
    if [ "${LLM_INIT_NO_STATUSLINE:-}" = "1" ]; then
        echo "   ⏭️  Status line: skipped (LLM_INIT_NO_STATUSLINE=1)"
        return 0
    fi
    local _src="$_root/.llm_settings/statusline/statusline.sh"
    [ -f "$_src" ] || _src="$_root/statusline/statusline.sh"
    if [ ! -f "$_src" ]; then
        echo "   ⚠️  Status line: script not found under $_root — skipped"
        return 0
    fi
    local _t
    for _t in "$@"; do
        case "$_t" in
            claude)
                _llm_init_statusline_script "$_dry" "$_src" "$HOME/.claude/statusline.sh" "Claude Code" \
                    && _llm_init_statusline_json "$_dry" "$HOME/.claude/settings.json" "Claude Code" \
                        '{"type":"command","command":"~/.claude/statusline.sh"}' '{}' ;;
            agy)
                _llm_init_statusline_script "$_dry" "$_src" "$HOME/.gemini/antigravity-cli/statusline.sh" "agy" \
                    && _llm_init_statusline_json "$_dry" "$HOME/.gemini/antigravity-cli/settings.json" "agy" \
                        '{"type":"command","command":"~/.gemini/antigravity-cli/statusline.sh","stack_with_default":true}' \
                        '{"usageIndicators":["context","quota","reset"]}' ;;
            grok)
                _llm_init_statusline_script "$_dry" "$_src" "$HOME/.grok/statusline.sh" "Grok" \
                    && _llm_init_statusline_toml "$_dry" "$HOME/.grok/config.toml" ;;
        esac
    done
}

# _llm_init_statusline_script <dry_run> <src> <dest> <label> — rc 0 when <dest> is
# llm-init's script after the call (or would be, in a dry run); rc 1 when kept as the
# person's own.
_llm_init_statusline_script() {
    local _dry="$1" _src="$2" _dst="$3" _label="$4"
    if [ -f "$_dst" ] && cmp -s "$_src" "$_dst"; then
        echo "   ✅ $_label: status line script up to date ($_dst)"
        return 0
    fi
    if [ -f "$_dst" ] && ! grep -qF "$_LLM_INIT_STATUSLINE_MARKER" "$_dst" 2>/dev/null; then
        if [ -e "$_dst.pre-llm-init" ]; then
            echo "   ℹ️  $_label: $_dst is your own script (backup $_dst.pre-llm-init exists) — left as is"
            return 1
        fi
        if [ "$_dry" = true ]; then
            echo "   [dry-run] $_label: would keep your $_dst as $_dst.pre-llm-init and install the llm-init status line"
            return 0
        fi
        \cp -p "$_dst" "$_dst.pre-llm-init" || { echo "   ⚠️  $_label: could not back up $_dst — left as is"; return 1; }
        echo "   📦 $_label: kept your previous script as $_dst.pre-llm-init"
    fi
    if [ "$_dry" = true ]; then
        echo "   [dry-run] $_label: would install $_dst"
        return 0
    fi
    mkdir -p "${_dst%/*}" && \cp -f "$_src" "$_dst" && chmod 755 "$_dst" \
        && { echo "   ✅ $_label: status line script installed → $_dst"; return 0; }
    echo "   ⚠️  $_label: could not write $_dst"
    return 1
}

# _llm_init_statusline_json <dry_run> <settings> <label> <statusLine_json> <extra_defaults_json>
# Sets statusLine when absent (kept when it already runs any command) and adds each
# key of <extra_defaults_json> the file lacks. Every other key is kept.
_llm_init_statusline_json() {
    local _dry="$1" _sf="$2" _label="$3" _sl="$4" _extra="$5"
    if ! command -v jq >/dev/null 2>&1; then
        echo "   ⚠️  $_label: jq not found — add statusLine to $_sf yourself"
        return 0
    fi
    local _cur='{}'
    if [ -s "$_sf" ]; then
        if ! jq -e 'type == "object"' "$_sf" >/dev/null 2>&1; then
            echo "   ⚠️  $_label: $_sf is not valid JSON (or not an object) — left unchanged"
            return 0
        fi
        _cur="$(cat "$_sf")"
    fi
    local _want _have
    _want="$(jq -r '.command' <<<"$_sl")"
    _have="$(jq -r '.statusLine.command // empty' <<<"$_cur" 2>/dev/null)"
    local _filter='. as $o
        | (if ($o | has("statusLine")) then . else . + {statusLine: $sl} end)
        | . + ($x | with_entries(select(.key as $k | ($o | has($k)) | not)))'
    local _new
    _new="$(jq --argjson sl "$_sl" --argjson x "$_extra" "$_filter" <<<"$_cur" 2>/dev/null)" || _new=""
    if [ -z "$_new" ]; then
        echo "   ⚠️  $_label: could not update $_sf"
        return 0
    fi
    if [ -n "$_have" ] && [ "$_have" != "$_want" ]; then
        echo "   ℹ️  $_label: statusLine already runs '$_have' — left as is (llm-init's script: $_want)"
    fi
    if [ "$(jq -S . <<<"$_new")" = "$(jq -S . <<<"$_cur")" ]; then
        [ "$_have" = "$_want" ] && echo "   ✅ $_label: statusLine already set in $_sf"
        return 0
    fi
    if [ "$_dry" = true ]; then
        echo "   [dry-run] $_label: would set the status line in $_sf"
        return 0
    fi
    local _tmp="$_sf.llm-init.$$"
    mkdir -p "${_sf%/*}"
    if printf '%s\n' "$_new" > "$_tmp" && jq empty "$_tmp" >/dev/null 2>&1; then
        \mv -f "$_tmp" "$_sf"
        echo "   ✅ $_label: status line set → $_sf"
    else
        rm -f "$_tmp"
        echo "   ⚠️  $_label: could not update $_sf"
    fi
}

# _llm_init_statusline_toml <dry_run> <config.toml> — appends [ui.status_line] when the
# file has no such section; an existing section (any type) is the person's choice.
_llm_init_statusline_toml() {
    local _dry="$1" _cf="$2"
    if [ -f "$_cf" ] && grep -qE '^[[:space:]]*\[ui\.status_line\][[:space:]]*(#.*)?$' "$_cf"; then
        if grep -qF '~/.grok/statusline.sh' "$_cf"; then
            echo "   ✅ Grok: [ui.status_line] already set in $_cf"
        else
            echo "   ℹ️  Grok: $_cf already has its own [ui.status_line] — left as is"
        fi
        return 0
    fi
    if [ "$_dry" = true ]; then
        echo "   [dry-run] Grok: would add [ui.status_line] to $_cf"
        return 0
    fi
    mkdir -p "${_cf%/*}"
    {
        [ -s "$_cf" ] && [ -n "$(tail -c 1 "$_cf")" ] && echo
        [ -s "$_cf" ] && echo
        echo "# Added by llm-init (LLMS-85): shared status line script."
        echo "[ui.status_line]"
        echo 'type = "command"'
        echo 'command = "~/.grok/statusline.sh"'
    } >> "$_cf" && echo "   ✅ Grok: status line set → $_cf (restart grok to pick it up)"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_gemini_user_setup <dry_run> [llm_settings_root]
#
# User-level Gemini CLI setup for the person running llm-init, so `gemini` runs on
# Vertex AI (the team Google Cloud project) with gemini-4-carbon by default. Runs
# on every deploy that has gemini in the tool selection, from --shell-bootstrap,
# and as `llm-init --gemini-setup`. Touches only $HOME, never the repo, no secrets:
#   1. sets security.auth.selectedType = "vertex-ai" in ~/.gemini/settings.json,
#      keeping every other key. A saved "gemini-api-key" overrides the wrapper's
#      GOOGLE_GENAI_USE_VERTEXAI=true and sends requests to AI Studio instead.
#   2. installs ~/.gemini-vertex.<zsh|bash> (ADC login + default model) and one
#      guarded source line in ~/.zshrc or ~/.bashrc — not when gemini() is already
#      defined in the rc file or ~/.aliasesrc (the user's own wrapper wins)
# Never installs Gemini CLI itself (npm or Homebrew: the user's choice).
# Idempotent; dry-run writes nothing. Failures warn and never abort the deploy.
#   LLM_INIT_NO_GEMINI_SETUP=1  skip all of it   (also: llm-init --no-gemini-setup)
#   GEMINI_VERTEX_PROJECT       project (default ot-data-rca-dev)
#   GEMINI_VERTEX_MODEL         model   (default gemini-4-carbon)
# Rollback: delete ~/.gemini-vertex.<shell> and its rc line; pick another sign-in
# method with /auth inside gemini.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_gemini_user_setup() {
    local _dry="${1:-false}" _root="${2:-}"
    if [ "${LLM_INIT_NO_GEMINI_SETUP:-}" = "1" ]; then
        echo "   ⏭️  skipped (LLM_INIT_NO_GEMINI_SETUP=1)"
        return 0
    fi
    local _project="${GEMINI_VERTEX_PROJECT:-ot-data-rca-dev}"
    local _model="${GEMINI_VERTEX_MODEL:-gemini-4-carbon}"

    # ── 1. settings.json: sign in through Vertex AI ──
    local _sf="$HOME/.gemini/settings.json" _cur="none"
    if ! command -v jq >/dev/null 2>&1; then
        echo "   ⚠️  jq not found — set security.auth.selectedType to \"vertex-ai\" in $_sf yourself (or /auth in gemini)"
    elif [ -s "$_sf" ] && ! jq empty "$_sf" >/dev/null 2>&1; then
        echo "   ⚠️  $_sf is not valid JSON — left unchanged; fix it, then re-run llm-init"
        _cur="unknown"
    else
        [ -s "$_sf" ] && _cur="$(jq -r '.security.auth.selectedType // "none"' "$_sf" 2>/dev/null)"
        if [ "$_cur" = "vertex-ai" ]; then
            echo "   ✅ Gemini CLI auth: vertex-ai"
        elif [ "$_dry" = true ]; then
            echo "   [dry-run] would set security.auth.selectedType=vertex-ai in $_sf (now: $_cur)"
        else
            local _tmp="$_sf.llm-init.$$" _filter='.security.auth.selectedType = "vertex-ai"'
            mkdir -p "${_sf%/*}"
            if [ -s "$_sf" ]; then
                jq "$_filter" "$_sf" > "$_tmp" 2>/dev/null
            else
                jq -n "{} | $_filter" > "$_tmp" 2>/dev/null
            fi
            if [ -s "$_tmp" ] && jq empty "$_tmp" >/dev/null 2>&1; then
                \mv -f "$_tmp" "$_sf"
                echo "   ✅ Gemini CLI auth: vertex-ai (was $_cur) in $_sf"
                _cur="vertex-ai"
            else
                rm -f "$_tmp"
                echo "   ⚠️  could not update $_sf"
            fi
        fi
    fi

    # ── 2. shell wrapper + rc line ──
    local _sh="" _rc=""
    case "${SHELL:-}" in
        */zsh)  _sh="zsh";  _rc="$HOME/.zshrc" ;;
        */bash) _sh="bash"; _rc="$HOME/.bashrc" ;;
    esac
    local _snip="" _dest="$HOME/.gemini-vertex.$_sh"
    if [ -z "$_sh" ]; then
        echo "   ⚠️  unsupported shell '${SHELL:-unset}' (zsh and bash supported) — Gemini wrapper skipped"
    else
        if [ -n "$_root" ] && [ -f "$_root/.llm_settings/shell/gemini-vertex.$_sh" ]; then
            _snip="$_root/.llm_settings/shell/gemini-vertex.$_sh"
        elif [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "$(dirname "${BASH_SOURCE[0]}")/../shell/gemini-vertex.$_sh" ]; then
            _snip="$(cd "$(dirname "${BASH_SOURCE[0]}")/../shell" && pwd)/gemini-vertex.$_sh"
        fi
        local _line="[ -f \"\$HOME/.gemini-vertex.$_sh\" ] && . \"\$HOME/.gemini-vertex.$_sh\""
        if [ -z "$_snip" ]; then
            echo "   ⚠️  gemini-vertex.$_sh not found in llm_settings — shell wrapper skipped"
        else
            if cmp -s "$_snip" "$_dest"; then
                echo "   ✅ $_dest up to date"
            elif [ "$_dry" = true ]; then
                echo "   [dry-run] would install $_dest"
            elif { [ "$_sh" = bash ] && bash -n "$_snip"; } || { [ "$_sh" = zsh ] && { ! command -v zsh >/dev/null 2>&1 || zsh -n "$_snip"; }; }; then
                cp "$_snip" "$_dest" && echo "   ✅ installed $_dest"
            else
                echo "   ⚠️  $_snip failed its syntax check — not installed"
            fi
            if [ -f "$_rc" ] && grep -qF ".gemini-vertex.$_sh" "$_rc"; then
                echo "   ✅ $_rc sources $_dest"
            elif grep -Eqs '^[[:space:]]*(function[[:space:]]+gemini([[:space:]]|\(|\{|$)|gemini[[:space:]]*\(\))' "$_rc" "$HOME/.aliasesrc"; then
                echo "   ℹ️  gemini() is already defined in your shell setup — $_dest not sourced; make its default model $_model there"
            elif [ "$_dry" = true ]; then
                echo "   [dry-run] would add to $_rc: $_line"
            else
                printf '\n# Gemini CLI via Vertex AI (added by llm-init)\n%s\n' "$_line" >> "$_rc"
                echo "   ✅ $_rc sources $_dest (open a new shell)"
            fi
        fi
    fi

    # ── 3. summary (read-only) ──
    local _bin _ver="not installed — install Gemini CLI (npm package @google/gemini-cli)"
    _bin="$HOME/.local/bin/gemini"
    [ -x "$_bin" ] || _bin="$(type -P gemini 2>/dev/null || true)"
    if [ -n "$_bin" ]; then _ver="$("$_bin" --version 2>/dev/null | head -1)"; fi
    echo "   gemini ${_ver:-unknown} | project $_project | default model $_model | auth $_cur"
}

# _llm_init_ask_yn <question> — rc 0 only when a person at a terminal answers y.
# Without a terminal on stdin (CI, agents, `</dev/null`, pipes) it never waits:
# it prints that the step was skipped and returns 1 (the prompts default to No).
_llm_init_ask_yn() {
    if [ ! -t 0 ]; then
        echo "   ℹ️  $1 — skipped (non-interactive)"
        return 1
    fi
    local _ans=""
    read -r -p "   $1 [y/N] " -n 1 _ans || true
    echo
    [[ "$_ans" =~ ^[Yy]$ ]]
}

# _llm_init_time_limited <seconds> <cmd> [args...] — run cmd in its own process
# group; after <seconds> kill the whole group (uvx/python children included) and
# return 142. Portable (perl ships with macOS and every common Linux). Without
# perl the command runs unbounded.
_llm_init_time_limited() {
    local _secs="$1"; shift
    if ! command -v perl >/dev/null 2>&1; then "$@"; return $?; fi
    perl -e '
        my $t = shift; my $p = fork; die "fork: $!" unless defined $p;
        if (!$p) { setpgrp(0, 0); exec @ARGV or exit 127 }
        $SIG{ALRM} = sub { kill "TERM", -$p; sleep 1; kill "KILL", -$p; waitpid($p, 0); exit 142 };
        alarm $t; waitpid($p, 0);
        exit($? & 127 ? 128 + ($? & 127) : $? >> 8);
    ' "$_secs" "$@"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_merge_claude_md <src> <tgt> <dry_run>
#
# Smart CLAUDE.md deployment:
#   - No target       → the llm-init block plus a short project stub for this
#                       repo (never llm_settings' own project sections)
#   - Has markers     → replace only the llm-init block, preserve repo sections
#   - No markers      → preserve entirely (repo owns its own CLAUDE.md)
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_merge_claude_md() {
    local _src="$1"
    local _tgt="$2"
    local _dry_run="${3:-false}"

    local _start_marker="## LLM OPERATING CONTEXT (llm-init)"
    local _end_marker="END OF LLM OPERATING CONTEXT (llm-init)"

    # Case 1: No target — the llm-init block plus a project stub. The source file
    # is llm_settings' own CLAUDE.md, so its other sections (knowledge map, project
    # identity, key files) describe llm_settings and must not be copied.
    if [ ! -f "$_tgt" ]; then
        if $_dry_run; then
            echo "   ℹ️  [dry-run] Would deploy CLAUDE.md (new)"
            return 0
        fi
        if ! grep -q "$_start_marker" "$_src" || ! grep -q "$_end_marker" "$_src"; then
            echo "   ⚠️  Source CLAUDE.md missing llm-init markers; skipping"
            return 1
        fi
        local _s1 _s2 _repo _url
        _s1=$(( $(grep -n "$_start_marker" "$_src" | head -1 | cut -d: -f1) - 1 ))
        _s2=$(( $(grep -n "$_end_marker"   "$_src" | head -1 | cut -d: -f1) + 1 ))
        _url="$(git config --get remote.origin.url 2>/dev/null || true)"
        if [ -n "$_url" ]; then
            _repo="$(printf '%s' "$_url" | sed -E 's#\.git$##; s#^.*[:/]([^/]+/[^/]+)$#\1#')"
        else
            _repo="$(basename "$PWD")"
        fi
        {
            printf '# %s\n\n' "$(basename "$_tgt")"
            sed -n "${_s1},${_s2}p" "$_src"
            printf '\n'
            printf '──────────────────────────────────────────────────────────────────────────────\n'
            printf '## PROJECT\n'
            printf '──────────────────────────────────────────────────────────────────────────────\n\n'
            printf '| Field | Value |\n|-------|-------|\n'
            printf '| **Repo** | %s |\n' "$_repo"
            printf '| **Purpose** | _Describe what this project does and who uses it._ |\n'
            printf '| **Language** | _Main languages and tools._ |\n\n'
            printf '### Key files\n\n- _List the files an assistant should read first._\n'
        } > "$_tgt"
        echo "   ✅ $(basename "$_tgt") deployed (new: llm-init block + project stub to fill in)"
        return 0
    fi

    # Case 2: Target exists WITHOUT markers — preserve entirely
    if ! grep -q "$_start_marker" "$_tgt"; then
        echo "   ✅ CLAUDE.md preserved (no llm-init markers; repo-specific file kept as-is)"
        return 0
    fi

    # Case 3: Target exists WITH markers — replace only the llm-init block
    if ! grep -q "$_start_marker" "$_src"; then
        echo "   ⚠️  Source CLAUDE.md missing llm-init markers; skipping merge"
        return 1
    fi

    if $_dry_run; then
        echo "   ℹ️  [dry-run] Would update llm-init block in existing CLAUDE.md (repo sections preserved)"
        return 0
    fi

    # Line-number-based extraction (portable: macOS + Linux)
    local _tgt_start _tgt_end _src_start _src_end
    _tgt_start=$(grep -n "$_start_marker" "$_tgt" | head -1 | cut -d: -f1)
    _tgt_end=$(grep -n "$_end_marker"   "$_tgt" | head -1 | cut -d: -f1)
    _src_start=$(grep -n "$_start_marker" "$_src" | head -1 | cut -d: -f1)
    _src_end=$(grep -n "$_end_marker"   "$_src" | head -1 | cut -d: -f1)

    # The ── ruler line before start marker and after end marker belong to the block
    local _tgt_block_start=$(( _tgt_start - 1 ))
    local _tgt_block_end=$(( _tgt_end + 1 ))
    local _src_block_start=$(( _src_start - 1 ))
    local _src_block_end=$(( _src_end + 1 ))

    local _tmpfile
    _tmpfile="$(mktemp "${_tgt}.merge.XXXXXX")"

    {
        head -n $(( _tgt_block_start - 1 )) "$_tgt"
        sed -n "${_src_block_start},${_src_block_end}p" "$_src"
        tail -n +$(( _tgt_block_end + 1 )) "$_tgt"
    } > "$_tmpfile"

    \mv -f "$_tmpfile" "$_tgt"
    echo "   ✅ CLAUDE.md updated (llm-init block refreshed, repo-specific sections preserved)"

    # Older llm-init versions copied llm_settings' own project sections into new
    # repos. Point that out (never edit repo sections), except in llm_settings.
    local _src_top _tgt_top
    _src_top="$(cd "$(dirname "$_src")" && git rev-parse --show-toplevel 2>/dev/null || pwd -P)"
    _tgt_top="$(cd "$(dirname "$_tgt")" && git rev-parse --show-toplevel 2>/dev/null || pwd -P)"
    if [ "$_src_top" != "$_tgt_top" ] \
        && grep -qE '^\| \*\*Repo\*\* \| idallasj(labs)?/llm_settings \|' "$_tgt"; then
        echo "   ⚠️  $(basename "$_tgt") still has llm_settings' own project sections (from an older llm-init):"
        echo "      replace the PROJECT IDENTITY / Key Files / knowledge-map parts with this repo's."
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_append_missing_lines <template> <target> <dry_run> <label>
#   Append-only merge for line lists (.gitignore, .gitallowed). Adds the
#   template's non-blank, non-comment lines that the target does not already
#   contain verbatim, after a one-time marker. Existing lines are never
#   rewritten, reordered or removed, so the repo's own ordering (including
#   `!negation` rules), comments and blank lines survive. Idempotent.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_append_missing_lines() {
    local _tpl="$1" _tgt="$2" _dry_run="${3:-false}" _label="${4:-$2}" _missing _n
    _missing="$(awk 'NR==FNR { have[$0]=1; next }
                     /^[[:space:]]*$/ || /^[[:space:]]*#/ { next }
                     !($0 in have) && !seen[$0]++' "$_tgt" "$_tpl")"
    if [ -z "$_missing" ]; then
        echo "   ✅ $_label already has all template patterns"
        return 0
    fi
    _n="$(printf '%s\n' "$_missing" | wc -l | tr -d ' ')"
    if $_dry_run; then
        echo "   ℹ️  [dry-run] Would append $_n missing template pattern(s) to $_label"
        return 0
    fi
    {
        # Make sure the existing last line is terminated before appending.
        [ -s "$_tgt" ] && [ -n "$(tail -c1 "$_tgt")" ] && printf '\n'
        printf '\n# ── added by llm-init ──\n%s\n' "$_missing"
    } >> "$_tgt"
    echo "   ✅ $_label: appended $_n missing template pattern(s); existing lines untouched"
}

# ─────────────────────────────────────────────────────────────────────────────
# Deploy manifest (.llm_settings/repo-deployed-files)
#
# Repos keep their own agents, skills and commands next to the ones llm-init
# deploys (.claude/agents, .claude/skills, .gemini/agents, .codex/agents, ...).
# llm-init therefore never wipes those folders. It records every file it
# deploys there and, on the next run, removes only files that were in the
# previous manifest and are no longer deployed (e.g. a retired skill).
# Without a manifest (first run of this version) nothing is removed.
# ─────────────────────────────────────────────────────────────────────────────

# _llm_init_rsync_list <src_dir> <rsync-args...> — relative paths of every file
# `rsync -a <args> <src_dir>/ <dest>/` would copy (no writes anywhere).
_llm_init_rsync_list() {
    local _src="$1" _empty; shift
    _empty="$(mktemp -d "${TMPDIR:-/tmp}/llm-init-list.XXXXXX")" || return 1
    rsync -a --dry-run --out-format='%n' "$@" "$_src/" "$_empty/" 2>/dev/null | grep -v '/$' || true
    rmdir "$_empty" 2>/dev/null || true
}

# _llm_init_manifest_safe <path> — rc 0 if a manifest entry may be removed:
# relative, under .claude/ .gemini/ .codex/ or .github/agents|agent-prompts/,
# and no ".." component.
_llm_init_manifest_safe() {
    case "$1" in
        /*|*'/../'*|../*|*/..|..) return 1 ;;
        .claude/?*|.gemini/?*|.codex/?*|.github/agents/?*|.github/agent-prompts/?*) return 0 ;;
    esac
    return 1
}

# _llm_init_prune_managed <manifest> <deployed_list> <dry_run> <roots>
#   <roots>: space-separated tool folders deployed on this run (".claude/ .codex/").
#   Removes files listed in <manifest>, under one of <roots>, that are not in
#   <deployed_list>; entries under other roots (tool not selected this run) are
#   kept as they are. Writes the result (sorted, unique) as the new manifest.
#   Unsafe entries are skipped with a warning and dropped. With no manifest,
#   removes nothing and reports how many other files sit in the tool folders.
_llm_init_prune_managed() {
    local _man="$1" _new="$2" _dry="${3:-false}" _roots="${4:-.claude/ .gemini/ .codex/}"
    local _p _d _r _in _removed=0 _other _sorted _carry=""
    _sorted="$(LC_ALL=C sort -u "$_new")"
    if [ -f "$_man" ]; then
        while IFS= read -r _p; do
            [ -z "$_p" ] && continue
            case "$_p" in \#*) continue ;; esac
            if ! _llm_init_manifest_safe "$_p"; then
                echo "   ⚠️  repo-deployed-files: skipped unsafe path '$_p'" >&2
                continue
            fi
            printf '%s\n' "$_sorted" | grep -qxF -- "$_p" && continue
            _in=false
            for _r in $_roots; do case "$_p" in "$_r"*) _in=true ;; esac; done
            if ! $_in; then _carry="$_carry$_p"$'\n'; continue; fi
            [ -e "$_p" ] || [ -L "$_p" ] || continue
            if $_dry; then
                echo "   ℹ️  [dry-run] Would remove retired llm-init file: $_p"
            else
                rm -f -- "$_p"
                # tidy now-empty parent folders, never the tool root itself
                _d="$(dirname "$_p")"
                while [ "$_d" != . ] && [ "$_d" != .claude ] && [ "$_d" != .gemini ] && [ "$_d" != .codex ] && [ "$_d" != .github ]; do
                    rmdir "$_d" 2>/dev/null || break
                    _d="$(dirname "$_d")"
                done
            fi
            _removed=$((_removed + 1))
        done < "$_man"
        [ "$_removed" -gt 0 ] && ! $_dry && echo "   🧹 Removed $_removed retired llm-init file(s) (listed in repo-deployed-files)"
    else
        _other="$(find .claude .gemini .codex .github/agents .github/agent-prompts -type f \
                    ! -name 'settings.local.json*' ! -name '*.local.*' ! -name '*.bak' 2>/dev/null \
                  | sed 's|^\./||' | LC_ALL=C sort -u \
                  | LC_ALL=C comm -23 - <(printf '%s\n' "$_sorted") | wc -l | tr -d ' ')"
        [ "${_other:-0}" -gt 0 ] && \
            echo "   ℹ️  $_other repo files in .claude/.gemini/.codex/.github agents left in place (not deployed by llm-init)"
    fi
    $_dry && return 0
    mkdir -p "$(dirname "$_man")"
    {
        printf '# llm-init deploy manifest: files llm-init wrote into .claude/.gemini/.codex.\n'
        printf '# Only these are ever removed by llm-init (when no longer deployed). Do not edit.\n'
        printf '%s\n%s' "$_sorted" "$_carry" | grep -v '^$' | LC_ALL=C sort -u
    } > "$_man"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_merge_claude_settings <src> <tgt> <dry_run>
#
# .claude/settings.json is the repo's file once it exists: repos add their own
# permissions and options, and a plain copy used to wipe them on every redeploy.
#   - No target       → deploy the llm_settings file
#   - Invalid target  → leave it untouched, warn (never overwrite)
#   - Otherwise merge:
#       hooks                         llm_settings wins (hook wiring stays current)
#       permissions.allow/deny/ask    repo entries first, then llm_settings entries
#                                     the repo lacks; nothing is removed except the
#                                     allow entries in _LLM_INIT_CLAUDE_REMOVED_ALLOWS
#                                     (they let a session switch the hooks off, LLMS-65)
#       every other key (incl.        repo value wins; llm_settings only fills in
#       permissions.defaultMode)      keys the repo does not have
# Deterministic, so a second run leaves the file byte-identical. Needs jq; without
# it the repo's file is kept as-is.
# ─────────────────────────────────────────────────────────────────────────────
# Allow entries that let any command run unprompted (an interpreter, chmod): with them a
# session can switch every hook off on its own. llm-init removes them from repo settings
# (HK-001, LLMS-65). Keep in step with _llm_init_doctor_guards.
_LLM_INIT_CLAUDE_REMOVED_ALLOWS='["Bash(chmod:*)","Bash(python:*)","Bash(python3:*)","Bash(conda run:*)","Bash(pytest:*)","Bash(bash:*)","Bash(sh:*)","Bash(zsh:*)","Bash(node:*)","Bash(perl:*)","Bash(ruby:*)","Bash(eval:*)","Bash(env:*)","Bash(xargs:*)","Bash(*)","Bash"]'

_llm_init_merge_claude_settings() {
    local _src="$1" _tgt="$2" _dry_run="${3:-false}"
    [ -f "$_src" ] || return 0

    if [ ! -e "$_tgt" ]; then
        if $_dry_run; then
            echo "   ℹ️  [dry-run] Would deploy $_tgt (new)"
        else
            cp "$_src" "$_tgt" && echo "   ✅ $_tgt deployed (new)"
        fi
        return 0
    fi
    if ! command -v jq >/dev/null 2>&1; then
        echo "   ⚠️  jq not found — $_tgt kept as-is (llm_settings hooks/permissions not merged)" >&2
        return 0
    fi
    if ! jq -e 'type == "object"' "$_tgt" >/dev/null 2>&1; then
        echo "   ⚠️  $_tgt is not a valid JSON object — left untouched; fix it and re-run llm-init" >&2
        return 0
    fi

    local _merged
    _merged="$(jq -n --slurpfile r "$_tgt" --slurpfile s "$_src" --argjson rm "$_LLM_INIT_CLAUDE_REMOVED_ALLOWS" '
        def fill($base; $extra):
            reduce ($extra | keys_unsorted[]) as $k ($base;
                if has($k) then . else .[$k] = $extra[$k] end);
        ($r[0]) as $repo | ($s[0]) as $src
        | fill($repo; $src)
        | if ($src | has("hooks")) then .hooks = $src.hooks else . end
        | if ($src.permissions | type) == "object" then
              .permissions = fill(($repo.permissions // {}); $src.permissions)
              | reduce ("allow", "deny", "ask") as $k (.;
                    if ($src.permissions[$k] | type) != "array" then .
                    else (($repo.permissions[$k] // []) | if type == "array" then . else [] end) as $mine
                         | .permissions[$k] = ($mine + [ $src.permissions[$k][]
                                                         | select(. as $e | any($mine[]; . == $e) | not) ]
                                                    | reduce .[] as $x ([]; if any(.[]; . == $x) then . else . + [$x] end))
                    end)
          else . end
        | if (.permissions.allow | type) == "array"
          then .permissions.allow |= map(select(. as $e | any($rm[]; . == $e) | not))
          else . end')" || {
        echo "   ⚠️  merge of $_tgt failed — left untouched" >&2
        return 0
    }

    # Same content (key order aside) → leave the file byte-for-byte as it is, so a
    # repo's own formatting is never churned and re-runs stay idempotent.
    if [ "$(printf '%s' "$_merged" | jq -S .)" = "$(jq -S . "$_tgt")" ]; then
        echo "   ✅ $_tgt already up to date (repo settings kept)"
        return 0
    fi
    local _added _removed
    _added="$(jq -n --argjson m "$_merged" --slurpfile r "$_tgt" '
        [("allow","deny","ask") as $k | ($m.permissions[$k] // []) as $n | (($r[0].permissions[$k] // []) | if type == "array" then . else [] end) as $o
         | [$n[] | select(. as $e | any($o[]; . == $e) | not)] | length] | add')"
    _removed="$(jq -n --argjson m "$_merged" --slurpfile r "$_tgt" '
        (($r[0].permissions.allow // []) | if type == "array" then . else [] end) as $o
        | [$o[] | select(. as $e | any(($m.permissions.allow // [])[]; . == $e) | not)] | join(", ")')"
    if $_dry_run; then
        echo "   ℹ️  [dry-run] Would merge llm_settings hooks and ${_added} permission entr(y/ies) into $_tgt (repo settings kept)"
        [ -z "$_removed" ] || echo "   ℹ️  [dry-run] Would remove allow entries that let a session switch hooks off: $_removed"
        return 0
    fi
    local _tmp
    _tmp="$(mktemp "${_tgt}.merge.XXXXXX")" || return 1
    printf '%s\n' "$_merged" > "$_tmp" && \mv -f "$_tmp" "$_tgt" || { rm -f "$_tmp"; return 1; }
    echo "   ✅ $_tgt merged (repo settings kept; hooks refreshed; ${_added} permission entr(y/ies) added)"
    [ -z "$_removed" ] || echo "   🔒 Removed allow entries that let a session switch hooks off (LLMS-65): $_removed"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_ensure_production_gate_marker <dry_run>
#
# Creates .impact-analysis-required at the repo root (cwd — llm-init has
# already cd'd into target_dir by this point) if, and only if, the current
# repo's git remote matches an entry in PRODUCTION_GATE_REMOTES. Matching is
# by normalized remote identity ("owner/repo"), not local path, since the
# same repo is checked out at different paths on different hosts.
#
# Idempotent: no-op if the marker already exists. Never removes the marker,
# and never touches it in a repo that isn't in the allowlist — a marker
# placed there manually for other reasons is left alone.
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_ensure_production_gate_marker() {
    local _dry_run="$1"

    local _remote_url
    _remote_url="$(git config --get remote.origin.url 2>/dev/null || echo "")"
    [ -n "$_remote_url" ] || return 0

    local _remote_id="$_remote_url"
    _remote_id="${_remote_id%.git}"
    _remote_id="${_remote_id#git@github.com:}"
    _remote_id="${_remote_id#https://github.com/}"
    _remote_id="${_remote_id#http://github.com/}"

    local _match=false _candidate
    for _candidate in "${PRODUCTION_GATE_REMOTES[@]}"; do
        if [ "$_remote_id" = "$_candidate" ]; then
            _match=true
            break
        fi
    done
    $_match || return 0

    if [ -f ".impact-analysis-required" ]; then
        echo "   📌 .impact-analysis-required already present (impact-analysis push gate active)"
        return 0
    fi

    if $_dry_run; then
        echo "   🔍 [dry-run] Would create .impact-analysis-required (repo '$_remote_id' is in PRODUCTION_GATE_REMOTES)"
        return 0
    fi

    cat > ".impact-analysis-required" <<'MARKER'
# This repo requires an impact-analysis artifact (.impact-analysis/<branch>.md)
# before any `git push` or `gh pr create` will be allowed through Claude Code.
# Auto-managed by llm-init.sh for repos in PRODUCTION_GATE_REMOTES — do not
# delete by hand if you want the gate to stay off after the next sync;
# instead remove the repo from that list in llm-init.sh.
MARKER
    echo "   ✅ .impact-analysis-required created (repo '$_remote_id' is in PRODUCTION_GATE_REMOTES — impact-analysis push gate now active)"
}

# ─────────────────────────────────────────────────────────────────────────────
# _llm_init_skill_allowed <skill_name> <profile> <llm_settings_src>
#
# Returns 0 (true) if the skill should be deployed for the given profile.
# profile "all" always returns 0. Other profiles check the corresponding
# .llm_settings/skill-profiles/<profile>.txt file (lines starting with #
# are comments and are ignored).
# ─────────────────────────────────────────────────────────────────────────────
_llm_init_skill_allowed() {
    local _skill="$1"
    local _profile="$2"
    local _src="$3"
    [ "$_profile" = "all" ] && return 0
    local _pfile="$_src/skill-profiles/${_profile}.txt"
    [ -f "$_pfile" ] || return 0  # profile file missing — allow all (safe fallback)
    grep -qxF "$_skill" "$_pfile" && return 0
    return 1
}

llm-init() {
    # ── Argument Parsing ───────────────────────────────────────────
    local dry_run=false target_dir="."
    local keep_existing_mcp=false
    local -a mcp_servers=()
    local skill_profile="all"
    local tools_arg=""
    _LLM_INIT_TOOLS=" $_LLM_INIT_ALL_TOOLS "   # reset: llm-init may run several times in one shell
    _LLM_INIT_PERSONA=""          # work | labs | agentshroud (see _llm_init_persona_resolve)
    _LLM_INIT_NO_CLAUDE=false     # true only for an explicit work persona
    local persona_flag=""
    local env_store=""
    local no_agy_setup=false
    local no_gemini_setup=false
    local no_vim=false
    local no_statusline=false
    local want_ci=false   # --ci: deploy templates/ci.yml when the repo has no .github/workflows/ci.yml
    local _mcp_new=""
    # ── Subcommand dispatch (must precede flag parsing — the catch-all
    #    below would otherwise swallow 'doctor' as a target directory) ──
    if [[ "${1:-}" == "doctor" ]]; then
        shift
        local _doc_mode="" _doc_dry=false _doc_target="."
        while [[ $# -gt 0 ]]; do
            case "$1" in
                --gemini)     _doc_mode=gemini; shift ;;
                --agy)        _doc_mode=agy; shift ;;
                --mcp-jobs)   _doc_mode=mcp-jobs; shift ;;
                --graphify)   _doc_mode=graphify; shift ;;
                --guards)     _doc_mode=guards; shift ;;
                --dry-run|-n) _doc_dry=true; shift ;;
                *)            _doc_target="$1"; shift ;;
            esac
        done
        case "$_doc_mode" in
            gemini) _llm_init_doctor_gemini "$_doc_dry" "$_doc_target"; return $? ;;
            agy)    _llm_init_doctor_agy "$_doc_target"; return $? ;;   # always read-only
            mcp-jobs) _llm_init_doctor_mcp_jobs "$_doc_target"; return $? ;;   # always read-only
            graphify) _llm_init_doctor_graphify "$_doc_target"; return $? ;;   # always read-only
            guards) _llm_init_doctor_guards "$_doc_target"; return $? ;;   # always read-only
        esac
        echo "llm-init doctor: specify a mode — currently supported: --gemini, --agy, --mcp-jobs, --graphify, --guards" >&2
        echo "  usage: llm-init doctor --gemini [--dry-run] [target_dir]" >&2
        echo "         llm-init doctor --agy [target_dir]" >&2
        echo "         llm-init doctor --mcp-jobs [target_dir]" >&2
        echo "         llm-init doctor --graphify [target_dir]" >&2
        echo "         llm-init doctor --guards [target_dir]" >&2
        return 2
    fi
    if [[ "${1:-}" == "--shell-bootstrap" ]]; then
        shift
        _llm_init_shell_bootstrap "$@"
        return $?
    fi
    if [[ "${1:-}" == "--agy-setup" ]]; then
        shift
        local _agy_dry=false
        case "${1:-}" in
            --dry-run|-n) _agy_dry=true ;;
            "") ;;
            *) echo "llm-init: unknown --agy-setup arg: '$1' (only --dry-run)" >&2; return 2 ;;
        esac
        echo "🛰️  Antigravity CLI (agy) user setup"
        _llm_init_agy_user_setup "$_agy_dry"
        return 0
    fi
    if [[ "${1:-}" == "--gemini-setup" ]]; then
        shift
        local _gem_dry=false
        case "${1:-}" in
            --dry-run|-n) _gem_dry=true ;;
            "") ;;
            *) echo "llm-init: unknown --gemini-setup arg: '$1' (only --dry-run)" >&2; return 2 ;;
        esac
        echo "♊ Gemini CLI user setup"
        _llm_init_gemini_user_setup "$_gem_dry"
        return 0
    fi

    while [[ $# -gt 0 ]]; do
        case "$1" in
            --dry-run|-n) dry_run=true; shift ;;
            --work|--personal)
                if [ -n "$persona_flag" ] && [ "$persona_flag" != "${1#--}" ]; then
                    echo "llm-init: --work and --personal are mutually exclusive" >&2
                    return 2
                fi
                persona_flag="${1#--}"; shift ;;
            --keep) keep_existing_mcp=true; shift ;;
            --no-agy-setup) no_agy_setup=true; shift ;;
            --no-gemini-setup) no_gemini_setup=true; shift ;;
            --no-vim) no_vim=true; shift ;;
            --no-statusline) no_statusline=true; shift ;;
            --ci) want_ci=true; shift ;;
            --mcp)
                shift
                case "${1:-}" in
                    github-labs|github-fluence|github-agentshroud|\
                    aws|xmind|safari|home-assistant|devonthink|gmail|macuse|twg|\
                    atlassian-fluence|atlassian-agentshroud|atlassian-labs|\
                    github|github-idallasj|atlassian-idallasj)   # last line: deprecated names
                        _mcp_new="$(_llm_init_mcp_canon "$1")"
                        case " ${mcp_servers[*]-} " in *" $_mcp_new "*) ;; *) mcp_servers+=("$_mcp_new") ;; esac ;;
                    all)
                        # macuse and twg are intentionally excluded — both register/run
                        # globally at user scope (not a per-repo file entry) and must
                        # stay opt-in.
                        mcp_servers+=("github-labs" "github-fluence" "github-agentshroud" \
                                      "aws" "xmind" "safari" "home-assistant" "devonthink" "gmail" \
                                      "atlassian-fluence" "atlassian-agentshroud" "atlassian-labs") ;;
                    fluence)
                        mcp_servers+=("github-fluence" "atlassian-fluence" "aws") ;;
                    personal)
                        # "all" minus the fluence trio — macuse and twg stay opt-in-only, same as "all".
                        mcp_servers+=("github-labs" "github-agentshroud" \
                                      "xmind" "safari" "home-assistant" "devonthink" "gmail" \
                                      "atlassian-agentshroud" "atlassian-labs") ;;
                    "")
                        echo "llm-init: --mcp requires a value" >&2
                        echo "          valid: github-labs | github-fluence | github-agentshroud |" >&2
                        echo "                 aws | xmind | safari | home-assistant | devonthink | gmail | macuse | twg |" >&2
                        echo "                 atlassian-fluence | atlassian-agentshroud | atlassian-labs |" >&2
                        echo "                 all | fluence | personal" >&2
                        return 2 ;;
                    *)
                        echo "llm-init: unknown --mcp value: '$1'" >&2
                        echo "          valid: github-labs | github-fluence | github-agentshroud |" >&2
                        echo "                 aws | xmind | safari | home-assistant | devonthink | gmail | macuse | twg |" >&2
                        echo "                 atlassian-fluence | atlassian-agentshroud | atlassian-labs |" >&2
                        echo "                 all | fluence | personal" >&2
                        return 2 ;;
                esac
                shift ;;
            --skills)
                shift
                case "${1:-}" in
                    development|podcast|all)
                        skill_profile="$1" ;;
                    "")
                        echo "llm-init: --skills requires a value" >&2
                        echo "          valid: development | podcast | all" >&2
                        return 2 ;;
                    *)
                        echo "llm-init: unknown --skills value: '$1'" >&2
                        echo "          valid: development | podcast | all" >&2
                        return 2 ;;
                esac
                shift ;;
            --tools)
                shift
                _llm_init_parse_tools "${1:-}" || return 2
                tools_arg="$1"
                shift ;;
            --env)
                shift
                # "." is the target-directory idiom, not a store path — even
                # though it isn't a "--" flag, treat it as absent so it falls
                # through to the positional target_dir handler below instead
                # of being swallowed as env_store (see llm-init --help
                # examples: `--env .` is meant to use the default store).
                if [[ -n "${1:-}" && ! "$1" =~ ^-- && "$1" != "." ]]; then
                    env_store="$1"; shift
                else
                    env_store="$HOME/.llm-secrets"
                fi ;;
            --help|-h)
                echo "Usage: llm-init [options] [target_directory]"
                echo ""
                echo "  --dry-run, -n          Preview changes without modifying anything"
                echo ""
                echo "  --mcp <server>         Select MCP servers to deploy (repeatable)."
                echo "                         Unselected servers are REMOVED from .mcp.json,"
                echo "                         .gemini/settings.json, .codex/config.toml, and"
                echo "                         .github/mcp.json."
                echo "                         Writes .llm_settings/repo-mcp-servers (per-repo)."
                echo "                         Values:"
                echo "                           github-labs           → therealidallasj / idallasjlabs org (personal)"
                echo "                           github-fluence        → idallasj: FluenceEnergy, FITDevOps, aeses (work)"
                echo "                           github-agentshroud    → agentshroud-ai (idallasjlabs/agentshroud*)"
                echo "                           aws                   → AWS API MCP (readonly, uvx)"
                echo "                           xmind                 → XMind mind-map MCP (npx)"
                echo "                           safari                → Safari browser automation MCP"
                echo "                           home-assistant        → Home Assistant MCP (SSE)"
                echo "                           devonthink            → DEVONthink MCP (HTTP bridge)"
                echo "                           gmail                 → Gmail MCP, one gmail-<alias> entry per account in"
                echo "                                                   ~/.config/llm-settings/gmail-accounts (send off by default)"
                echo "                           macuse                → macuse native-app MCP (macOS only)"
                echo "                           twg                   → Atlassian Teamwork Graph CLI status check"
                echo "                           atlassian-fluence     → fluenceenergy.atlassian.net"
                echo "                           atlassian-agentshroud → agentshroudai.atlassian.net"
                echo "                           atlassian-labs        → idallasjlabs.atlassian.net (OAuth)"
                echo "                         Deprecated names still accepted: github, github-idallasj → github-labs;"
                echo "                         atlassian-idallasj → atlassian-labs."
                echo "                           all                   → all of the above EXCEPT macuse and twg"
                echo "                           fluence               → github-fluence + atlassian-fluence + aws"
                echo "                           personal              → all EXCEPT macuse, twg, and the fluence trio"
                echo "                         Examples:"
                echo "                           llm-init --mcp github-fluence --mcp atlassian-fluence ."
                echo "                           llm-init --mcp github-labs --mcp home-assistant ."
                echo "                           llm-init --mcp github-labs --mcp safari --mcp home-assistant ."
                echo "                           llm-init --mcp all ."
                echo "                           llm-init --mcp fluence ."
                echo "                           llm-init --mcp personal ."
                echo "                           llm-init --mcp macuse ."
                echo "                           llm-init --mcp twg ."
                echo "                         Every --mcp run REPLACES the existing selection (only the"
                echo "                         servers given this run remain) — add --keep to ADD to the"
                echo "                         existing selection instead:"
                echo "                           llm-init --mcp home-assistant --keep ."
                echo "                         Omit --mcp entirely to preserve existing selection unchanged;"
                echo "                         if no selection file exists, all servers are kept (backward"
                echo "                         compat)."
                echo ""
                echo "                         macuse and twg are different from every other value: neither"
                echo "                         has a per-repo .mcp.json entry. macuse runs an idempotent"
                echo "                         'claude/gemini/codex mcp add --scope user ...' once per"
                echo "                         machine (global registration, not scoped to this repo). twg"
                echo "                         is not an MCP server at all — it's a separately-installed"
                echo "                         CLI+skills tool (see .llm_settings/docs/MCP_README.md); this"
                echo "                         flag only runs 'twg doctor' to report its status."
                echo ""
                echo "                         Any selection that includes Fluence or personal servers"
                echo "                         (all | fluence | personal) also runs read-only auth checks"
                echo "                         (never a login): twg must be logged in as the account matching"
                echo "                         the repo scope (Fluence and personal Atlassian accounts are"
                echo "                         never mixed; override domain with LLM_INIT_FLUENCE_EMAIL_DOMAIN),"
                echo "                         and sf org 'fluence' (SFQ_ORG / SFQ_INSTANCE_URL) must be"
                echo "                         connected — skipped for personal. Mismatches warn and print"
                echo "                         the re-auth command."
                echo ""
                echo "  --skills <profile>     Select which skills to deploy (default: all):"
                echo "                           all         → all skills — Claude, Gemini, Codex"
                echo "                           development → engineering repos incl. security-focused"
                echo "                           podcast     → development + podcast pipeline skills"
                echo "                         Profile definitions: .llm_settings/skill-profiles/<profile>.txt"
                echo "                         To restore skills: re-run llm-init --skills <profile> ."
                echo ""
                echo "  --work                 Work persona (Fluence): agy, gemini, codex, copilot — never Claude;"
                echo "                         MCP github-fluence, atlassian-fluence, aws; tenant fluenceenergy."
                echo "  --personal             Personal persona: labs (therealidallasj, idallasjlabs.atlassian.net)"
                echo "                         or agentshroud (agentshroud-ai, agentshroudai.atlassian.net), picked from"
                echo "                         the repo's git email/origin. Claude + the other personal CLIs."
                echo "                         Either flag is saved in .llm_settings/repo-persona; --tools/--mcp override"
                echo "                         the preset. Without a flag the persona is detected from git and only"
                echo "                         guards: other personas' MCP servers and wrapper folders are left out."
                echo ""
                echo "  --tools <list>         Comma-separated CLIs to deploy (default: installed):"
                echo "                           claude codex gemini copilot opencode crush agy grok pi omp cursor"
                echo "                           installed = claude codex gemini copilot + the other CLIs found on"
                echo "                           PATH here; all = every tool. LLM_INIT_DETECT_TOOLS=0 makes"
                echo "                           installed mean all."
                echo "                         Claude is always deployed (it feeds the others), except with --work. Per tool:"
                echo "                           opencode → opencode.json + .opencode/agents + .agents/skills"
                echo "                           crush    → .crush.json + .agents/skills"
                echo "                           agy      → .agents/{skills,agents,plugins/llm-settings} (Antigravity)"
                echo "                           grok     → .grok/config.toml (reads .claude/skills + agents natively)"
                echo "                           pi       → .pi/mcp.json + .agents/skills"
                echo "                           omp      → .omp/{mcp.json,agents} + .agents/skills (Oh My Pi)"
                echo "                           cursor   → .cursor/{mcp.json,agents} + .agents/skills (cursor-agent)"
                echo "                         MCP files are derived from the filtered .mcp.json, so --mcp"
                echo "                         applies to every tool. Persisted in .llm_settings/repo-tools"
                echo "                         (sticky when --tools is omitted); other tools' files are never"
                echo "                         deleted when deselected, but account servers that are no"
                echo "                         longer selected are removed from their MCP files."
                echo ""
                echo "  --env [PATH]           Deploy .env files from local secrets store to target repo."
                echo "                         Always overwrites existing .env files (store is authoritative)."
                echo "                         Scoped to selected --mcp servers; if no --mcp given, deploys all."
                echo "                         Missing store entries are skipped (non-fatal)."
                echo "                         Default store: ~/.llm-secrets"
                echo "                         Run setup-env-store.sh first to create the store."
                echo "                         Example: llm-init --env ."
                echo "                                  llm-init --mcp github-labs --env ."
                echo "                                  llm-init --env ~/my-secrets ."
                echo ""
                echo "  doctor --gemini        Repair + validate an already-deployed repo's Gemini"
                echo "                         config (agents frontmatter, settings.json, MCP servers)."
                echo "                         Idempotent; takes a timestamped backup before changes."
                echo "                         Usage: llm-init doctor --gemini [--dry-run] [target_dir]"
                echo ""
                echo "  doctor --agy           Read-only diagnostics for agy (Antigravity) not seeing"
                echo "                         this repo's skills/agents: binary + version, trusted"
                echo "                         workspace, .agents/ layout, frontmatter, 24000-byte"
                echo "                         SKILL.md limit, drift vs llm_settings, plugin validate."
                echo "                         Ends with a fingerprint to diff between hosts."
                echo "                         Usage: llm-init doctor --agy [target_dir]"
                echo ""
                echo "  doctor --mcp-jobs      Read-only: scheduled Claude jobs (launchd, systemd user"
                echo "                         units, crontab) that run claude -p in this checkout must"
                echo "                         pass --mcp-config; fails when they don't and .mcp.json"
                echo "                         servers are unapproved (would run without them)."
                echo "                         Usage: llm-init doctor --mcp-jobs [target_dir]"
                echo ""
                echo "  doctor --graphify      Read-only (LLMS-61): graphify CLI, graph, .graphifyignore,"
                echo "                         CLAUDE.md ## graphify section and rules 8-9, the Claude"
                echo "                         PreToolUse hooks and the git hooks. FAIL names the fix."
                echo "                         Usage: llm-init doctor --graphify [target_dir]"
                echo ""
                echo "  doctor --guards        Read-only (LLMS-65): the Claude guard hooks are present,"
                echo "                         executable, current and wired to fail closed; no allow"
                echo "                         entry lets a session switch them off; git's own hooks"
                echo "                         carry the default-branch and push rules."
                echo "                         Usage: llm-init doctor --guards [target_dir]"
                echo ""
                echo "  --shell-bootstrap      OPT-IN user-level setup: installs the gemini/vertex"
                echo "                         wrapper snippet for YOUR shell (~/.gemini-vertex.zsh"
                echo "                         or .bash) and adds a guarded source line to your rc."
                echo "                         Optional: --theme <name> sets ui.theme in"
                echo "                         ~/.gemini/settings.json (user scope only — never repo)."
                echo ""
                echo "  --no-gemini-setup      Skip the user-level Gemini CLI setup that every deploy with"
                echo "                         gemini selected runs (same as LLM_INIT_NO_GEMINI_SETUP=1)."
                echo ""
                echo "  --gemini-setup [--dry-run] User-level Gemini CLI setup only (\$HOME, never the"
                echo "                         repo): sets security.auth.selectedType=vertex-ai in"
                echo "                         ~/.gemini/settings.json (a saved API-key sign-in would"
                echo "                         bypass Vertex AI), installs ~/.gemini-vertex.zsh or .bash"
                echo "                         (ADC login, project GEMINI_VERTEX_PROJECT, default model"
                echo "                         GEMINI_VERTEX_MODEL=gemini-4-carbon) and sources it from"
                echo "                         ~/.zshrc or ~/.bashrc unless gemini() is already defined."
                echo "                         Never installs Gemini CLI. Idempotent. Also runs on every"
                echo "                         deploy that has gemini selected, and from --shell-bootstrap."
                echo ""
                echo "  --no-agy-setup         Skip the user-level agy setup that every deploy with agy"
                echo "                         selected runs (same as LLM_INIT_NO_AGY_SETUP=1)."
                echo ""
                echo "  --ci                   Opt-in: add .github/workflows/ci.yml from templates/ci.yml"
                echo "                         (Jira-key check, code-review-evidence check, gitleaks) when"
                echo "                         the repo has none. An existing ci.yml is never changed."
                echo ""
                echo "  --no-statusline        Don't install the shared status line (LLMS-85). Every deploy puts"
                echo "                         .llm_settings/statusline/statusline.sh in ~/.claude, and in"
                echo "                         ~/.gemini/antigravity-cli and ~/.grok when agy or grok is selected,"
                echo "                         and points each CLI's status-line setting at it when unset"
                echo "                         (same as LLM_INIT_NO_STATUSLINE=1). Other CLIs have no"
                echo "                         status-line command."
                echo "  --no-vim               Don't set vim mode as the default prompt editor. Every deploy"
                echo "                         adds editorMode=vim (+ jj → Esc) to ~/.claude/settings.json and,"
                echo "                         with agy selected, editorMode=vim + vimInsertFirst to"
                echo "                         ~/.gemini/antigravity-cli/settings.json — only keys that are"
                echo "                         absent; an editor mode you chose is never changed"
                echo "                         (same as LLM_INIT_NO_VIM=1)."
                echo ""
                echo "  --agy-setup [--dry-run] User-level Antigravity CLI (agy) setup only (\$HOME, never"
                echo "                         the repo): installs agy to ~/.local/bin if missing (Google's"
                echo "                         installer; LLM_INIT_NO_AGY_INSTALL=1 skips it), sets"
                echo "                         gcp.project/location in ~/.gemini/antigravity-cli/settings.json"
                echo "                         (AGY_VERTEX_PROJECT, default ot-data-rca-dev / global), installs"
                echo "                         ~/.agy-vertex.sh (ADC login + default model AGY_DEFAULT_MODEL,"
                echo "                         default gemini-4-carbon-high) and sources it from ~/.zshrc or"
                echo "                         ~/.bashrc unless agy() is already defined. Idempotent. Also"
                echo "                         runs on every deploy that has agy selected, and from"
                echo "                         --shell-bootstrap."
                echo ""
                echo "  --help,    -h          Show this help message"
                echo "  target_directory       Directory to deploy to (default: .)"
                echo ""
                echo "  Note: --mcp filtering of JSON files requires jq."
                echo "        TOML filtering (.codex/config.toml) uses awk (always available)."
                return 0 ;;
            *) target_dir="$1"; shift ;;
        esac
    done

    local rsync_dry=""
    $dry_run && rsync_dry="--dry-run"
    $dry_run && echo "⚠️  DRY RUN MODE — no files will be modified" && echo ""

    # ── Platform Detection ─────────────────────────────────────────
    local os_type
    os_type="$(uname -s)"

    local pkg_manager=""
    case "$os_type" in
        Darwin)
            command -v brew &>/dev/null && pkg_manager="brew" ;;
        Linux)
            if   command -v apt-get &>/dev/null; then pkg_manager="apt"
            elif command -v dnf     &>/dev/null; then pkg_manager="dnf"
            elif command -v yum     &>/dev/null; then pkg_manager="yum"
            elif command -v pacman  &>/dev/null; then pkg_manager="pacman"
            elif command -v brew    &>/dev/null; then pkg_manager="brew"
            fi ;;
    esac

    # ── Tool Path Resolution ───────────────────────────────────────
    local uvx_path="" npx_path=""
    command -v uvx &>/dev/null && uvx_path="$(command -v uvx)"
    # Linux fallback: pipx/uvx commonly installs to ~/.local/bin which may not be in PATH
    if [ -z "$uvx_path" ] && [ -x "$HOME/.local/bin/uvx" ]; then
        uvx_path="$HOME/.local/bin/uvx"
    fi
    command -v npx &>/dev/null && npx_path="$(command -v npx)"

    # Build platform-appropriate PATH for MCP env blocks
    local mcp_path="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"
    case "$os_type" in
        Darwin) [ -d "/opt/homebrew/bin" ] && mcp_path="/opt/homebrew/bin:$mcp_path" ;;
        Linux)
            [ -d "$HOME/.local/bin" ] && mcp_path="$HOME/.local/bin:$mcp_path"
            [ -d "$HOME/.cargo/bin" ] && mcp_path="$HOME/.cargo/bin:$mcp_path" ;;
    esac

    # ── Source Directory Resolution ────────────────────────────────
    local source_dir=""

    # 1. Explicit env var override
    if [ -n "${LLM_SETTINGS_DIR:-}" ] && [ -d "$LLM_SETTINGS_DIR" ]; then
        source_dir="$LLM_SETTINGS_DIR"
    fi

    # 2. Script self-location (resolve BASH_SOURCE[0] up two levels)
    if [ -z "$source_dir" ] && [ -n "${BASH_SOURCE[0]:-}" ]; then
        local _script="${BASH_SOURCE[0]}"
        # Resolve symlinks cross-platform
        if [ "$os_type" = "Darwin" ]; then
            # macOS: no readlink -f; manual loop
            local _link
            while [ -L "$_script" ]; do
                _link="$(readlink "$_script")"
                case "$_link" in
                    /*) _script="$_link" ;;
                    *)  _script="$(dirname "$_script")/$_link" ;;
                esac
            done
        else
            _script="$(readlink -f "$_script" 2>/dev/null || echo "$_script")"
        fi
        local _candidate
        _candidate="$(cd "$(dirname "$_script")/../.." 2>/dev/null && pwd)"
        # Guard: if the candidate equals the current working directory, it is likely
        # a deployed target repo (sourced via relative path), not the llm_settings
        # source.  Skip BASH_SOURCE resolution and fall through to well-known paths.
        local _cwd
        _cwd="$(pwd)"
        if [ "$_candidate" != "$_cwd" ] && \
           [ -d "${_candidate}/.claude" ] && \
           { [ -d "${_candidate}/.llm_settings" ] || [ -d "${_candidate}/llm_settings" ]; }; then
            source_dir="$_candidate"
        fi
    fi

    # 3. Well-known paths
    if [ -z "$source_dir" ]; then
        local _wk
        for _wk in \
            "$HOME/Development/llm_settings" \
            "$HOME/Development/LLM_Settings" \
            "$HOME/dev/llm_settings" \
            "$HOME/repos/llm_settings"; do
            if [ -d "${_wk}/.claude" ] && { [ -d "${_wk}/.llm_settings" ] || [ -d "${_wk}/llm_settings" ]; }; then
                source_dir="$_wk"
                break
            fi
        done
    fi

    # 4. Fail with clear message
    if [ -z "$source_dir" ]; then
        echo "❌ Error: Cannot locate llm_settings source directory."
        echo "   Set the LLM_SETTINGS_DIR environment variable to the repo root."
        echo "   Example: export LLM_SETTINGS_DIR=\$HOME/Development/llm_settings"
        return 1
    fi

    # Resolve canonical LLM settings source directory (.llm_settings preferred, llm_settings legacy fallback)
    local llm_settings_src=""
    if [ -d "$source_dir/.llm_settings" ]; then
        llm_settings_src="$source_dir/.llm_settings"
    elif [ -d "$source_dir/llm_settings" ]; then
        llm_settings_src="$source_dir/llm_settings"
    fi

    # ── Install Hint Helper ────────────────────────────────────────
    # Called from within llm-init(); sees $pkg_manager via bash dynamic scoping.
    _install_hint() {
        local tool="$1"
        case "$tool" in
            uv)
                case "$pkg_manager" in
                    brew) echo "brew install uv" ;;
                    *)    echo "curl -LsSf https://astral.sh/uv/install.sh | sh" ;;
                esac ;;
            gh)
                case "$pkg_manager" in
                    brew)    echo "brew install gh" ;;
                    apt)     echo "sudo apt install gh" ;;
                    dnf|yum) echo "sudo dnf install gh" ;;
                    *)       echo "https://cli.github.com" ;;
                esac ;;
            awscli)
                case "$pkg_manager" in
                    brew)    echo "brew install awscli" ;;
                    apt)     echo "sudo apt install awscli" ;;
                    dnf|yum) echo "sudo dnf install awscli" ;;
                    *)       echo "https://aws.amazon.com/cli/" ;;
                esac ;;
            gitleaks)
                case "$pkg_manager" in
                    brew) echo "brew install gitleaks" ;;
                    *)    echo "go install github.com/gitleaks/gitleaks/v8@latest  (or https://github.com/gitleaks/gitleaks#installing)" ;;
                esac ;;
            git-secrets)
                case "$pkg_manager" in
                    brew) echo "brew install git-secrets" ;;
                    *)    echo "https://github.com/awslabs/git-secrets#installing-git-secrets" ;;
                esac ;;
            direnv)
                case "$pkg_manager" in
                    brew)    echo "brew install direnv" ;;
                    apt)     echo "sudo apt install direnv" ;;
                    dnf|yum) echo "sudo dnf install direnv" ;;
                    *)       echo "https://direnv.net/docs/installation.html" ;;
                esac ;;
            rsync)
                case "$pkg_manager" in
                    brew)    echo "brew install rsync" ;;
                    apt)     echo "sudo apt-get install -y rsync" ;;
                    dnf|yum) echo "sudo dnf install rsync" ;;
                    pacman)  echo "sudo pacman -S --noconfirm rsync" ;;
                    *)       echo "install rsync via your system package manager" ;;
                esac ;;
        esac
    }

    echo "🚀 Deploying LLM AI tool configurations..."
    echo "   Platform: $os_type (${pkg_manager:-no package manager detected})"
    echo "   uvx:      ${uvx_path:-not found}"
    echo "   Source:   $source_dir"
    echo "   Target:   $target_dir"
    echo "   Mode:     Synchronize (add new, update existing, remove obsolete)"
    echo ""

    # Verify source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "❌ Error: Source directory not found: $source_dir"
        return 1
    fi

    # Create target directory if it doesn't exist
    if [ ! -d "$target_dir" ]; then
        echo "❌ Error: Target directory not found: $target_dir"
        return 1
    fi

    # Check for rsync (required for synchronization)
    if ! command -v rsync &> /dev/null; then
        echo "❌ Error: rsync not found (required for synchronization)"
        echo "   Install with: $(_install_hint rsync)"
        return 1
    fi

    # Navigate to target directory
    cd "$target_dir" || return 1

    # Migration: Clean up old deployment structure
    echo "🧹 Checking for old deployment structure..."
    local cleaned=false

    # Stale nested scope copies llm-init itself created inside .llm_settings/
    # (when it was once run on the llm_settings repo). Only these are removed.
    local owned_stale=(
        ".llm_settings/scripts/.claude"
        ".llm_settings/scripts/.gemini"
        ".llm_settings/scripts/.codex"
        ".llm_settings/scripts/.github"
        ".llm_settings/scripts/.mcp.json"
        ".llm_settings/scripts/.llm_settings"
    )
    # Root-level names from a long-retired layout. They may now be the repo's
    # own files (Gemini CLI reads a root GEMINI.md), so they are NEVER removed,
    # tracked or not — only reported.
    local legacy_root=(
        "github-mcp-server"
        "AI_TOOLS_CONFIGURATION_GUIDE.md"
        "CONFIGURATION_SUMMARY.md"
        "MCP_README.md"
        "MCP_ADDITIONAL_SERVICES.md"
        "GEMINI.md"
        ".llm_env_example"
        "new-skills"
        "llm_settings"
    )

    local item
    for item in "${owned_stale[@]}"; do
        [ -e "$item" ] || [ -L "$item" ] || continue
        if git ls-files --error-unmatch "$item" >/dev/null 2>&1; then
            echo "   ⚠️  $item: stale llm-init copy but tracked by git, left in place (git rm it yourself)"
        else
            echo "   🗑️  Removing stale copy: $item"
            $dry_run || rm -rf "$item"
            cleaned=true
        fi
    done
    for item in "${legacy_root[@]}"; do
        [ -e "$item" ] || [ -L "$item" ] || continue
        echo "   ⚠️  $item: legacy llm-init file name, left in place (delete it yourself if it's a stale copy)"
    done

    # Glob-safe cleanup for new-skills-*.tgz build artefacts (untracked only).
    while IFS= read -r _tgz; do
        if git ls-files --error-unmatch "$_tgz" >/dev/null 2>&1; then
            echo "   ⚠️  $_tgz: tracked by git, left in place"
            continue
        fi
        echo "   🗑️  Removing file: $_tgz"
        $dry_run || rm -f "$_tgz"
        cleaned=true
    done < <(find "$target_dir" -maxdepth 1 -name 'new-skills-*.tgz' -type f 2>/dev/null)

    if [ "$cleaned" = true ]; then
        echo "   ✅ Old deployment cleaned up"
    else
        echo "   ✅ No old deployment found (clean target)"
    fi
    echo ""

    # Check prerequisites
    echo "📋 Checking prerequisites..."
    echo ""

    # Check for uvx (required for AWS MCP)
    if [ -n "$uvx_path" ]; then
        echo "   ✅ uvx found at $uvx_path"
    else
        echo "   ⚠️  uvx not found - AWS MCP will not work"
        echo "      Install with: $(_install_hint uv)"
    fi

    # Check for gh CLI (helpful for GitHub MCP)
    if command -v gh &> /dev/null; then
        echo "   ✅ gh CLI found"
    else
        echo "   ⚠️  gh CLI not found - GitHub MCP token setup may be manual"
        echo "      Install with: $(_install_hint gh)"
    fi

    # Check for AWS CLI
    if command -v aws &> /dev/null; then
        echo "   ✅ aws CLI found"
    else
        echo "   ⚠️  aws CLI not found - AWS MCP requires AWS credentials"
        echo "      Install with: $(_install_hint awscli)"
    fi

    # Check for git security tools
    if command -v gitleaks &> /dev/null; then
        echo "   ✅ gitleaks found"
    else
        echo "   ⚠️  gitleaks not found"
        echo "      Install with: $(_install_hint gitleaks)"
    fi

    if command -v git-secrets &> /dev/null; then
        echo "   ✅ git-secrets found"
    else
        echo "   ⚠️  git-secrets not found"
        echo "      Install with: $(_install_hint git-secrets)"
    fi

    # Check for pre-commit framework
    if command -v pre-commit &> /dev/null; then
        echo "   ✅ pre-commit found"
    else
        echo "   ⚠️  pre-commit not found - Install with: pip install pre-commit"
        echo "      (Will fall back to manual git hooks)"
    fi

    # Check for direnv
    if command -v direnv &> /dev/null; then
        echo "   ✅ direnv found"
    else
        echo "   ⚠️  direnv not found"
        echo "      Install with: $(_install_hint direnv)"
        echo "      (Recommended for secure environment variables)"
    fi
    echo ""

    # ── Persona (--work / --personal) ─────────────────────────────
    echo "🎭 Persona"
    local _persona_line _persona_src="" _persona_explicit=false
    local -a _persona_rsync_excl=()
    _persona_line="$(_llm_init_persona_resolve "$persona_flag")"
    if [ -n "$_persona_line" ]; then
        _LLM_INIT_PERSONA="${_persona_line%% *}"
        _persona_src="${_persona_line#* }"
    fi
    case "$_persona_src" in flag|marker) _persona_explicit=true ;; esac
    if [ -z "$_LLM_INIT_PERSONA" ]; then
        echo "   ℹ️  None (no --work/--personal, repo-persona, or matching git email/origin) — nothing filtered"
    else
        if $_persona_explicit; then
            echo "   🎭 $_LLM_INIT_PERSONA (from $_persona_src) — preset and guard"
            [ "$_LLM_INIT_PERSONA" = "work" ] && _LLM_INIT_NO_CLAUDE=true
        else
            echo "   🎭 $_LLM_INIT_PERSONA (detected from $_persona_src) — guard only; use --work or --personal for the full preset"
        fi
        # Preset: only when the persona flag was given on this run.
        if [ "$_persona_src" = "flag" ]; then
            if [ ${#mcp_servers[@]} -eq 0 ]; then
                read -r -a mcp_servers <<< "$(_llm_init_persona_mcp "$_LLM_INIT_PERSONA")"
                echo "   📌 MCP preset: ${mcp_servers[*]}"
            fi
            if [ -z "$tools_arg" ]; then
                tools_arg="$(_llm_init_persona_tools "$_LLM_INIT_PERSONA")"
                echo "   🧰 Tools preset: $tools_arg"
            fi
            if ! $dry_run; then
                mkdir -p .llm_settings
                {
                    printf '# llm-init persona — generated %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
                    printf '# Values: work | labs | agentshroud. Change with:  llm-init --work . | llm-init --personal .\n'
                    printf '%s\n' "$_LLM_INIT_PERSONA"
                } > .llm_settings/repo-persona
            fi
        fi
        if [ -n "$tools_arg" ]; then
            _llm_init_parse_tools "$tools_arg" || return 2
        fi
        # Guard: servers that belong to another persona are never deployed.
        local -a _persona_keep=()
        local _ps
        for _ps in ${mcp_servers[@]+"${mcp_servers[@]}"}; do
            if _llm_init_persona_forbids "$_LLM_INIT_PERSONA" "$_ps"; then
                echo "   🚫 Dropped --mcp $_ps (not a $_LLM_INIT_PERSONA server)"
            else
                _persona_keep+=("$_ps")
            fi
        done
        mcp_servers=(${_persona_keep[@]+"${_persona_keep[@]}"})
        if [ ${#mcp_servers[@]} -eq 0 ]; then
            local -a _persona_cur=()
            local _pl
            if [ -f .llm_settings/repo-mcp-servers ]; then
                while IFS= read -r _pl; do
                    _pl="${_pl%%#*}"; _pl="${_pl//[[:space:]]/}"
                    [ -n "$_pl" ] && _persona_cur+=("$(_llm_init_mcp_canon "$_pl")")
                done < .llm_settings/repo-mcp-servers
            else
                # No selection yet means "all"; keep all of this persona's.
                _persona_cur=(github-labs github-fluence github-agentshroud aws xmind safari home-assistant \
                              devonthink gmail atlassian-fluence atlassian-agentshroud atlassian-labs)
            fi
            local _persona_dirty=false
            for _pl in ${_persona_cur[@]+"${_persona_cur[@]}"}; do
                if _llm_init_persona_forbids "$_LLM_INIT_PERSONA" "$_pl"; then
                    _persona_dirty=true
                    echo "   🚫 Removing $_pl from this repo's MCP selection (not a $_LLM_INIT_PERSONA server)"
                else
                    mcp_servers+=("$_pl")
                fi
            done
            if ! $_persona_dirty; then
                mcp_servers=()   # nothing to change: keep the existing selection as it is
            elif [ ${#mcp_servers[@]} -eq 0 ]; then
                read -r -a mcp_servers <<< "$(_llm_init_persona_mcp "$_LLM_INIT_PERSONA")"
            fi
        fi
        # Tenant marker follows the persona.
        local _persona_tenant _cur_tenant=""
        _persona_tenant="$(_llm_init_persona_tenant "$_LLM_INIT_PERSONA")"
        [ -f .llm_settings/repo-tenants ] && _cur_tenant="$(grep -v '^#' .llm_settings/repo-tenants | tr -d '[:space:]')"
        if [ "$_cur_tenant" != "$_persona_tenant" ]; then
            if $dry_run; then
                echo "   ℹ️  [dry-run] Would set .llm_settings/repo-tenants: $_persona_tenant"
            else
                mkdir -p .llm_settings
                {
                    printf '# llm-init Atlassian tenant — set from the %s persona\n' "$_LLM_INIT_PERSONA"
                    printf '%s\n' "$_persona_tenant"
                } > .llm_settings/repo-tenants
                echo "   🏷️  Tenant: $_persona_tenant${_cur_tenant:+ (was: $_cur_tenant)}"
            fi
        fi
        # Wrapper folders (and their credential files) of other personas stay out.
        local _pp
        for _pp in $(_llm_init_persona_forbidden_paths "$_LLM_INIT_PERSONA"); do
            _persona_rsync_excl+=("--exclude=/mcp-servers/$_pp")
        done
    fi
    echo ""

    # ── MCP Server Selection Marker File ──────────────────────────
    echo "🔌 MCP Server Selection"
    local _mcp_marker_file=".llm_settings/repo-mcp-servers"
    if [ ${#mcp_servers[@]} -gt 0 ]; then
        # --keep: seed the new selection with whatever is already on disk, so this
        # run ADDS to it instead of replacing it. Without --keep (default), only
        # this run's servers survive — matches every other CLI's normal semantics.
        local -a _mcp_seed=()
        if $keep_existing_mcp && [ -f "$_mcp_marker_file" ]; then
            while IFS= read -r _line; do
                _line="${_line%%#*}"
                _line="${_line//[[:space:]]/}"
                [ -z "$_line" ] && continue
                _mcp_seed+=("$(_llm_init_mcp_canon "$_line")")
            done < "$_mcp_marker_file"
        fi
        # Deduplicate while preserving order (seed first, then this run's selection)
        local -a _mcp_deduped=()
        local _mcp_seen=""
        for _ms in ${_mcp_seed[@]+"${_mcp_seed[@]}"} "${mcp_servers[@]}"; do
            if [ -n "$_LLM_INIT_PERSONA" ] && _llm_init_persona_forbids "$_LLM_INIT_PERSONA" "$_ms"; then
                echo "   🚫 Not keeping $_ms (not a $_LLM_INIT_PERSONA server)"
                continue
            fi
            if [[ "$_mcp_seen" != *"|${_ms}|"* ]]; then
                _mcp_deduped+=("$_ms")
                _mcp_seen="${_mcp_seen}|${_ms}|"
            fi
        done
        if ! $dry_run; then
            mkdir -p .llm_settings
            {
                printf '# llm-init MCP server selection — generated %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
                printf '# Values: github-labs | github-fluence | github-agentshroud | aws | xmind | safari |\n'
                printf '#         home-assistant | devonthink | gmail | macuse | twg |\n'
                printf '#         atlassian-fluence | atlassian-agentshroud | atlassian-labs |\n'
                printf '#         all | fluence | personal\n'
                printf '# (macuse registers globally per-machine — see _llm_init_ensure_macuse)\n'
                printf '# (twg is not an MCP server — see _llm_init_check_twg)\n'
                printf '# Change with:  llm-init --mcp <server> [--mcp <server>]... [--keep] .\n'
                printf '# --keep adds to the existing selection instead of replacing it.\n'
                printf '%s\n' "${_mcp_deduped[@]}"
            } > "$_mcp_marker_file"
            if $keep_existing_mcp; then
                echo "   📌 Added MCP server(s) (kept existing): ${_mcp_deduped[*]} → $_mcp_marker_file"
            else
                echo "   📌 Set MCP server(s) (replaced existing): ${_mcp_deduped[*]} → $_mcp_marker_file"
            fi
        else
            echo "   ℹ️  [dry-run] Would write $_mcp_marker_file: ${_mcp_deduped[*]}"
        fi
    elif [ -f "$_mcp_marker_file" ]; then
        local _current_mcp
        _current_mcp="$(grep -v '^#' "$_mcp_marker_file" | tr -d '[:space:]' | tr '\n' ' ' | sed 's/ $//')"
        echo "   📌 Preserving existing MCP selection: ${_current_mcp:-all}"
    else
        echo "   📌 No --mcp flag — all servers kept (backward compat)"
    fi
    echo ""

    # ── Tool Selection Marker File (--tools) ──────────────────────
    local _tools_marker_file=".llm_settings/repo-tools"
    if [ -n "$tools_arg" ]; then
        if ! $dry_run; then
            mkdir -p .llm_settings
            {
                printf '# llm-init tool selection — generated %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
                printf '# Values: installed | all | claude | codex | gemini | copilot | opencode | crush | agy | grok | pi | omp | cursor\n'
                if $_LLM_INIT_NO_CLAUDE; then
                    printf '# Work persona: Claude is never deployed. Change with:  llm-init --tools a,b,c .\n'
                else
                    printf '# Claude is always deployed. Change with:  llm-init --tools a,b,c .\n'
                fi
                printf '# selection: explicit (--tools)\n'
                printf '%s\n' "$tools_arg" | tr ',' '\n' | tr -d '[:blank:]' | tr '[:upper:]' '[:lower:]' | grep -v '^$'
            } > "$_tools_marker_file"
        fi
        echo "🧰 Tools: ${_LLM_INIT_TOOLS//  / } (set via --tools)"
    elif [ -f "$_tools_marker_file" ]; then
        local _tools_csv
        _tools_csv="$(grep -v '^#' "$_tools_marker_file" | tr -d '[:blank:]' | grep -v '^$' | tr '\n' ',' | sed 's/,$//')"
        # Before "installed" existed, llm-init wrote "all" when --tools was omitted.
        # Only an explicit --tools choice (marked) keeps meaning every tool.
        if [ "$_tools_csv" = "all" ] && ! grep -q '^# selection: explicit' "$_tools_marker_file"; then
            _tools_csv="installed"
        fi
        if [ -n "$_tools_csv" ] && _llm_init_parse_tools "$_tools_csv" 2>/dev/null; then
            echo "🧰 Tools: ${_LLM_INIT_TOOLS//  / } (from $_tools_marker_file)"
        else
            _llm_init_parse_tools installed
            echo "🧰 Tools: ${_LLM_INIT_TOOLS//  / } (unreadable $_tools_marker_file — using installed CLIs)"
        fi
    else
        if ! $dry_run; then
            mkdir -p .llm_settings
            {
                printf '# llm-init tool selection — generated %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
                printf '# Values: installed | all | claude | codex | gemini | copilot | opencode | crush | agy | grok | pi | omp | cursor\n'
                if $_LLM_INIT_NO_CLAUDE; then
                    printf '# Work persona: Claude is never deployed. Change with:  llm-init --tools a,b,c .\n'
                else
                    printf '# Claude is always deployed. Change with:  llm-init --tools a,b,c .\n'
                fi
                printf 'installed\n'
            } > "$_tools_marker_file"
        fi
        _llm_init_parse_tools installed
        echo "🧰 Tools: ${_LLM_INIT_TOOLS//  / } (default: core tools + CLIs installed here)"
    fi
    if $_LLM_INIT_NO_CLAUDE; then
        _LLM_INIT_TOOLS="${_LLM_INIT_TOOLS/ claude / }"
        echo "   ⏭️  Claude excluded (work persona)"
    fi
    echo ""

    echo "🧪 Testing agents (i- suite)..."
    _llm_init_render_testing_agents "$dry_run" "$source_dir"
    echo ""

    echo "📦 Copying configurations..."
    echo ""

    # Agents/skills/commands are generated into a staging dir, then copied into
    # the repo WITHOUT deleting anything. The staged files plus the tool-root
    # files form this run's deploy list (see _llm_init_prune_managed).
    local _stage _deployed
    _stage="$(mktemp -d "${TMPDIR:-/tmp}/llm-init-stage.XXXXXX")" || return 1
    _deployed="$_stage/.deployed-list"
    : > "$_deployed"

    # 1. Claude Code (PRIMARY Developer)
    echo "1️⃣  Claude Code (PRIMARY)"
    if ! _llm_init_tool_enabled claude; then
        echo "   ⏭️  Skipped (${_LLM_INIT_PERSONA:+$_LLM_INIT_PERSONA persona: }Claude not selected)"
        if [ -e .claude ] || [ -e CLAUDE.md ]; then
            echo "   ⚠️  .claude/ or CLAUDE.md from an earlier deploy is still here; llm-init leaves it alone."
            echo "      Remove it yourself if this repo should have no Claude configuration."
        fi
    else
    if [ -d "$source_dir/.claude" ]; then
        local -a _claude_excl=(
            --exclude='settings.local.json' --exclude='/settings.json' --exclude='*.local.*'
            --exclude='.cache/' --exclude='tmp/' --exclude='logs/' --exclude='.credentials.json'
            --exclude='history.jsonl' --exclude='debug/' --exclude='file-history/'
            --exclude='paste-cache/' --exclude='session-env/' --exclude='shell-snapshots/'
            --exclude='stats-cache.json' --exclude='statsig/' --exclude='todos/'
            --exclude='agents/' --exclude='skills/' --exclude='worktrees/'
        )
        # No --delete: files the repo added to .claude/ are the repo's.
        rsync -a $rsync_dry "${_claude_excl[@]}" "$source_dir/.claude/" .claude/
        _llm_init_rsync_list "$source_dir/.claude" "${_claude_excl[@]}" | sed 's|^|.claude/|' >> "$_deployed"
        echo "   ✅ .claude/ synchronized (secrets preserved)"
        # settings.json belongs to the repo once it exists: merge, never replace
        $dry_run || mkdir -p .claude
        _llm_init_merge_claude_settings "$source_dir/.claude/settings.json" ".claude/settings.json" "$dry_run"

        # Sync skills from canonical source (.llm_settings/skills/) into .claude/skills/
        if [ -d "$llm_settings_src/skills" ]; then
            # Never wipe .claude/skills: repos keep their own skills there. Retired
            # llm-init skills are removed via the deploy manifest instead.
            mkdir -p "$_stage/.claude/skills"
            _llm_init_skill_map_load "$llm_settings_src"

            local skill_count=0
            for skill_dir in "$llm_settings_src/skills"/*/; do
                local skill_name skill_dest
                skill_name=$(basename "$skill_dir")
                if [ -f "$skill_dir/SKILL.md" ]; then
                    _llm_init_skill_allowed "$skill_name" "$skill_profile" "$llm_settings_src" || continue
                    skill_dest="$(_llm_init_skill_name_for "$skill_name")"
                    if ! $dry_run; then
                        # rsync entire directory so skills with subdirectories (e.g. graphify/references/) are fully deployed
                        rsync -a "$skill_dir" "$_stage/.claude/skills/$skill_dest/"
                        _llm_init_normalize_skill_name "$_stage/.claude/skills/$skill_dest/SKILL.md" "$skill_dest"
                    fi
                    ((skill_count++))
                fi
            done
            echo "   ✅ .claude/skills/ synchronized ($skill_count skills [$skill_profile profile])"
        fi

        # Sync agents from canonical source (.llm_settings/agents/) into .claude/agents/
        if [ -d "$llm_settings_src/agents" ]; then
            mkdir -p "$_stage/.claude/agents"
            local agent_count=0
            for agent_file in "$llm_settings_src/agents"/*.md; do
                [ -f "$agent_file" ] || continue
                $dry_run || cp "$agent_file" "$_stage/.claude/agents/$(basename "$agent_file")"
                ((agent_count++))
            done
            echo "   ✅ .claude/agents/ synchronized ($agent_count agents from .llm_settings/agents/)"
        fi

        # Deploy ORCHESTRATOR.md
        if [ -f "$source_dir/.claude/ORCHESTRATOR.md" ]; then
            $dry_run || { mkdir -p "$_stage/.claude" && cp "$source_dir/.claude/ORCHESTRATOR.md" "$_stage/.claude/ORCHESTRATOR.md"; }
            echo "   ✅ .claude/ORCHESTRATOR.md deployed"
        fi
        # Copy the staged agents/skills into the repo (adds/overwrites, never deletes).
        $dry_run || { mkdir -p .claude && rsync -a "$_stage/.claude/" .claude/; }
    else
        echo "   ⚠️  .claude/ directory not found in source"
    fi

    if [ -f "$source_dir/CLAUDE.md" ]; then
        _llm_init_merge_claude_md "$source_dir/CLAUDE.md" "./CLAUDE.md" "$dry_run"
    else
        echo "   ⚠️  CLAUDE.md not found in source"
    fi

    _llm_init_ensure_production_gate_marker "$dry_run"
    fi

    echo ""

    # 2. Gemini CLI (SECONDARY Agent)
    echo "2️⃣  Gemini CLI (SECONDARY)"
    if ! _llm_init_tool_enabled gemini; then
        echo "   ⏭️  Skipped (not in --tools)"
    elif [ -d "$llm_settings_src/.gemini" ]; then
        local -a _gemini_excl=(
            --exclude='settings.local.json' --exclude='*.local.*' --exclude='.cache/'
            --exclude='tmp/' --exclude='logs/' --exclude='agents/' --exclude='commands/'
            --exclude='agent-prompts/'
        )
        # No --delete: files the repo added to .gemini/ are the repo's.
        rsync -a $rsync_dry "${_gemini_excl[@]}" "$llm_settings_src/.gemini/" .gemini/
        _llm_init_rsync_list "$llm_settings_src/.gemini" "${_gemini_excl[@]}" | sed 's|^|.gemini/|' >> "$_deployed"
        # Patch hardcoded macOS paths after sync (skip in dry-run)
        if ! $dry_run && [ -f ".gemini/settings.json" ] && [ -n "$uvx_path" ]; then
            sed -i.bak \
                -e "s|/opt/homebrew/bin/uvx|$uvx_path|g" \
                -e "s|/opt/homebrew/bin/npx|${npx_path:-/opt/homebrew/bin/npx}|g" \
                -e "s|/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin|$mcp_path|g" \
                .gemini/settings.json
            # Validate JSON after sed patching
            if command -v jq >/dev/null 2>&1 && ! jq empty .gemini/settings.json 2>/dev/null; then
                echo "   ❌ Path patching corrupted .gemini/settings.json — restoring backup" >&2
                mv .gemini/settings.json.bak .gemini/settings.json
            else
                rm -f .gemini/settings.json.bak
            fi
        fi
        # Sync agents from canonical source (.llm_settings/skills/) into .gemini/agents/
        # All files are converted to Gemini format: name+description frontmatter only,
        # digit-prefixed filenames rewritten, README.md excluded.
        if [ -d "$llm_settings_src/skills" ]; then
            # Generated into the staging dir; never wipes the repo's own agents/commands.
            mkdir -p "$_stage/.gemini/agents" "$_stage/.gemini/commands"
            local gemini_skill_count=0
            for skill_dir in "$llm_settings_src/skills"/*/; do
                local skill_name
                skill_name=$(basename "$skill_dir")
                if [ -f "$skill_dir/SKILL.md" ]; then
                    _llm_init_skill_allowed "$skill_name" "$skill_profile" "$llm_settings_src" || continue
                    # Reference material never deploys as an invocable agent —
                    # it goes to .gemini/agent-prompts/ verbatim instead
                    if _llm_init_gemini_excluded "$skill_name"; then
                        if ! $dry_run; then
                            mkdir -p "$_stage/.gemini/agent-prompts"
                            cp "$skill_dir/SKILL.md" "$_stage/.gemini/agent-prompts/${skill_name}.md"
                        fi
                        continue
                    fi
                    $dry_run || _llm_init_convert_for_gemini "$skill_dir/SKILL.md" "$_stage/.gemini/agents" "$skill_name"
                    $dry_run || _llm_init_convert_for_gemini_command "$skill_dir/SKILL.md" "$_stage/.gemini/commands" "$skill_name"
                    ((gemini_skill_count++))
                fi
            done
            # Also sync agents from .llm_settings/agents/ into .gemini/agents/ + .gemini/commands/
            if [ -d "$llm_settings_src/agents" ]; then
                for agent_file in "$llm_settings_src/agents"/*.md; do
                    [ -f "$agent_file" ] || continue
                    if _llm_init_gemini_excluded "$(basename "${agent_file%.md}")"; then
                        if ! $dry_run; then
                            mkdir -p "$_stage/.gemini/agent-prompts"
                            cp "$agent_file" "$_stage/.gemini/agent-prompts/$(basename "$agent_file")"
                        fi
                        continue
                    fi
                    $dry_run || _llm_init_convert_for_gemini "$agent_file" "$_stage/.gemini/agents"
                    $dry_run || _llm_init_convert_for_gemini_command "$agent_file" "$_stage/.gemini/commands"
                done
            fi
            # Also sync agents from MCP server templates (e.g. github/.gemini/agents/)
            if [ -d "$llm_settings_src/mcp-servers/github/.gemini/agents" ]; then
                for agent_file in "$llm_settings_src/mcp-servers/github/.gemini/agents"/*.md; do
                    [ -f "$agent_file" ] || continue
                    [[ "$(basename "$agent_file")" == "README.md" ]] && continue
                    $dry_run || _llm_init_convert_for_gemini "$agent_file" "$_stage/.gemini/agents"
                    $dry_run || _llm_init_convert_for_gemini_command "$agent_file" "$_stage/.gemini/commands"
                done
            fi
            $dry_run || rsync -a "$_stage/.gemini/" .gemini/
            echo "   ✅ .gemini/ synchronized ($gemini_skill_count skills [$skill_profile profile] + agents + commands, MCP configured)"
        else
            local gemini_agents
            gemini_agents=$(ls .gemini/agents/*.md 2>/dev/null | wc -l | tr -d ' ')
            echo "   ✅ .gemini/ synchronized ($gemini_agents agents, MCP configured)"
        fi
    else
        echo "   ⚠️  .gemini/ directory not found in source"
    fi
    echo ""

    # 3. Codex CLI (TERTIARY Agent)
    echo "3️⃣  Codex CLI (TERTIARY)"
    if ! _llm_init_tool_enabled codex; then
        echo "   ⏭️  Skipped (not in --tools)"
    elif [ -d "$llm_settings_src/.codex" ]; then
        local -a _codex_excl=(
            --exclude='config.local.toml' --exclude='*.local.*' --exclude='.cache/'
            --exclude='tmp/' --exclude='logs/' --exclude='agents/' --exclude='/hooks.json'
        )
        # No --delete: files the repo added to .codex/ are the repo's.
        rsync -a $rsync_dry "${_codex_excl[@]}" "$llm_settings_src/.codex/" .codex/
        _llm_init_rsync_list "$llm_settings_src/.codex" "${_codex_excl[@]}" | sed 's|^|.codex/|' >> "$_deployed"
        # Patch hardcoded macOS paths after sync (skip in dry-run)
        if ! $dry_run && [ -f ".codex/config.toml" ] && [ -n "$uvx_path" ]; then
            sed -i.bak \
                -e "s|/opt/homebrew/bin/uvx|$uvx_path|g" \
                -e "s|/opt/homebrew/bin/npx|${npx_path:-/opt/homebrew/bin/npx}|g" \
                .codex/config.toml
            rm -f .codex/config.toml.bak
        fi
        # Sync agents from canonical source (.llm_settings/skills/) into .codex/agents/
        if [ -d "$llm_settings_src/skills" ]; then
            # Only the .md agents are ours. TOML agents (Codex-native) and hooks.json (excluded
            # above) belong to the repo and are often untracked, so removing them is permanent.
            if ! $dry_run; then
                [ -L .codex/agents ] && rm -f .codex/agents
                mkdir -p .codex/agents
            fi
            # Generated into the staging dir; the repo's own .md agents are kept.
            mkdir -p "$_stage/.codex/agents"
            local codex_skill_count=0
            for skill_dir in "$llm_settings_src/skills"/*/; do
                local skill_name
                skill_name=$(basename "$skill_dir")
                if [ -f "$skill_dir/SKILL.md" ]; then
                    _llm_init_skill_allowed "$skill_name" "$skill_profile" "$llm_settings_src" || continue
                    $dry_run || cp "$skill_dir/SKILL.md" "$_stage/.codex/agents/$skill_name.md"
                    ((codex_skill_count++))
                fi
            done
            # Also sync agents from .llm_settings/agents/ into .codex/agents/
            if [ -d "$llm_settings_src/agents" ]; then
                for agent_file in "$llm_settings_src/agents"/*.md; do
                    [ -f "$agent_file" ] || continue
                    $dry_run || cp "$agent_file" "$_stage/.codex/agents/$(basename "$agent_file")"
                done
            fi
            $dry_run || rsync -a "$_stage/.codex/" .codex/
            echo "   ✅ .codex/ synchronized ($codex_skill_count skills [$skill_profile profile] + agents, MCP configured)"
        else
            local codex_agents
            codex_agents=$(ls .codex/agents/*.md 2>/dev/null | wc -l | tr -d ' ')
            echo "   ✅ .codex/ synchronized ($codex_agents agents, MCP configured)"
        fi
    else
        echo "   ⚠️  .codex/ directory not found in source"
    fi

    if [ -f "$source_dir/AGENTS.md" ]; then
        rsync -a $rsync_dry "$source_dir/AGENTS.md" .
        echo "   ✅ AGENTS.md synchronized"
    else
        echo "   ⚠️  AGENTS.md not found in source"
    fi

    # Deploy ORCHESTRATOR.md to .gemini/, .codex/, and .github/ for workflow parity
    if [ -f "$source_dir/.claude/ORCHESTRATOR.md" ]; then
        if _llm_init_tool_enabled gemini; then
            $dry_run || cp "$source_dir/.claude/ORCHESTRATOR.md" ".gemini/ORCHESTRATOR.md"
            echo "   ✅ .gemini/ORCHESTRATOR.md deployed"
        fi
        if _llm_init_tool_enabled codex; then
            $dry_run || cp "$source_dir/.claude/ORCHESTRATOR.md" ".codex/ORCHESTRATOR.md"
            echo "   ✅ .codex/ORCHESTRATOR.md deployed"
        fi
        if _llm_init_tool_enabled copilot; then
            $dry_run || mkdir -p .github
            $dry_run || cp "$source_dir/.claude/ORCHESTRATOR.md" ".github/ORCHESTRATOR.md"
            echo "   ✅ .github/ORCHESTRATOR.md deployed"
        fi
    fi
    echo ""

    # 4. GitHub Copilot CLI (QUATERNARY Agent)
    echo "4️⃣  GitHub Copilot CLI (QUATERNARY)"
    if ! _llm_init_tool_enabled copilot; then
        echo "   ⏭️  Skipped (not in --tools)"
    elif [ -d "$source_dir/.github" ]; then
        $dry_run || mkdir -p .github

        if [ -f "$source_dir/.github/COPILOT_CLI_SETUP.md" ]; then
            rsync -a $rsync_dry "$source_dir/.github/COPILOT_CLI_SETUP.md" .github/
            echo "   ✅ .github/COPILOT_CLI_SETUP.md synchronized"
        fi

        if [ -f "$source_dir/.github/copilot-config.json.example" ]; then
            rsync -a $rsync_dry "$source_dir/.github/copilot-config.json.example" .github/
            echo "   ✅ .github/copilot-config.json.example synchronized"
        fi

        # Sync + patch .github/mcp.json (repo-committed, auto-loaded per Copilot CLI's
        # own MCP config precedence — same mcpServers JSON shape as .mcp.json).
        if [ -n "$llm_settings_src" ] && [ -f "$llm_settings_src/.github/mcp.json" ]; then
            $dry_run || mkdir -p .github
            rsync -a $rsync_dry "$llm_settings_src/.github/mcp.json" .github/
            if ! $dry_run && [ -f ".github/mcp.json" ] && [ -n "$uvx_path" ]; then
                sed -i.bak \
                    -e "s|/opt/homebrew/bin/uvx|$uvx_path|g" \
                    -e "s|/opt/homebrew/bin/npx|${npx_path:-/opt/homebrew/bin/npx}|g" \
                    -e "s|/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin|$mcp_path|g" \
                    .github/mcp.json
                if command -v jq >/dev/null 2>&1 && ! jq empty .github/mcp.json 2>/dev/null; then
                    echo "   ❌ Path patching corrupted .github/mcp.json — restoring backup" >&2
                    mv .github/mcp.json.bak .github/mcp.json
                else
                    rm -f .github/mcp.json.bak
                fi
            fi
            echo "   ✅ .github/mcp.json synchronized"
        else
            echo "   ⚠️  .github/mcp.json not found in source"
        fi

        # copilot-instructions.md — same smart merge CLAUDE.md gets (full deploy if
        # absent, preserve if unmarked, replace-block if marked).
        if [ -f "$source_dir/CLAUDE.md" ]; then
            $dry_run || mkdir -p .github
            _llm_init_merge_claude_md "$source_dir/CLAUDE.md" "./.github/copilot-instructions.md" "$dry_run"
        fi

        # Sync agents from canonical source (.llm_settings/skills/) into .github/agents/.
        # Skills convert to Copilot's .agent.md format (name+description frontmatter,
        # tools omitted — defaults to all); reference material routes to
        # .github/agent-prompts/ verbatim instead of becoming an invocable agent.
        if [ -d "$llm_settings_src/skills" ]; then
            # Generated into the staging dir; never wipes the repo's own Copilot agents.
            mkdir -p "$_stage/.github/agents"
            local copilot_skill_count=0
            for skill_dir in "$llm_settings_src/skills"/*/; do
                local skill_name
                skill_name=$(basename "$skill_dir")
                if [ -f "$skill_dir/SKILL.md" ]; then
                    _llm_init_skill_allowed "$skill_name" "$skill_profile" "$llm_settings_src" || continue
                    if _llm_init_gemini_excluded "$skill_name"; then
                        if ! $dry_run; then
                            mkdir -p "$_stage/.github/agent-prompts"
                            cp "$skill_dir/SKILL.md" "$_stage/.github/agent-prompts/${skill_name}.md"
                        fi
                        continue
                    fi
                    $dry_run || _llm_init_convert_for_copilot "$skill_dir/SKILL.md" "$_stage/.github/agents" "$skill_name"
                    ((copilot_skill_count++))
                fi
            done
            # Also sync agents from .llm_settings/agents/ into .github/agents/
            if [ -d "$llm_settings_src/agents" ]; then
                for agent_file in "$llm_settings_src/agents"/*.md; do
                    [ -f "$agent_file" ] || continue
                    if _llm_init_gemini_excluded "$(basename "${agent_file%.md}")"; then
                        if ! $dry_run; then
                            mkdir -p "$_stage/.github/agent-prompts"
                            cp "$agent_file" "$_stage/.github/agent-prompts/$(basename "$agent_file")"
                        fi
                        continue
                    fi
                    $dry_run || _llm_init_convert_for_copilot "$agent_file" "$_stage/.github/agents"
                done
            fi
            $dry_run || { mkdir -p .github && rsync -a "$_stage/.github/" .github/; }
            echo "   ✅ .github/agents/ synchronized ($copilot_skill_count skills [$skill_profile profile] + agents, MCP configured)"
        else
            local copilot_agents
            copilot_agents=$(ls .github/agents/*.agent.md 2>/dev/null | wc -l | tr -d ' ')
            echo "   ✅ .github/agents/ synchronized ($copilot_agents agents, MCP configured)"
        fi
    else
        echo "   ⚠️  .github/ directory not found in source"
    fi
    echo ""

    # 4b. Additional CLIs: OpenCode, Crush, Antigravity (agy), Grok Build, Pi, Oh My Pi
    echo "🧰 OpenCode / Crush / Antigravity / Grok Build / Pi / Oh My Pi (+ Gemini skills)"
    if _llm_init_any_tool_enabled gemini opencode crush agy grok pi omp cursor; then
        _llm_init_deploy_shared_skills "$dry_run" "$llm_settings_src" "$skill_profile"
        _llm_init_gemini_dedupe_commands "$dry_run"
        _llm_init_deploy_tool_agents "$dry_run" "$llm_settings_src" "$skill_profile"
        echo "   ℹ️  Grok Build reads .claude/skills and .claude/agents natively; Crush and Pi have no agent format"
        echo "   ℹ️  Their MCP config is derived from the filtered .mcp.json (see MCP filtering below)"
    else
        echo "   ⏭️  Skipped (none selected in --tools)"
    fi
    _llm_init_agent_reference_paths "$dry_run" "$llm_settings_src"
    echo ""

    # 5. MCP Configuration
    echo "5️⃣  MCP Servers"
    if [ -n "$llm_settings_src" ] && [ -f "$llm_settings_src/.mcp.json" ]; then
        rsync -a $rsync_dry "$llm_settings_src/.mcp.json" .
        # Patch hardcoded macOS paths after sync (skip in dry-run)
        if ! $dry_run && [ -f ".mcp.json" ] && [ -n "$uvx_path" ]; then
            sed -i.bak \
                -e "s|/opt/homebrew/bin/uvx|$uvx_path|g" \
                -e "s|/opt/homebrew/bin/npx|${npx_path:-/opt/homebrew/bin/npx}|g" \
                -e "s|/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin|$mcp_path|g" \
                .mcp.json
            # Validate JSON after sed patching
            if command -v jq >/dev/null 2>&1 && ! jq empty .mcp.json 2>/dev/null; then
                echo "   ❌ Path patching corrupted .mcp.json — restoring backup" >&2
                mv .mcp.json.bak .mcp.json
            else
                rm -f .mcp.json.bak
            fi
        fi
        echo "   ✅ .mcp.json synchronized"
    else
        echo "   ⚠️  .mcp.json not found in source"
    fi
    echo ""

    # 6. LLM Settings (all subdirectories synchronized recursively)
    echo "6️⃣  LLM Settings Directory"
    if [ -n "$llm_settings_src" ] && [ -d "$llm_settings_src" ]; then
        $dry_run || mkdir -p .llm_settings

        # Synchronize llm_settings with secrets/local files excluded
        rsync -a $rsync_dry --delete \
            --filter='include .env.example' \
            --filter='include .env.*.example' \
            --filter='include .llm_env_example' \
            --filter='exclude .env' \
            --filter='exclude .env.*' \
            --filter='exclude .llm_env' \
            --filter='exclude *.local.*' \
            --filter='protect .env' \
            --filter='protect .env.*' \
            --filter='protect .llm_env' \
            --filter='protect *.local.*' \
            --filter='exclude repo-tenants' \
            --filter='protect repo-tenants' \
            --filter='exclude repo-mcp-servers' \
            --filter='protect repo-mcp-servers' \
            --filter='exclude repo-tools' \
            --filter='protect repo-tools' \
            --filter='exclude repo-persona' \
            --filter='protect repo-persona' \
            --filter='exclude repo-deployed-files' \
            --filter='protect repo-deployed-files' \
            ${_persona_rsync_excl[@]+"${_persona_rsync_excl[@]}"} \
            --exclude='.DS_Store' \
            --exclude='.cache/' \
            --exclude='tmp/' \
            --exclude='logs/' \
            --exclude='*token*' \
            --exclude='*secret*' \
            --exclude='*credential*' \
            --exclude='*password*' \
            --exclude='*.pem' \
            --exclude='*.key' \
            --exclude='mcp-servers/*/.claude' \
            --exclude='scripts/.claude/' \
            --exclude='scripts/.gemini/' \
            --exclude='scripts/.codex/' \
            --exclude='scripts/.github/' \
            --exclude='scripts/.mcp.json' \
            --exclude='scripts/.llm_settings/' \
            "$llm_settings_src/" .llm_settings/

        # Make scripts executable
        if ! $dry_run; then
            find .llm_settings/scripts -type f -name '*.sh' -exec chmod +x {} \; 2>/dev/null || true
            find .llm_settings/git-hooks -type f -exec chmod +x {} \; 2>/dev/null || true
            find .llm_settings/mcp-servers -type f -name '*.sh' -exec chmod +x {} \; 2>/dev/null || true
        fi

        echo "   ✅ .llm_settings/ synchronized (secrets preserved, scripts executable)"
        # Wrapper folders of another persona left by an earlier deploy (rsync never
        # deletes excluded paths): remove the files llm-init itself ships there (same
        # path in the source); keep anything else, such as a credential file, and say
        # so (one-list-handoff row 182, 2026-12-30).
        if [ -n "$_LLM_INIT_PERSONA" ]; then
            local _lp _lf _rel _gone=0 _kept=""
            for _lp in $(_llm_init_persona_forbidden_paths "$_LLM_INIT_PERSONA"); do
                [ -d ".llm_settings/mcp-servers/$_lp" ] && [ ! -L ".llm_settings/mcp-servers/$_lp" ] || continue
                while IFS= read -r _lf; do
                    _rel="${_lf#.llm_settings/}"
                    if [ -f "$llm_settings_src/$_rel" ] && [ ! -L "$_lf" ]; then
                        if $dry_run; then echo "   ℹ️  [dry-run] Would remove $_lf (another persona's wrapper)"
                        else rm -f "$_lf"; fi
                        _gone=$((_gone + 1))
                    else
                        _kept="$_kept $_lf"
                    fi
                done < <(find ".llm_settings/mcp-servers/$_lp" \( -type f -o -type l \) 2>/dev/null | sort)
                $dry_run || find ".llm_settings/mcp-servers/$_lp" -depth -type d -empty -delete 2>/dev/null || true
            done
            [ "$_gone" -gt 0 ] && ! $dry_run && echo "   🧹 Removed $_gone wrapper file(s) of another persona left by an earlier deploy"
            if [ -n "$_kept" ]; then
                echo "   ⚠️  Kept files llm-init does not ship in another persona's wrapper folders (review them):"
                echo "     $_kept"
            fi
        fi

        # ── Env file deployment (--env flag) ──────────────────────────
        if [[ -n "${env_store:-}" ]]; then
            local env_src="$env_store/mcp-servers"
            echo ""
            echo "🔑 Deploying .env files from: $env_src"

            if [[ -d "$env_src" ]]; then
                local _env_deployed=0 _env_missing=0
                local -a _env_paths=()

                if [[ ${#mcp_servers[@]} -gt 0 ]]; then
                    # Scoped to selected MCP servers
                    for _srv in "${mcp_servers[@]}"; do
                        case "$_srv" in
                            github-labs)           _env_paths+=("github/labs") ;;
                            github-fluence)        _env_paths+=("github/fluence") ;;
                            github-agentshroud)    _env_paths+=("github/agentshroud") ;;
                            atlassian-fluence)     _env_paths+=("atlassian/fluence") ;;
                            atlassian-agentshroud) _env_paths+=("atlassian/agentshroud") ;;
                            atlassian-labs)        _env_paths+=("atlassian/idallasj") ;;   # atlassian/labs is a symlink to it
                            home-assistant)        _env_paths+=("home-assistant") ;;
                            devonthink)            _env_paths+=("devonthink") ;;
                            # aws, xmind, safari have no credentials — skip silently
                        esac
                    done
                else
                    # No --mcp filter: deploy all .env files in store
                    while IFS= read -r -d '' _src_env; do
                        local _rel="${_src_env#"$env_src/"}"
                        if [ -n "$_LLM_INIT_PERSONA" ] && case " $(_llm_init_persona_forbidden_paths "$_LLM_INIT_PERSONA" | tr '\n' ' ') " in *" $(dirname "$_rel") "*) true ;; *) false ;; esac; then
                            continue   # another persona's credentials
                        fi
                        _env_paths+=("$(dirname "$_rel")")
                    done < <(find "$env_src" -name ".env" -type f -print0 2>/dev/null | sort -z)
                fi

                for _rel_dir in "${_env_paths[@]}"; do
                    local _src_env="$env_src/$_rel_dir/.env"
                    local _dest=".llm_settings/mcp-servers/$_rel_dir/.env"
                    local _dest_dir=".llm_settings/mcp-servers/$_rel_dir"

                    if [[ ! -f "$_src_env" ]]; then
                        echo "   ⚠️  Not in store (skipped): $_rel_dir/.env"
                        ((_env_missing++)) || true
                        continue
                    fi

                    if $dry_run; then
                        echo "   (dry-run) ✅ Deployed: $_rel_dir/.env"
                    else
                        mkdir -p "$_dest_dir"
                        cp "$_src_env" "$_dest"
                        chmod 600 "$_dest"
                        echo "   ✅ Deployed: $_rel_dir/.env"
                    fi
                    ((_env_deployed++)) || true
                done

                echo "   Deployed: $_env_deployed | Not in store (skipped): $_env_missing"
            else
                echo "   ⚠️  Secrets store not found: $env_src"
                echo "      Run: .llm_settings/scripts/security/setup-env-store.sh"
            fi
        fi
    else
        echo "   ⚠️  .llm_settings/ directory not found in source"
    fi

    # Enforce legacy -> dot-directory migration in target repo
    # (handles edge cases where legacy folder survives cleanup)
    if [ -d "llm_settings" ]; then
        if [ -d ".llm_settings" ]; then
            if [ -f "llm_settings/scripts/llm-init.sh" ] || [ -d "llm_settings/skills" ] || [ -d "llm_settings/agents" ]; then
                echo "   🧹 Removing legacy llm_settings/ (migrated to .llm_settings/)"
                $dry_run || rm -rf "llm_settings"
            fi
        else
            echo "   🔁 Migrating legacy llm_settings/ -> .llm_settings/"
            if $dry_run; then
                echo "   ℹ️  [dry-run] Would move llm_settings to .llm_settings"
            else
                mv "llm_settings" ".llm_settings"
            fi
        fi
    fi
    echo ""

    # 7. Git Security Configuration
    echo "7️⃣  Git Security Configuration"

    # Deploy .gitignore (augment if exists)
    if [ -f "$llm_settings_src/templates/.gitignore" ]; then
        if [ -f ".gitignore" ]; then
            _llm_init_append_missing_lines "$llm_settings_src/templates/.gitignore" .gitignore "$dry_run" .gitignore
        else
            rsync -a $rsync_dry "$llm_settings_src/templates/.gitignore" .
            echo "   ✅ .gitignore deployed from template"
        fi
    else
        echo "   ⚠️  .gitignore template not found in source"
    fi

    # Deploy .pre-commit-config.yaml (preserve existing if present)
    if [ -f "$llm_settings_src/templates/.pre-commit-config.yaml" ]; then
        if [ -f ".pre-commit-config.yaml" ]; then
            echo "   ✅ .pre-commit-config.yaml preserved (existing repo config kept)"
        else
            rsync -a $rsync_dry "$llm_settings_src/templates/.pre-commit-config.yaml" .
            echo "   ✅ .pre-commit-config.yaml deployed"
        fi
    else
        echo "   ⚠️  .pre-commit-config.yaml template not found in source"
    fi

    # Deploy the CI template (opt-in, --ci; LLMS-52): only when the repo has no ci.yml
    if $want_ci; then
        if [ ! -f "$llm_settings_src/templates/ci.yml" ]; then
            echo "   ⚠️  ci.yml template not found in source"
        elif [ -f ".github/workflows/ci.yml" ]; then
            echo "   ✅ .github/workflows/ci.yml preserved (existing CI kept; --ci never overwrites)"
        elif $dry_run; then
            echo "   ℹ️  [dry-run] Would deploy .github/workflows/ci.yml from templates/ci.yml"
        else
            mkdir -p .github/workflows && cp "$llm_settings_src/templates/ci.yml" .github/workflows/ci.yml \
                && echo "   ✅ .github/workflows/ci.yml deployed (add the repo's own lint/test jobs)"
        fi
    fi

    # Deploy .gitallowed (always augment if exists)
    if [ -f "$llm_settings_src/templates/.gitallowed" ]; then
        if [ -f ".gitallowed" ]; then
            _llm_init_append_missing_lines "$llm_settings_src/templates/.gitallowed" .gitallowed "$dry_run" .gitallowed
        else
            rsync -a $rsync_dry "$llm_settings_src/templates/.gitallowed" .
            echo "   ✅ .gitallowed deployed from template"
        fi
    else
        echo "   ⚠️  .gitallowed template not found in source"
    fi

    # Deploy gitleaks.toml (augment if existing)
    if [ -f "$llm_settings_src/git-hooks/gitleaks.toml" ]; then
        if [ -f "gitleaks.toml" ]; then
            if $dry_run; then
                echo "   ℹ️  [dry-run] Would augment existing gitleaks.toml (non-destructive)"
            else
                if grep -q "path = \".llm_settings/git-hooks/gitleaks.toml\"" gitleaks.toml 2>/dev/null || grep -q "regexes = \\['REDACTED'\\]" gitleaks.toml 2>/dev/null; then
                    echo "   ✅ gitleaks.toml preserved (already contains llm_settings rule)"
                elif grep -q "^\\[extend\\]" gitleaks.toml 2>/dev/null; then
                    echo "   ⚠️  gitleaks.toml has [extend] already; skipped auto-merge to avoid breaking existing config"
                    echo "      Add manually: path = \".llm_settings/git-hooks/gitleaks.toml\" under [extend]"
                else
                    {
                        echo ""
                        echo "# Added by llm-init: extend with llm_settings defaults"
                        echo "[extend]"
                        echo "path = \".llm_settings/git-hooks/gitleaks.toml\""
                    } >> gitleaks.toml
                    echo "   ✅ gitleaks.toml augmented via [extend] path to .llm_settings/git-hooks/gitleaks.toml"
                fi
            fi
        else
            rsync -a $rsync_dry "$llm_settings_src/git-hooks/gitleaks.toml" .
            echo "   ✅ gitleaks.toml deployed (custom gitleaks config)"
        fi
    else
        echo "   ⚠️  gitleaks.toml not found in source"
    fi

    # Check if this is a git repository (handles both normal repos and git worktrees)
    if git rev-parse --git-dir > /dev/null 2>&1; then
        # Install pre-commit hooks if pre-commit is available
        if command -v pre-commit &> /dev/null && [ -f ".pre-commit-config.yaml" ]; then
            echo "   🔒 Installing pre-commit hooks..."
            if $dry_run; then
                echo "   ℹ️  [dry-run] Would install pre-commit hooks"
            else
                _pc_install_err="$(mktemp)"
                # LLMS-58: take the run-log shim off first so pre-commit sees its own hook
                # (otherwise it moves the shim to pre-commit.legacy); wrap again below.
                if [ -f ".llm_settings/git-hooks/runlog-wrap.sh" ]; then
                    bash .llm_settings/git-hooks/runlog-wrap.sh unwrap pre-commit >/dev/null 2>&1 || true
                fi
                if pre-commit install --install-hooks >"$_pc_install_err" 2>&1 || pre-commit install >"$_pc_install_err" 2>&1; then
                    _pc_installed=true
                else
                    _pc_installed=false
                fi

                if $_pc_installed; then
                    # Create secrets baseline if detect-secrets is configured
                    # The deployed .pre-commit-config.yaml passes --baseline .secrets.baseline,
                    # so the file MUST exist or the detect-secrets hook fails on every commit.
                    if grep -q "detect-secrets" ".pre-commit-config.yaml" 2>/dev/null; then
                        if [ ! -f ".secrets.baseline" ]; then
                            echo "   📊 Creating secrets baseline..."
                            # Try each scanner until one writes a baseline: a detect-secrets on
                            # PATH can be a broken shim (e.g. a conda env missing the module).
                            # uvx runs the repo's own hook rev: a baseline from a newer version
                            # names plugins an older hook cannot load (e.g. 1.5.0 vs 1.4.0).
                            # Each scan is time-limited: on a very large repo (tens of thousands of
                            # files, big JSON/media) a scan can run for hours. After a timeout the
                            # other scanners are skipped, since they would be just as slow.
                            local _bl_to="${LLM_INIT_BASELINE_TIMEOUT:-300}" _bl_rc=0 _bl_timed_out=false
                            if command -v detect-secrets &> /dev/null; then
                                _llm_init_time_limited "$_bl_to" detect-secrets scan > .secrets.baseline 2>/dev/null; _bl_rc=$?
                                [ "$_bl_rc" -eq 142 ] && _bl_timed_out=true
                            fi
                            if ! $_bl_timed_out && [ ! -s ".secrets.baseline" ] && python3 -c 'import detect_secrets' 2>/dev/null; then
                                _llm_init_time_limited "$_bl_to" python3 -m detect_secrets.main scan > .secrets.baseline 2>/dev/null; _bl_rc=$?
                                [ "$_bl_rc" -eq 142 ] && _bl_timed_out=true
                            fi
                            if ! $_bl_timed_out && [ ! -s ".secrets.baseline" ] && command -v uvx &> /dev/null; then
                                _ds_rev="$(grep -A1 'Yelp/detect-secrets' .pre-commit-config.yaml | sed -n 's/.*rev:[[:space:]]*v\{0,1\}\([0-9][0-9.]*\).*/\1/p' | head -1)"
                                _llm_init_time_limited "$_bl_to" uvx --from "detect-secrets==${_ds_rev:-1.5.0}" detect-secrets scan > .secrets.baseline 2>/dev/null; _bl_rc=$?
                                [ "$_bl_rc" -eq 142 ] && _bl_timed_out=true
                            fi
                            if $_bl_timed_out; then
                                rm -f .secrets.baseline
                                echo "   ⚠️  secrets baseline scan timed out after ${_bl_to}s — .secrets.baseline NOT created."
                                echo "      Run it by hand (it may take a while on a repo this size):"
                                echo "      detect-secrets scan > .secrets.baseline"
                                echo "      (or raise the limit: LLM_INIT_BASELINE_TIMEOUT=<seconds> llm-init …)"
                            elif [ -s ".secrets.baseline" ]; then
                                echo "   ✅ .secrets.baseline created"
                            else
                                rm -f .secrets.baseline
                                echo "   ⚠️  detect-secrets CLI not available — .secrets.baseline NOT created."
                                echo "      The detect-secrets pre-commit hook will fail until you run:"
                                echo "      pipx install detect-secrets && detect-secrets scan > .secrets.baseline"
                            fi
                        fi
                    fi

                    echo "   ✅ Pre-commit hooks installed"
                    _llm_init_hook_runlog_wrap

                    # Optional: Run once to verify
                    if _llm_init_ask_yn "Run pre-commit on all files now?"; then
                        echo "   🔍 Running pre-commit checks..."
                        pre-commit run --all-files || true
                        echo ""
                    fi
                else
                    echo "   ⚠️  Pre-commit hooks NOT installed:"
                    sed 's/^/      /' "$_pc_install_err"
                    if grep -q "core.hooksPath" "$_pc_install_err"; then
                        echo "      Fix with: git config --unset-all core.hooksPath"
                        echo "      Then re-run: pre-commit install --install-hooks"
                    else
                        echo "      Resolve the error above, then run: pre-commit install --install-hooks"
                    fi
                fi
                rm -f "$_pc_install_err"
            fi
        else
            # Fall back to manual git hooks
            if [ -f ".llm_settings/git-hooks/install.sh" ]; then
                echo "   🔒 Installing fallback git hooks..."
                if $dry_run; then
                    echo "   ℹ️  [dry-run] Would install fallback git hooks"
                else
                    chmod +x .llm_settings/git-hooks/install.sh
                    # Run in current directory context (ensure .git is visible)
                    if (cd "$(pwd)" && .llm_settings/git-hooks/install.sh 2>&1); then
                        echo "   ✅ Fallback git hooks installed"
                        _llm_init_hook_runlog_wrap
                    else
                        echo "   ⚠️  Fallback hook installation failed (not a git repo)"
                    fi
                fi
            else
                echo "   ⚠️  Git hooks installer not found"
            fi

            if ! command -v pre-commit &> /dev/null; then
                echo "   💡 Tip: Install pre-commit for better security"
                echo "      pip install pre-commit"
            fi
        fi
        # LLMS-65: last, so pre-commit install and the run-log shim cannot drop it.
        _llm_init_guard_git_hooks "$dry_run"
    else
        echo "   ⚠️  Not a git repository - hooks not installed"
        echo "      Run 'pre-commit install' or '.llm_settings/git-hooks/install.sh' after git init"
    fi
    echo ""

    _llm_init_graphify_setup "$source_dir" "$dry_run"
    echo ""

    # 8. Security Scripts & Audit
    echo "8️⃣  Security Setup"
    if [ -d ".llm_settings/scripts/security" ]; then
        echo "   ✅ Security scripts available:"
        echo "      - setup-direnv.sh      (secure environment variables)"
        echo "      - setup-pgpass.sh      (PostgreSQL passwords)"
        echo "      - security-audit.sh    (scan for secrets in history)"
        echo "      - quick-setup.sh       (run all security setup)"

        # Optionally run security audit
        if git rev-parse --git-dir > /dev/null 2>&1; then
            if $dry_run; then
                echo "   ℹ️  [dry-run] Would prompt: Run security audit now?"
            else
                if _llm_init_ask_yn "Run security audit now?"; then
                    echo ""
                    .llm_settings/scripts/security/security-audit.sh
                    echo ""
                fi
            fi
        fi
    else
        echo "   ⚠️  Security scripts not found in source"
    fi
    echo ""

    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "✅ LLM AI tool configurations synchronized successfully!"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "🔄 Synchronization behavior:"
    echo "   ✅ Added new files from source"
    echo "   ✅ Updated existing files to match source"
    echo "   ✅ Removed obsolete files (no longer in source)"
    echo "   ✅ Preserved secrets (.env, *.local.*, credentials, tokens)"
    echo ""
    echo "📁 Files synchronized:"
    echo "   - .claude/                      (agents, skills, hooks, settings)"
    echo "   - .gemini/                      (agents, settings.json, GEMINI.md)"
    echo "   - .codex/                       (agents, config.toml)"
    echo "   - .github/                      (agents, mcp.json, copilot-instructions.md)"
    echo "   - .mcp.json                     (MCP servers for Claude Code)"
    echo "   - .gitignore                    (comprehensive security template)"
    echo "   - .pre-commit-config.yaml       (secret detection framework)"
    echo "   - .gitallowed                   (false positive patterns)"
    if [ -f "$(git rev-parse --git-common-dir 2>/dev/null)/hooks/pre-commit" ]; then
        echo "   - .git/hooks/pre-commit         (secret scanning protection)"
    fi
    echo "   - CLAUDE.md                     (primary developer context)"
    echo "   - AGENTS.md                     (secondary/tertiary agent context)"
    echo "   - .llm_settings/                 (organized LLM configuration)"
    echo "     ├── agents/                   (real subagent definitions — all CLIs)"
    echo "     ├── ci-cd/                    (CI/CD pipeline definitions)"
    echo "     ├── docs/                     (documentation files)"
    echo "     ├── env/                      (environment templates)"
    echo "     ├── git-hooks/                (fallback security hooks)"
    echo "     ├── mcp-servers/              (GitHub & Atlassian MCP servers)"
    echo "     ├── podcast/                  (podcast pipeline definitions)"
    echo "     ├── scripts/                  (deployment & security scripts)"
    echo "     │   ├── llm-init.sh"
    echo "     │   └── security/             (direnv, pgpass, audit)"
    echo "     ├── skills/                   (60 skill definitions — all CLIs)"
    echo "     ├── sre/                      (SRE runbooks and definitions)"
    echo "     ├── templates/                (.gitignore, pre-commit, .gitallowed)"
    echo "     └── WORKFLOW.md               (multi-agent workflow guide)"
    echo ""
    $dry_run || { _llm_init_fanout_stamp "$llm_settings_src"; echo ""; }
    echo "📝 Next steps:"
    echo "   1. 📖 Read: .llm_settings/docs/SECURITY_GUIDE.md"
    echo "   2. 📖 Read: .llm_settings/docs/CONFIGURATION_SUMMARY.md"
    echo "   3. 🔒 Security: .llm_settings/scripts/security/quick-setup.sh"
    echo "   4. 🔌 MCP GitHub: cp .llm_settings/mcp-servers/github/.env.example .env"
    echo "   5. 🔌 MCP User: .llm_settings/scripts/setup-mcp-user.sh (global config)"
    echo "   6. ☁️  AWS: export AWS_PROFILE=default AWS_REGION=us-east-1"
    echo "   7. 🏠 Home Assistant MCP: export HA_TOKEN=<long-lived-access-token>"
    echo "      (Settings → Security → Long-Lived Access Tokens → Create Token)"
    echo "      Optional: export HA_BASE_URL=http://homeassistant.local:8123"
    echo "   8. 🤖 Test tools:"
    echo "      - claude      (PRIMARY developer)"
    echo "      - gemini      (SECONDARY agent)"
    echo "      - codex       (TERTIARY agent)"
    echo "      - copilot     (QUATERNARY agent)"
    echo "   9. 🧪 Tests without a prompt: allow this repo's own test entry point in"
    echo "      .claude/settings.json → permissions.allow, e.g. \"Bash(make test:*)\" or"
    echo "      \"Bash(bash tests/run-unit.sh:*)\". llm-init keeps such entries; it removes only"
    echo "      run-anything entries (python3, pytest, bash, chmod …), which only Isaiah may allow."
    echo "  10. 🌿 Remove a merged branch: three separate commands (a bare 'git pull' on the"
    echo "      default branch is refused; use --ff-only):"
    echo "        git switch main && git pull --ff-only"
    echo "        git push origin --delete <branch>"
    echo "        git branch -d <branch>"
    echo ""
    echo "🔌 MCP Servers configured:"
    echo "   - GitHub          (.llm_settings/mcp-servers/github/)"
    echo "   - Atlassian       (.llm_settings/mcp-servers/atlassian/)"
    echo "   - AWS API         (via uvx awslabs.aws-api-mcp-server)"
    echo "   - XMind Generator (via npx xmind-generator-mcp)"
    echo "   - Safari          (safari-mcp; one shared daemon when installed: mcp-servers/safari/safari-daemon.sh)"
    echo "   - Home Assistant  (.llm_settings/mcp-servers/home-assistant/)"
    echo "   - macuse          (opt-in via --mcp macuse; global user-scope, macOS only)"
    echo "   - twg             (opt-in via --mcp twg; not an MCP server — status check only, see docs/MCP_README.md)"
    echo ""
    echo "   📝 Project-level: .mcp.json (works in this repo only)"
    echo "   💡 User-level: Run setup-mcp-user.sh to enable 'claude mcp list'"
    echo "   🔧 Select servers per-repo: llm-init --mcp <server> [--mcp <server>]... ."
    echo ""

    # Offer to configure user-level MCP servers
    if [ -f ".llm_settings/scripts/setup-mcp-user.sh" ]; then
        if $dry_run; then
            echo "   ℹ️  [dry-run] Would prompt: Configure MCP servers globally?"
        else
            if _llm_init_ask_yn "Configure MCP servers globally (user-level)?"; then
                echo ""
                .llm_settings/scripts/setup-mcp-user.sh
                echo ""
            else
                echo "   ⏭️  Skipped user-level MCP setup"
                echo "      Run later with: .llm_settings/scripts/setup-mcp-user.sh"
                echo ""
            fi
        fi
    fi

    # Deploy manifest: remove only retired files llm-init itself deployed before,
    # and only in the tool folders deployed on this run.
    if $dry_run; then
        echo "   ℹ️  [dry-run] Deploy manifest not checked or written"
    else
        ( cd "$_stage" && find .claude .gemini .codex .github -type f 2>/dev/null ) >> "$_deployed"
        local _roots=""
        _llm_init_tool_enabled claude && [ -d "$source_dir/.claude" ] && _roots="$_roots .claude/"
        _llm_init_tool_enabled gemini && [ -d "$llm_settings_src/.gemini" ] && _roots="$_roots .gemini/"
        _llm_init_tool_enabled codex  && [ -d "$llm_settings_src/.codex" ]  && _roots="$_roots .codex/"
        _llm_init_tool_enabled copilot && [ -d "$_stage/.github" ] && _roots="$_roots .github/agents/ .github/agent-prompts/"
        [ -n "$_roots" ] && _llm_init_prune_managed .llm_settings/repo-deployed-files "$_deployed" false "$_roots"
    fi
    rm -rf "$_stage"

    # Apply MCP server filtering after all rsync operations
    echo ""
    echo "🎛️  Applying MCP server filtering..."
    _llm_init_render_mcp "$dry_run"
    echo ""

    # MCP for OpenCode / Crush / agy / Grok / Pi / Oh My Pi — derived from the filtered .mcp.json
    if _llm_init_any_tool_enabled opencode crush agy grok pi omp cursor; then
        echo "🧰 Emitting MCP config for the additional CLIs..."
        _llm_init_mcp_emit_tools "$dry_run"
        echo ""
    fi
    _llm_init_mcp_prune_unselected "$dry_run"
    # .mcp.json is Claude's file; without Claude it was only the source for the
    # derived configs above.
    if ! _llm_init_tool_enabled claude && [ -f .mcp.json ] && ! $dry_run; then
        if git ls-files --error-unmatch .mcp.json >/dev/null 2>&1; then
            echo "   ⚠️  .mcp.json is tracked in git; left in place (Claude is not selected)"
        else
            rm -f .mcp.json
            echo "   🧹 Removed .mcp.json (Claude is not selected)"
        fi
    fi

    echo "🧪 Testing agents summary..."
    _llm_init_testing_summary "$dry_run" "$source_dir"
    echo ""

    # macuse: global user-scope MCP registration (opt-in via --mcp macuse).
    # Not part of the per-repo file rendering above — see _llm_init_ensure_macuse.
    local _macuse_selected=false _ms
    for _ms in "${mcp_servers[@]:-}"; do
        [ "$_ms" = "macuse" ] && _macuse_selected=true
    done
    if ! $_macuse_selected && [ ${#mcp_servers[@]} -eq 0 ] \
        && [ -f "$_mcp_marker_file" ] && grep -qx 'macuse' "$_mcp_marker_file" 2>/dev/null; then
        _macuse_selected=true  # sticky: no --mcp given this run, but prior selection included macuse
    fi
    if $_macuse_selected; then
        _llm_init_ensure_macuse "$dry_run"
        echo ""
    fi

    # twg: Atlassian Teamwork Graph CLI status check (opt-in via --mcp twg).
    # Not part of the per-repo file rendering above — see _llm_init_check_twg.
    local _twg_selected=false _tw
    for _tw in "${mcp_servers[@]:-}"; do
        [ "$_tw" = "twg" ] && _twg_selected=true
    done
    if ! $_twg_selected && [ ${#mcp_servers[@]} -eq 0 ] \
        && [ -f "$_mcp_marker_file" ] && grep -qx 'twg' "$_mcp_marker_file" 2>/dev/null; then
        _twg_selected=true  # sticky: no --mcp given this run, but prior selection included twg
    fi
    # Account-scope context (fluence | personal | mixed | none), derived from this
    # run's selection or, when no --mcp was given, the sticky marker. Drives the
    # twg account-separation guard and the sf auth check (both warn-only).
    local -a _ctx_servers=()
    local _cl
    if [ ${#mcp_servers[@]} -gt 0 ]; then
        _ctx_servers=("${mcp_servers[@]}")
    elif [ -f "$_mcp_marker_file" ]; then
        while IFS= read -r _cl; do
            _cl="${_cl%%#*}"; _cl="${_cl//[[:space:]]/}"
            [ -n "$_cl" ] && _ctx_servers+=("$_cl")
        done < "$_mcp_marker_file"
    fi
    local _mcp_ctx
    _mcp_ctx="$(_llm_init_mcp_context ${_ctx_servers[@]+"${_ctx_servers[@]}"})"
    if [ "$_mcp_ctx" != "none" ]; then
        _twg_selected=true  # group selection implies the read-only twg check (guarded by account scope)
    fi
    if $_twg_selected; then
        _llm_init_check_twg "$dry_run" "$_mcp_ctx"
        echo ""
    fi
    if [ "$_mcp_ctx" != "none" ]; then
        _llm_init_check_sf "$dry_run" "$_mcp_ctx"
        echo ""
    fi

    # gmail: Hermes / OpenClaw are outside llm-init's per-repo rendering — print setup.
    local _gm_selected=false _gm
    for _gm in ${_ctx_servers[@]+"${_ctx_servers[@]}"}; do
        [ "$_gm" = "gmail" ] && _gm_selected=true
    done
    if $_gm_selected; then
        _llm_init_gmail_global_hint "$dry_run"
        echo ""
    fi

    # Gemini CLI: user-level Vertex AI setup for whoever runs the deploy ($HOME only)
    if _llm_init_tool_enabled gemini && ! $no_gemini_setup; then
        echo "♊ Gemini CLI user setup"
        _llm_init_gemini_user_setup "$dry_run" "$source_dir"
        echo ""
    fi

    # agy (Antigravity CLI): user-level setup for whoever runs the deploy ($HOME only)
    if _llm_init_tool_enabled agy && ! $no_agy_setup; then
        echo "🛰️  Antigravity CLI (agy) user setup"
        _llm_init_agy_user_setup "$dry_run" "$source_dir"
        echo ""
    fi

    # Vim mode defaults: user-level ($HOME only); only keys the person hasn't set
    echo "⌨️  Vim mode defaults"
    if $no_vim; then
        echo "   ⏭️  Vim mode defaults: skipped (--no-vim)"
    else
        local _vim_tools=(claude)
        _llm_init_tool_enabled agy && _vim_tools+=(agy)
        _llm_init_vim_setup "$dry_run" "${_vim_tools[@]}"
    fi
    echo ""

    # Status line: user-level ($HOME only); CLIs that run a status-line command (LLMS-85)
    echo "📊 Status line"
    if $no_statusline; then
        echo "   ⏭️  Status line: skipped (--no-statusline)"
    else
        local _sl_tools=(claude)
        _llm_init_tool_enabled agy && _sl_tools+=(agy)
        _llm_init_tool_enabled grok && _sl_tools+=(grok)
        _llm_init_statusline_setup "$dry_run" "$source_dir" "${_sl_tools[@]}"
    fi
    echo ""

    # Security status
    echo "🔒 Security features installed:"
    if command -v pre-commit &> /dev/null && [ -f ".pre-commit-config.yaml" ]; then
        echo "   ✅ Pre-commit framework (gitleaks + detect-secrets + validators)"
        echo "   ✅ Comprehensive .gitignore (200+ patterns)"
        echo "   ✅ .gitallowed (false positive patterns)"
        echo "   ✅ Secret scanning on every commit"
        echo ""
        echo "   💡 Pre-commit commands:"
        echo "      pre-commit run --all-files    # Run all hooks manually"
        echo "      pre-commit autoupdate         # Update hook versions"
        echo "      git commit --no-verify        # Skip hooks (emergency only)"
    elif [ -f "$(git rev-parse --git-common-dir 2>/dev/null)/hooks/pre-commit" ]; then
        echo "   ✅ Git hooks (gitleaks + git-secrets)"
        echo "   ✅ Comprehensive .gitignore (200+ patterns)"
        echo "   ✅ .gitallowed (false positive patterns)"
        echo "   ✅ Secret scanning on every commit"
        echo ""
        echo "   💡 Upgrade to pre-commit framework:"
        echo "      pip install pre-commit"
        echo "      pre-commit install"
    else
        echo "   ⚠️  No hooks installed (not a git repository)"
    fi
    echo ""

    echo "🧪 Test git security:"
    echo "   echo 'password=secret123' > test.txt"
    echo "   git add test.txt"
    echo "   git commit -m 'test'  # Should be blocked!"
    echo "   rm test.txt"
    echo ""
    echo "🔒 Security best practices:"
    echo "   ✅ Never commit .env files (use direnv instead)"
    echo "   ✅ Never commit API keys (use AWS Secrets Manager)"
    echo "   ✅ Never commit passwords (use ~/.pgpass for PostgreSQL)"
    echo "   ✅ Run security audit periodically"
    echo "   ✅ Review all files before committing"
    echo ""
    echo "📚 Documentation:"
    echo "   - Security Guide:     .llm_settings/docs/SECURITY_GUIDE.md"
    echo "   - AI Tools Guide:     .llm_settings/docs/AI_TOOLS_CONFIGURATION_GUIDE.md"
    echo "   - Quick Reference:    .llm_settings/docs/CONFIGURATION_SUMMARY.md"
    echo ""
}

# Export function if script is sourced
if [[ "${BASH_SOURCE[0]}" != "${0}" ]]; then
    export -f llm-init
    export -f _llm_init_render_mcp
    export -f _llm_init_ensure_macuse
    export -f _llm_init_codex_has_mcp
    export -f _llm_init_check_twg
    export -f _llm_init_bounded
    export -f _llm_init_mcp_context
    export -f _llm_init_email_scope
    export -f _llm_init_check_sf
    export -f _llm_init_parse_tools
    export -f _llm_init_tool_enabled
    export -f _llm_init_any_tool_enabled
    export -f _llm_init_normalize_skill_name
    export -f _llm_init_deploy_shared_skills
    export -f _llm_init_gemini_dedupe_commands
    export -f _llm_init_agent_reference_paths
    export -f _llm_init_convert_agent
    export -f _llm_init_deploy_tool_agents
    export -f _llm_init_mcp_src_ok
    export -f _llm_init_emit_std_json
    export -f _llm_init_emit_merge_json
    export -f _llm_init_mcp_emit_agy
    export -f _llm_init_mcp_emit_cursor
    export -f _llm_init_mcp_emit_pi
    export -f _llm_init_mcp_emit_omp
    export -f _llm_init_mcp_emit_opencode
    export -f _llm_init_mcp_emit_crush
    export -f _llm_init_skill_dest_name
    export -f _llm_init_skill_map_load
    export -f _llm_init_skill_name_for
    export -f _llm_init_mcp_emit_grok
    export -f _llm_init_mcp_emit_tools
    export -f _llm_init_mcp_prune_unselected
    export -f _llm_init_render_testing_agents
    export -f _llm_init_testing_summary
    export -f _llm_init_gmail_accounts
    export -f _llm_init_render_gmail
    export -f _llm_init_gmail_global_hint
    export -f _llm_init_normalize_md
    export -f _llm_init_gemini_excluded
    export -f _llm_init_doctor_gemini
    export -f _llm_init_doctor_agy
    export -f _llm_init_doctor_graphify
    export -f _llm_init_graphify_setup
    export -f _llm_init_graphify_section
    export -f _llm_init_git_hooks_dir
    export -f _llm_init_graphify_post_merge
    export -f _llm_init_graphify_post_merge_block
    export -f _llm_init_graphify_evict_ignored
    export -f _llm_init_guard_git_hooks
    export -f _llm_init_guard_git_block
    export -f _llm_init_doctor_guards
    export -f _llm_init_shell_bootstrap
    export -f _llm_init_agy_user_setup
    export -f _llm_init_vim_setup
    export -f _llm_init_statusline_setup _llm_init_statusline_script _llm_init_statusline_json _llm_init_statusline_toml
    export -f _llm_init_vim_defaults
    export -f _llm_init_gemini_user_setup
    export -f _llm_init_mcp_canon
    export -f _llm_init_persona_tools
    export -f _llm_init_persona_mcp
    export -f _llm_init_persona_tenant
    export -f _llm_init_persona_forbids
    export -f _llm_init_persona_forbidden_paths
    export -f _llm_init_persona_detect
    export -f _llm_init_persona_resolve
    echo "✅ llm-init function loaded"
    echo "   Usage: llm-init [--dry-run] [--mcp <server>]... [--keep] [--skills <profile>] [--tools <list>] [target_directory]"
    echo "   MCP servers: github-labs | github-fluence | github-agentshroud | aws | xmind | safari |"
    echo "                home-assistant | devonthink | gmail | macuse | twg |"
    echo "                atlassian-fluence | atlassian-agentshroud | atlassian-labs |"
    echo "                all | fluence | personal"
    echo "   --keep: add to the existing MCP selection instead of replacing it"
    echo "   Run: llm-init --help for full usage"
fi

# If script is executed (not sourced), run the function
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    llm-init "$@"
fi
