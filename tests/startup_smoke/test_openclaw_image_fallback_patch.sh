#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# Functional test: docker/scripts/patch-openclaw-media-fallback.sh (SCRUM-851).
#
# OpenClaw 2026.12.21 adds every keyed cloud image provider (google, openai) as an
# automatic fallback after the configured image model fails, even when
# agents.defaults.mediaModels.image.fallbacks is an explicit []. The agent tool
# path passes autoProviderFallback:false; `openclaw infer image generate` passes
# nothing, and prepareCapabilityModelCandidates defaults that to "on" for every
# capability except video. The patch makes the default "auto-detect only when
# nothing is configured" — the behaviour the vendor documents.
#
# The fixture below is the vendor function verbatim (dist/runtime-shared-*.mjs,
# openclaw@2026.12.21, MIT) with its helpers stubbed, so the test runs the real
# selection logic before and after the patch.
#
# Asserts:
#   P1. the unpatched fixture DOES schedule an auto fallback with FLUX configured
#       and fallbacks:[] (proves the fixture reproduces the bug).
#   P2. after the patch: FLUX configured + fallbacks:[] → no auto fallback.
#   P3. after the patch: nothing configured → auto-detection still runs.
#   P4. after the patch: video behaviour unchanged; explicit autoProviderFallback
#       true still wins.
#   P5. idempotent: a second run leaves the file byte-identical.
#   P6. fail-loud: no anchor in the package → non-zero exit.
#   P7. fail-loud: a changed (drifted) autoProviderFallback default → non-zero exit.
#   P8. the OpenClaw Dockerfile copies and runs the patch after installing OpenClaw.
#
# Run: bash tests/startup_smoke/test_openclaw_image_fallback_patch.sh
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PATCH="$REPO/docker/scripts/patch-openclaw-media-fallback.sh"
DOCKERFILE="$REPO/docker/bots/openclaw/Dockerfile"
WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT

fail=0
check() {
    if [[ "$2" == "true" ]]; then echo "  OK : $1"; else echo "  FAIL: $1" >&2; fail=1; fi
}

if [[ ! -f "$PATCH" ]]; then
    echo "  FAIL: $PATCH does not exist" >&2
    exit 1
fi

# --- fixture: a fake global OpenClaw package with the vendor function --------
make_pkg() {
    local root="$1"
    mkdir -p "$root/dist"
    cat > "$root/dist/runtime-shared-fixture.mjs" <<'EOF'
const normalizeOptionalString=(v)=>typeof v===`string`&&v.trim()?v.trim():void 0;
const resolveAgentModelPrimaryValue=(m)=>typeof m===`string`?m:m?.primary;
const resolveAgentModelFallbackValues=(m)=>typeof m===`object`&&m?.fallbacks?m.fallbacks:[];
const resolveCapabilityModelRefForProviders=(e)=>e.parseModelRef(e.raw);
function prepareCapabilityModelCandidates(e){const t=[];const n=/* @__PURE__ */ new Set;let r;const getProviders=()=>{r??=e.listProviders?.(e.cfg)??[];return r};const resolveCandidate=(t,n)=>{const r=normalizeOptionalString(t);if(!r)return null;if(!n)return e.parseModelRef(t);return resolveCapabilityModelRefForProviders({raw:r,requireUniqueProvider:e.capability===`video`,providers:getProviders(),parseModelRef:e.parseModelRef})};const add=(r,i)=>{const a=resolveCandidate(r,i);if(!a){const t=normalizeOptionalString(r);if(e.capability===`video`&&t)throw new Error(`Unknown configured model: ${t}. Use a provider/model reference or a model listed by a provider.`);return}const o=`${a.provider}/${a.model}`;if(n.has(o))return;n.add(o);t.push(a)};const i=resolveCandidate(e.modelOverride,true);if(i)return{candidates:[i],add};if(normalizeOptionalString(e.modelOverride))throw new Error(`Unknown model override: ${e.modelOverride}. Use a provider/model reference or a model listed by a provider.`);const a=resolveAgentModelPrimaryValue(e.modelConfig);const o=resolveAgentModelFallbackValues(e.modelConfig);const s=e.capability===`video`;const c=s||e.autoProviderFallback!==false;add(a,c);for(const e of o)add(e,c);return{candidates:t,add,fallbackParams:(e.autoProviderFallback??(!s||t.length===0))&&e.listProviders?{cfg:e.cfg,agentDir:e.agentDir,listProviders:()=>getProviders()}:void 0}}
export{prepareCapabilityModelCandidates as p};
EOF
}

# Prints "auto" when an auto fallback is scheduled, "none" otherwise.
probe() {
    local file="$1" capability="$2" model_config="$3" auto="${4:-undefined}"
    node --input-type=module -e "
const { p } = await import(process.argv[1]);
const parseModelRef = (raw) => { const [provider, ...rest] = raw.split('/'); return rest.length ? { provider, model: rest.join('/') } : null; };
const r = p({ cfg: {}, capability: process.argv[2], modelConfig: JSON.parse(process.argv[3]),
  autoProviderFallback: process.argv[4] === 'undefined' ? undefined : process.argv[4] === 'true',
  parseModelRef, listProviders: () => [{ id: 'google', defaultModel: 'gemini-nano-banana-2.1' }] });
console.log(r.fallbackParams ? 'auto' : 'none');
" "$file" "$capability" "$model_config" "$auto"
}

FLUX='{"primary":"litellm/flux1-schnell","timeoutMs":420000,"fallbacks":[]}'

echo "P1: fixture reproduces the bug before the patch"
make_pkg "$WORKDIR/pkg"
F="$WORKDIR/pkg/dist/runtime-shared-fixture.mjs"
check "unpatched image + FLUX + fallbacks:[] schedules auto fallback" \
    "$([[ "$(probe "$F" image "$FLUX")" == auto ]] && echo true || echo false)"

echo "P2-P4: patched behaviour"
if OPENCLAW_ROOT="$WORKDIR/pkg" sh "$PATCH" > "$WORKDIR/run1.log" 2>&1; then
    check "patch exits 0" true
else
    check "patch exits 0 ($(tr '\n' ' ' < "$WORKDIR/run1.log"))" false
fi
check "image + FLUX + fallbacks:[] → no auto fallback" \
    "$([[ "$(probe "$F" image "$FLUX")" == none ]] && echo true || echo false)"
check "music + configured model → no auto fallback" \
    "$([[ "$(probe "$F" music '{"primary":"litellm/x"}')" == none ]] && echo true || echo false)"
check "image + nothing configured → auto-detection kept" \
    "$([[ "$(probe "$F" image '{}')" == auto ]] && echo true || echo false)"
check "video + nothing configured → auto-detection kept" \
    "$([[ "$(probe "$F" video '{}')" == auto ]] && echo true || echo false)"
check "video + configured model → no auto fallback (unchanged)" \
    "$([[ "$(probe "$F" video '{"primary":"litellm/x"}')" == none ]] && echo true || echo false)"
check "explicit autoProviderFallback:true still wins" \
    "$([[ "$(probe "$F" image "$FLUX" true)" == auto ]] && echo true || echo false)"
check "patched file carries the marker" \
    "$(grep -q AGENTSHROUD_MEDIA_FALLBACK_PATCHED "$F" && echo true || echo false)"

echo "P5: idempotent"
cp "$F" "$WORKDIR/after1.mjs"
OPENCLAW_ROOT="$WORKDIR/pkg" sh "$PATCH" > "$WORKDIR/run2.log" 2>&1 || true
check "second run leaves the file byte-identical" \
    "$(cmp -s "$F" "$WORKDIR/after1.mjs" && echo true || echo false)"

echo "P6: fail-loud when the anchor is missing"
mkdir -p "$WORKDIR/empty/dist"
echo 'export const x = 1;' > "$WORKDIR/empty/dist/other.mjs"
if OPENCLAW_ROOT="$WORKDIR/empty" sh "$PATCH" > "$WORKDIR/run3.log" 2>&1; then
    check "missing anchor exits non-zero" false
else
    check "missing anchor exits non-zero" true
fi

echo "P7: fail-loud when the vendor default drifted"
make_pkg "$WORKDIR/drift"
sed -i.bak 's/autoProviderFallback??(!s||t.length===0)/autoProviderFallback??(!s||t.length<2)/' \
    "$WORKDIR/drift/dist/runtime-shared-fixture.mjs"
if OPENCLAW_ROOT="$WORKDIR/drift" sh "$PATCH" > "$WORKDIR/run4.log" 2>&1; then
    check "drifted default exits non-zero" false
else
    check "drifted default exits non-zero" true
fi

echo "P8: Dockerfile wiring"
# shellcheck disable=SC2016  # literal ${OPENCLAW_VERSION} as written in the Dockerfile
install_line="$(grep -n 'openclaw@\${OPENCLAW_VERSION}' "$DOCKERFILE" | head -1 | cut -d: -f1 || true)"
run_line="$(grep -n '^RUN sh /usr/local/bin/patch-openclaw-media-fallback.sh' "$DOCKERFILE" | head -1 | cut -d: -f1 || true)"
check "Dockerfile copies the patch script" \
    "$(grep -q '^COPY docker/scripts/patch-openclaw-media-fallback.sh /usr/local/bin/patch-openclaw-media-fallback.sh' "$DOCKERFILE" && echo true || echo false)"
check "Dockerfile runs the patch after installing OpenClaw" \
    "$([[ -n "$install_line" && -n "$run_line" && "$run_line" -gt "$install_line" ]] && echo true || echo false)"

if [[ "$fail" -ne 0 ]]; then
    echo "FAIL: openclaw image-fallback patch test" >&2
    exit 1
fi
echo "PASS: openclaw image-fallback patch test"
