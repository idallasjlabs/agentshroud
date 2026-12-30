#!/usr/bin/env bash
# require_impact_analysis.sh — PreToolUse hook (Bash)
#
# Opt-in per-repo gate: blocks `git push` and `gh pr create` unless a
# structurally-complete, branch-scoped impact-analysis artifact exists at
# .impact-analysis/<branch>.md.
#
# No-op (exit 0 immediately) in any repo lacking the opt-in marker file
# .impact-analysis-required at the repo root. That marker is managed
# centrally by llm-init.sh (PRODUCTION_GATE_REMOTES) — do not create or
# remove it by hand.
#
# Exit 0 = allow, Exit 2 = block.
#
# NO bypass env var, intentionally. Genuine emergencies require pushing
# from outside Claude Code, or the repo owner removing the opt-in marker.

set -euo pipefail

# shellcheck source=guard_lib.sh
. "$(dirname "$0")/guard_lib.sh" || { echo "BLOCKED: guard_lib.sh missing next to $0 (re-run llm-init)" >&2; exit 2; }

# Claude Code passes the tool call as JSON on stdin; CLAUDE_TOOL_INPUT is kept for manual
# runs and for git's own pre-push hook (git_guard.sh). Unreadable input blocks (LLMS-65).
guard_read_cmd
cmd="$GUARD_CMD"

# 2. Only care about push / PR-creation commands, anywhere in the command: compound
#    commands, env prefixes, git -C, bash -c, eval and xargs all count (LLMS-65).
is_push=0
is_pr_create=0
push_dir="${GUARD_CWD:-$PWD}"   # the folder the command runs in, not the session's (LLMS-80)
while IFS=$'\t' read -r dir sub _; do
    if [[ "$sub" == "push" ]]; then is_push=1; push_dir="$dir"; fi
done < <(guard_git_calls "$cmd")
while IFS= read -r seg; do
    [[ " $seg " =~ [[:space:]/]gh[[:space:]]+pr[[:space:]]+create([[:space:]]|$) ]] && is_pr_create=1
done < <(guard_segments "$cmd")
(( is_push || is_pr_create )) || exit 0

repo_root="$(guard_git "$push_dir" rev-parse --show-toplevel 2>/dev/null || true)"
[[ -n "$repo_root" ]] || repo_root="${GUARD_CWD:-$PWD}"
marker="${repo_root}/.impact-analysis-required"

# 1. Opt-in gate.
[[ -f "$marker" ]] || exit 0

# 2b. Gate mode for the i-code-reviewer impact section (report = warn, block = stop).
gate="${I_GATE:-report}"
case "$gate" in
    report|block) ;;
    *) echo "require_impact_analysis.sh: I_GATE must be 'report' or 'block' (got '$gate')" >&2; exit 2 ;;
esac

# 3. Resolve current branch.
branch="$(git -C "$repo_root" branch --show-current 2>/dev/null || echo "")"
# Detached HEAD, or on main (block_main_commits.sh already handles main
# pushes separately) — nothing this hook can meaningfully check.
[[ -n "$branch" && "$branch" != "main" ]] || exit 0

safe_branch="$(printf '%s' "$branch" | tr -c 'A-Za-z0-9._-' '-')"
artifact="${repo_root}/.impact-analysis/${safe_branch}.md"
rel_artifact=".impact-analysis/${safe_branch}.md"

fail() {
    echo "" >&2
    echo "BLOCKED by require_impact_analysis.sh:" >&2
    echo "" >&2
    echo "  $1" >&2
    echo "" >&2
    echo "  Run /i-pca in this session — this repo has opted in" >&2
    echo "  (.impact-analysis-required exists), so it will write" >&2
    echo "  ${rel_artifact} automatically." >&2
    echo "" >&2
    echo "  There is no bypass flag for this hook. Genuine emergencies" >&2
    echo "  require pushing from outside Claude Code, or the repo owner" >&2
    echo "  temporarily removing .impact-analysis-required." >&2
    echo "" >&2
    exit 2
}

# 4. Existence check.
[[ -f "$artifact" ]] || fail "No impact-analysis artifact found for branch '$branch'.
  Expected: ${rel_artifact}"

# 5. Binding/freshness check.
merge_base="$(git -C "$repo_root" merge-base main HEAD 2>/dev/null || echo "")"
if [[ -n "$merge_base" ]]; then
    if git -C "$repo_root" ls-files --error-unmatch "$rel_artifact" >/dev/null 2>&1; then
        touched="$(git -C "$repo_root" log --oneline "${merge_base}..HEAD" -- "$rel_artifact" 2>/dev/null)"
        [[ -n "$touched" ]] || fail "Artifact exists but was not added/updated in any commit on
  this branch since it diverged from main — looks stale or copy-pasted
  from another branch. Re-run /i-pca and commit the result."
    else
        merge_base_ts="$(git -C "$repo_root" log -1 --format=%ct "$merge_base" 2>/dev/null || echo 0)"
        artifact_mtime="$(stat -c %Y "$artifact" 2>/dev/null || stat -f %m "$artifact" 2>/dev/null || echo 0)"
        if (( artifact_mtime < merge_base_ts )); then
            fail "Artifact exists but predates this branch (older than the
  merge-base with main) — looks stale. Re-run /i-pca."
        fi
    fi
fi

# 6. Structural completeness check.
required_sections=(
    "## 1. Scope of Change"
    "## 2. What Changes and Why"
    "## 3. Scalability Gate"
    "## 4. Blast Radius"
    "## 5. Known Limits and Assumptions"
    "## 6. Alternatives Considered"
    "## 7. Open Questions"
    "## 8. Verification Plan"
    "## 9. Current Production Status Reviewed"
)
min_words=15

if grep -q '_TODO_FILL_IN_' "$artifact"; then
    fail "Artifact still contains unfilled _TODO_FILL_IN_ placeholder(s).
  Complete every section — do not leave boilerplate in place."
fi

missing=()
short=()
for heading in "${required_sections[@]}"; do
    if ! grep -qF "$heading" "$artifact"; then
        missing+=("$heading")
        continue
    fi
    body="$(awk -v h="$heading" '
        $0 == h { found=1; next }
        found && /^## / { exit }
        found { print }
    ' "$artifact")"
    wc_words=$(echo "$body" | wc -w | tr -d ' ')
    if (( wc_words < min_words )); then
        short+=("$heading (${wc_words} words, need ${min_words}+)")
    fi
done

if (( ${#missing[@]} > 0 || ${#short[@]} > 0 )); then
    detail="Artifact ${rel_artifact} is structurally incomplete:"
    for h in "${missing[@]:-}"; do [[ -n "$h" ]] && detail="$detail
  MISSING SECTION: $h"; done
    for s in "${short[@]:-}"; do [[ -n "$s" ]] && detail="$detail
  TOO SHORT: $s"; done
    fail "$detail"
fi

# 7. i-code-reviewer change-impact section (generated by scripts/testing/impact-map.sh).
#    I_GATE=report (default) warns and allows; I_GATE=block stops the push.
impact_heading="## 10. Change Impact Analysis (i-code-reviewer)"
impact_body="$(awk -v h="$impact_heading" '
    $0 == h { found=1; next }
    found && /^## / { exit }
    found { print }
' "$artifact")"
impact_words=$(echo "$impact_body" | wc -w | tr -d ' ')
if ! grep -qF "$impact_heading" "$artifact" || (( impact_words < min_words )); then
    if [[ "$gate" == "block" ]]; then
        fail "Artifact ${rel_artifact} lacks the i-code-reviewer impact section:
  '${impact_heading}' (${min_words}+ words).
  Generate it with: scripts/testing/impact-map.sh --base main"
    fi
    echo "WARNING (I_GATE=report): ${rel_artifact} has no '${impact_heading}' section." >&2
    echo "  Generate it with scripts/testing/impact-map.sh --base main (set I_GATE=block to enforce)." >&2
fi

exit 0
