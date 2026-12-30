#!/bin/bash
# clean-env-keep-local.sh
# Stop tracking .env files in git but KEEP them on disk. Optionally rewrite
# history, in a fresh mirror clone only, never in your working clone.
#
# Usage (from the repo root):
#   clean-env-keep-local.sh --check             list tracked env files and those in history; change nothing
#   clean-env-keep-local.sh                     untrack them (git rm --cached) and add .gitignore patterns;
#                                               the files stay on disk; nothing is committed
#   clean-env-keep-local.sh --rewrite-history   additionally strip them from history, in a NEW mirror
#                                               clone next to this repo; asks first, at a terminal only
#
# LLMS-65 (LS-001, LS-002):
#   - The pattern matches real env files (.env, .env.local, .env-prod, dir/.env…) and leaves
#     example files alone (.env.example, .env.sample, .env.template, .env.dist).
#   - The history rewrite never runs on the working clone and never deletes a file from disk.
#     It runs only in a fresh mirror clone, only with a typed confirmation at an interactive
#     terminal (never unattended, never under a PM order), and never installs anything.
#     Pushing the rewritten mirror is left to you.

set -euo pipefail

ENV_RE='(^|/)\.env([.-][^/]*)?$'
EXAMPLE_RE='\.(example|sample|template|dist)$'

env_files() { grep -E "$ENV_RE" | grep -vE "$EXAMPLE_RE" || true; }

MODE=clean
case "${1:-}" in
    "") ;;
    --check) MODE=check ;;
    --rewrite-history) MODE=rewrite ;;
    -h|--help) sed -n '2,20p' "$0"; exit 0 ;;
    *) echo "❌ Unknown option: $1 (use --check, --rewrite-history or no option)" >&2; exit 2 ;;
esac

echo "🧹 Clean .env Files from Git (Keep Locally)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if ! git rev-parse --git-dir >/dev/null 2>&1; then
    echo "❌ Error: Not a git repository" >&2
    exit 1
fi
cd "$(git rev-parse --show-toplevel)"

REPO_NAME=$(basename "$(pwd)")
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "main")
echo "📂 Repository: $REPO_NAME"
echo "🌿 Branch: $CURRENT_BRANCH"
echo ""

echo "🔍 Env files currently tracked by git (example files excluded):"
TRACKED_ENV_FILES=$(git ls-files | env_files)
if [ -z "$TRACKED_ENV_FILES" ]; then
    echo "   none"
else
    printf '%s\n' "$TRACKED_ENV_FILES" | sed 's/^/      /'
fi
echo ""

echo "🔍 Env files anywhere in history (example files excluded):"
HISTORY_ENV_FILES=$(git log --all --pretty=format: --name-only | env_files | sort -u)
if [ -z "$HISTORY_ENV_FILES" ]; then
    echo "   none"
else
    printf '%s\n' "$HISTORY_ENV_FILES" | sed 's/^/      /'
fi
echo ""

if [ "$MODE" = check ]; then
    if [ -z "$TRACKED_ENV_FILES" ] && [ -z "$HISTORY_ENV_FILES" ]; then
        echo "✅ No env files tracked or in history"
    else
        echo "⚠️  Env files found (see above). Nothing was changed (--check)."
    fi
    exit 0
fi

if [ -z "$TRACKED_ENV_FILES" ] && { [ "$MODE" = clean ] || [ -z "$HISTORY_ENV_FILES" ]; }; then
    echo "✅ No env files to untrack - you're all set!"
    [ -z "$HISTORY_ENV_FILES" ] || echo "   History still holds some: run with --rewrite-history to clean a mirror clone."
    exit 0
fi

# ── Untrack (working clone; files stay on disk) ──────────────────────────────
if [ -n "$TRACKED_ENV_FILES" ]; then
    echo "📋 What will happen in this clone:"
    echo "   1. Stop tracking the files above (git rm --cached): they stay on disk"
    echo "   2. Add env patterns to .gitignore (example files stay allowed)"
    echo "   Nothing is committed; you review and commit on a branch."
    echo ""
    echo "Type 'yes' to continue: "
    read -r CONFIRM || CONFIRM=""
    if [[ ! "$CONFIRM" =~ ^[Yy][Ee][Ss]$ ]]; then
        echo "❌ Cancelled"
        exit 0
    fi
    while IFS= read -r file; do
        [ -n "$file" ] || continue
        echo "   Untracking: $file"
        git rm --cached --quiet -- "$file"
    done <<< "$TRACKED_ENV_FILES"
    touch .gitignore
    if ! grep -q '^\.env$' .gitignore; then
        cat >> .gitignore << 'GITIGNORE'

# Environment files (added by clean-env-keep-local.sh)
.env
.env.*
.env-*
**/.env
**/.env.*
**/.env-*
!.env.example
!**/.env.example
!.env.sample
!.env.template
GITIGNORE
        echo "✅ Added env patterns to .gitignore"
    else
        echo "✅ .gitignore already has env patterns"
    fi
    git add .gitignore
    echo ""
    missing=0
    while IFS= read -r file; do
        [ -n "$file" ] || continue
        if [ -f "$file" ]; then echo "   ✅ $file still on disk"; else echo "   ❌ $file is missing from disk"; missing=1; fi
    done <<< "$TRACKED_ENV_FILES"
    [ "$missing" -eq 0 ] || { echo "❌ A file is missing from disk; stopping before any further step." >&2; exit 1; }
    echo ""
    echo "✅ Untracked and staged. Review with 'git status', then commit on a branch and open a pull request."
    echo ""
fi

[ "$MODE" = rewrite ] || exit 0

# ── History rewrite: fresh mirror clone only, typed confirmation at a terminal ──
if [ -z "$HISTORY_ENV_FILES" ]; then
    echo "✅ No env files in history: no rewrite needed"
    exit 0
fi
if [ ! -t 0 ] || [ ! -t 1 ]; then
    echo "❌ The history rewrite needs an interactive terminal and a typed confirmation." >&2
    echo "   It never runs unattended (scripts, scheduled jobs, AI sessions, PM orders)." >&2
    exit 3
fi
if ! command -v git-filter-repo >/dev/null 2>&1; then
    echo "❌ git-filter-repo is not installed. Install it yourself (Nix / Home Manager), then re-run." >&2
    exit 1
fi
MIRROR="$(cd .. && pwd)/${REPO_NAME}-rewrite-$(date +%Y%m%d-%H%M%S).git"
echo "📋 History rewrite plan:"
echo "   - A NEW mirror clone is made at: $MIRROR"
echo "   - The files listed under 'in history' are removed from every commit IN THAT MIRROR ONLY"
echo "   - This working clone and the files on disk are not touched"
echo "   - Nothing is pushed: you review the mirror and push it yourself"
echo ""
echo "Type exactly 'REWRITE ${REPO_NAME}' to continue: "
read -r CONFIRM || CONFIRM=""
if [ "$CONFIRM" != "REWRITE ${REPO_NAME}" ]; then
    echo "❌ Cancelled (confirmation did not match)"
    exit 0
fi
git clone --quiet --mirror "$(pwd)" "$MIRROR"
PATHS_FILE="$(mktemp "${TMPDIR:-/tmp}/clean-env-paths.XXXXXX")"
printf '%s\n' "$HISTORY_ENV_FILES" > "$PATHS_FILE"
( cd "$MIRROR" && git filter-repo --paths-from-file "$PATHS_FILE" --invert-paths --force )
rm -f "$PATHS_FILE"
echo ""
echo "✅ Rewritten mirror: $MIRROR"
echo ""
echo "📋 Next steps (yours):"
echo "   1. Check it:   git -C '$MIRROR' log --all --name-only --pretty=format: | grep -E '(^|/)\\.env' || echo clean"
echo "   2. Rotate every secret those files held: rewriting history does not un-leak them."
echo "   3. Push it:    git -C '$MIRROR' push --force --mirror <remote-url>   (branch protection may refuse)"
echo "   4. Re-clone everywhere; delete old clones and this mirror when done."
