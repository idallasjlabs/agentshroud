#!/usr/bin/env bash
set -euo pipefail

# Only run if Python files were modified in the last tool call.
# Work from the repo root: `git diff --name-only` prints root-relative paths.
root="$(git rev-parse --show-toplevel 2>/dev/null || true)"
[[ -n "$root" ]] || exit 0
cd "$root"

# Added/copied/modified/renamed only: a deleted file cannot be formatted.
changed_files="$(git diff --name-only --diff-filter=ACMR HEAD 2>/dev/null || true)"

py_files=$(echo "$changed_files" | grep -E '\.py$' || true)
if [[ -n "$py_files" ]]; then
  echo "🧹 Running Python formatters (ruff + black)..."

  if command -v ruff >/dev/null 2>&1; then
    echo "$py_files" | xargs ruff check --fix --force-exclude || true
  fi

  # The repo's black settings (line-length 100, py39) live in
  # gateway/pyproject.toml only. Plain `black` found them for files under
  # gateway/ but fell back to 88 columns everywhere else (scripts/), re-wrapping
  # untouched lines on every edit (2026-12-29, SCRUM-800/842). Always pass it.
  if command -v black >/dev/null 2>&1; then
    black_cfg=()
    [[ -f gateway/pyproject.toml ]] && black_cfg=(--config gateway/pyproject.toml)
    # ${a[@]+...}: bash 3.2 (macOS /bin/bash) treats an empty array as unset under -u.
    echo "$py_files" | xargs black ${black_cfg[@]+"${black_cfg[@]}"} || true
  fi
fi
