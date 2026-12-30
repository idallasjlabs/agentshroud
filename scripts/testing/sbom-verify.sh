#!/usr/bin/env bash
# shellcheck disable=SC2034,SC1091
# sbom-verify.sh — SBOM, signature/provenance and license checks (i-release-gate gate)
# Contract and env: see lib.sh (--json, I_GATE=report|block, I_REPO, exit 0/1/2).
set -o pipefail
. "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
T_NAME="sbom-verify"; T_SUMMARY="SBOM, signature/provenance and license checks (i-release-gate gate)"
T_OPTIONS="Environment: I_SBOM=<file>; I_SBOM_SIG + I_COSIGN_KEY for signature; I_DENY_LICENSES (default 'AGPL-3.0 GPL-3.0')."
t_parse "" "$@"; t_init
sbom="${I_SBOM:-}"
if [ -z "$sbom" ]; then
    sbom="$(git ls-files 'sbom*.json' '*.cdx.json' '*.spdx.json' 'bom.json' 2>/dev/null | head -1)"
    [ -n "$sbom" ] || sbom="$(ls sbom*.json *.cdx.json *.spdx.json bom.json 2>/dev/null | head -1)"
fi
if [ -z "$sbom" ] || [ ! -f "$sbom" ]; then
    t_skip sbom "no SBOM found (set I_SBOM, or generate one with syft/cdxgen)"
else
    # Count CycloneDX components or SPDX packages; an SBOM listing nothing proves nothing.
    n="$(python3 -c 'import json,sys
try: d=json.load(open(sys.argv[1]))
except Exception: print(-1); sys.exit()
c=d.get("components", d.get("packages")) if isinstance(d,dict) else None
print(len(c) if isinstance(c,list) else -1)' "$sbom" 2>/dev/null || echo -1)"
    if [ "${n:--1}" -gt 0 ] 2>/dev/null; then
        t_record sbom-valid pass "$sbom lists $n components/packages"
    elif [ "$n" = "0" ]; then
        t_record sbom-valid fail "$sbom lists 0 components/packages"
    else
        t_record sbom-valid fail "$sbom is not a CycloneDX/SPDX document"
    fi
    deny="${I_DENY_LICENSES:-AGPL-3.0 GPL-3.0}"; bad=""
    for l in $deny; do /usr/bin/grep -q "\"$l" "$sbom" && bad="$bad $l"; done
    [ -z "$bad" ] && t_record license-check pass "no denied licenses ($deny)" || t_record license-check fail "denied licenses present:$bad"
    if [ -n "${I_SBOM_SIG:-}" ] && [ -n "${I_COSIGN_KEY:-}" ]; then
        if t_have cosign signature; then t_run signature "cosign verify-blob --key $I_COSIGN_KEY --signature $I_SBOM_SIG $sbom"; fi
    else
        t_skip signature "set I_SBOM_SIG and I_COSIGN_KEY to verify the signature"
    fi
    if [ -n "$(git ls-files '*.intoto.jsonl' 2>/dev/null | head -1)" ]; then t_record provenance pass "in-toto attestation present"; else t_skip provenance "no *.intoto.jsonl provenance attestation"; fi
fi
t_finish
