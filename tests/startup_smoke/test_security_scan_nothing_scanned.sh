#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# SCRUM-880 (code review REL-S-001): scripts/security-scan.sh must never print
# "All security scans passed" when nothing was scanned (CLAUDE.md 0.0). Cases:
# trivy missing, trivy erroring, a corrupt or empty trivy report, a report that
# does not name the scanned image, and a missing or corrupt semgrep report.
# Runs the real script against stub tools on a minimal PATH in a temp dir: no
# docker, no network, no real scanner, nothing outside the temp dir.
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
SCAN="$REPO_ROOT/scripts/security-scan.sh"

PASS=0; FAIL=0
ok()  { echo "  PASS: $*"; PASS=$((PASS + 1)); }
bad() { echo "  FAIL: $*"; FAIL=$((FAIL + 1)); }

T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
BASE="$T/base"; mkdir -p "$BASE"
# Only the generic tools the script needs; no trivy/semgrep/syft/cosign/oscap.
for t in bash env python3 date mkdir ls cat dirname basename rm grep sed tr; do
  p="$(command -v "$t" 2>/dev/null)" && ln -s "$p" "$BASE/$t"
done
# docker always "not running", so the SOC push at the end never touches a real daemon.
printf '#!/bin/sh\nexit 1\n' > "$BASE/docker"; chmod +x "$BASE/docker"

GOOD_SEMGREP='#!/bin/sh
# stub semgrep: write an empty, valid results file to --output
out=""; while [ $# -gt 0 ]; do [ "$1" = "--output" ] && out="$2"; shift; done
printf "{\"results\": [], \"errors\": []}" > "$out"; exit 0'

# trivy stub writing a valid report that names the scanned image, 0 CRITICAL
GOOD_TRIVY='#!/bin/sh
out=""; img=""; while [ $# -gt 0 ]; do case "$1" in --output) out="$2"; shift;; -*) ;; *) img="$1";; esac; shift; done
printf "{\"ArtifactName\": \"%s\", \"Results\": [{\"Target\": \"%s (debian 13)\", \"Vulnerabilities\": []}]}" "$img" "$img" > "$out"; exit 0'

run_case() {  # $1 = name; trivy stub body in $2 (empty = no trivy); semgrep stub body in $3
  local d="$T/$1"; mkdir -p "$d/bin" "$d/work"
  if [ -n "$2" ]; then printf '%s\n' "$2" > "$d/bin/trivy"; chmod +x "$d/bin/trivy"; fi
  if [ -n "$3" ]; then printf '%s\n' "$3" > "$d/bin/semgrep"; chmod +x "$d/bin/semgrep"; fi
  ( cd "$d/work" && PATH="$d/bin:$BASE" HOME="$d" REPORTS_DIR="$d/reports" \
      COSIGN_SKIP=1 OPENSCAP_SKIP=1 bash "$SCAN" ) > "$d/out" 2>&1
  echo $? > "$d/rc"
}
rc()  { cat "$T/$1/rc"; }
out() { cat "$T/$1/out"; }
claims_pass() { grep -q "All security scans passed" "$T/$1/out"; }

echo "== baseline: real scans, clean reports =="
run_case good "$GOOD_TRIVY" "$GOOD_SEMGREP"
[ "$(rc good)" = 0 ] && claims_pass good && ok "clean scan of both images passes" || bad "clean case: rc=$(rc good) $(out good | tail -3)"

echo "== trivy missing =="
run_case no_trivy "" "$GOOD_SEMGREP"
[ "$(rc no_trivy)" != 0 ] && ok "exit $(rc no_trivy) without trivy" || bad "trivy missing still exits 0"
claims_pass no_trivy && bad "trivy missing still prints 'All security scans passed'" || ok "no PASS claim without trivy"

echo "== trivy errors (no report) =="
run_case trivy_err '#!/bin/sh
echo "FATAL: image not found" >&2; exit 1' "$GOOD_SEMGREP"
[ "$(rc trivy_err)" != 0 ] && ok "exit $(rc trivy_err) when trivy fails" || bad "trivy error still exits 0"
claims_pass trivy_err && bad "trivy error still claims PASS" || ok "no PASS claim when trivy fails"

echo "== trivy writes a corrupt report and exits 0 =="
run_case trivy_corrupt '#!/bin/sh
out=""; while [ $# -gt 0 ]; do [ "$1" = "--output" ] && out="$2"; shift; done
printf "{not json" > "$out"; exit 0' "$GOOD_SEMGREP"
[ "$(rc trivy_corrupt)" != 0 ] && ok "exit $(rc trivy_corrupt) on a corrupt report" || bad "corrupt trivy report counted as 0 CRITICAL"

echo "== trivy report names a different image =="
run_case trivy_wrong '#!/bin/sh
out=""; while [ $# -gt 0 ]; do [ "$1" = "--output" ] && out="$2"; shift; done
printf "{\"ArtifactName\": \"some-other:tag\", \"Results\": []}" > "$out"; exit 0' "$GOOD_SEMGREP"
[ "$(rc trivy_wrong)" != 0 ] && ok "exit $(rc trivy_wrong) when the report is not for the scanned image" || bad "report for another image accepted"

echo "== trivy finds a CRITICAL (existing behaviour kept) =="
run_case trivy_crit '#!/bin/sh
out=""; img=""; while [ $# -gt 0 ]; do case "$1" in --output) out="$2"; shift;; -*) ;; *) img="$1";; esac; shift; done
printf "{\"ArtifactName\": \"%s\", \"Results\": [{\"Vulnerabilities\": [{\"Severity\": \"CRITICAL\"}]}]}" "$img" > "$out"; exit 0' "$GOOD_SEMGREP"
[ "$(rc trivy_crit)" != 0 ] && ok "CRITICAL still fails" || bad "CRITICAL no longer fails"

echo "== semgrep writes no report =="
run_case semgrep_noreport "$GOOD_TRIVY" '#!/bin/sh
exit 2'
[ "$(rc semgrep_noreport)" != 0 ] && ok "exit $(rc semgrep_noreport) when semgrep leaves no report" || bad "missing semgrep report still passes"

echo "== semgrep writes a corrupt report =="
run_case semgrep_corrupt "$GOOD_TRIVY" '#!/bin/sh
out=""; while [ $# -gt 0 ]; do [ "$1" = "--output" ] && out="$2"; shift; done
printf "garbage" > "$out"; exit 0'
[ "$(rc semgrep_corrupt)" != 0 ] && ok "exit $(rc semgrep_corrupt) on a corrupt semgrep report" || bad "corrupt semgrep report counted as 0 findings"

echo
echo "passed=$PASS failed=$FAIL"
if [ "$FAIL" -ne 0 ]; then echo "FAIL: security-scan nothing-scanned test"; exit 1; fi
echo "PASS: security-scan nothing-scanned test"
