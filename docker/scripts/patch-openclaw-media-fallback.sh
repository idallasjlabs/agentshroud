#!/bin/sh
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# patch-openclaw-media-fallback.sh — stop OpenClaw auto-adding cloud media providers
# after the configured model fails (SCRUM-851, owner local-only image directive
# 2026-12-25).
#
# ROOT CAUSE (openclaw@2026.12.21, dist/runtime-shared-*.mjs,
# prepareCapabilityModelCandidates):
#   fallbackParams:(e.autoProviderFallback??(!s||t.length===0))&&e.listProviders?...
# s is "capability is video", t the configured primary+fallbacks. When the caller
# does not pass autoProviderFallback, every non-video capability (image, music)
# auto-adds every provider whose key is configured — google and openai here,
# seeded by init-openclaw-config.sh — even with mediaModels.image.fallbacks: [].
# The image_generate agent tool passes autoProviderFallback:false when a model is
# configured; `openclaw infer image generate` passes nothing. Prod 2026-12-27: FLUX
# 500 → google/gemini-nano-banana-2.1 (429) → openai/gpt-image-2 (succeeded).
#
# FIX: default becomes (t.length===0): auto-detect only when nothing is configured,
# which is what docs/tools/image-generation.md ("Provider selection order", step 4)
# documents. Video behaviour is unchanged; an explicit autoProviderFallback wins.
# No config setting exists for this: the only switch is plugins.entries.<id>.enabled,
# which would also remove those plugins' speech, transcription and embedding roles.
#
# Fail-loud: exits non-zero when the anchor is missing, ambiguous, or drifted, so a
# vendor change fails the image build (and scripts/check-vendor-compat.sh) instead of
# silently shipping the cloud fallback again.
#
# OPENCLAW_ROOT overrides the package location (tests).

set -e

OPENCLAW_ROOT="${OPENCLAW_ROOT:-$(npm root -g)/openclaw}"

if [ ! -d "$OPENCLAW_ROOT/dist" ]; then
    echo "ERROR: $OPENCLAW_ROOT/dist not found — cannot patch the media auto-fallback (SCRUM-851)." >&2
    exit 1
fi

node - "$OPENCLAW_ROOT/dist" <<'EOF'
const fs = require('fs');
const path = require('path');

const dist = process.argv[2];
const MARKER = 'AGENTSHROUD_MEDIA_FALLBACK_PATCHED';
// Minified identifiers are captured, not hard-coded, so a rename alone does not
// break the build; any other change to the expression does.
const ANCHOR = /fallbackParams:\(([A-Za-z_$][\w$]*)\.autoProviderFallback\?\?\(!([A-Za-z_$][\w$]*)\|\|([A-Za-z_$][\w$]*)\.length===0\)\)/g;

const files = [];
const walk = (dir) => {
  for (const ent of fs.readdirSync(dir, { withFileTypes: true })) {
    const p = path.join(dir, ent.name);
    if (ent.isDirectory()) walk(p);
    else if (/\.(mjs|js)$/.test(ent.name)) files.push(p);
  }
};
walk(dist);

let patched = 0;
let already = 0;
const drifted = [];
for (const file of files) {
  const src = fs.readFileSync(file, 'utf8');
  if (!src.includes('autoProviderFallback??')) continue;
  if (src.includes(MARKER)) { already += 1; continue; }
  const matches = src.match(ANCHOR) || [];
  if (matches.length !== 1) { drifted.push(`${file} (${matches.length} anchor matches)`); continue; }
  const out = src.replace(ANCHOR, (_m, e, _s, t) =>
    `fallbackParams:(${e}.autoProviderFallback??(${t}.length===0/*${MARKER}*/))`);
  fs.writeFileSync(file, out);
  patched += 1;
  console.log(`[patch-openclaw-media-fallback] patched ${file}`);
}

if (drifted.length) {
  console.error('ERROR: OpenClaw media auto-fallback default changed shape; re-check SCRUM-851 against:');
  for (const d of drifted) console.error('  ' + d);
  process.exit(1);
}
if (patched + already === 0) {
  console.error('ERROR: no OpenClaw file holds the media auto-fallback default (autoProviderFallback??).');
  console.error('Vendor layout changed; update docker/scripts/patch-openclaw-media-fallback.sh (SCRUM-851).');
  process.exit(1);
}
if (patched === 0) console.log('[patch-openclaw-media-fallback] already patched');
EOF
