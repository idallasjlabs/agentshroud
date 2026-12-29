---
source_file: "gateway/tests/test_voice_gateway.py"
type: "code"
community: "apply-patches.js"
location: "L1987"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/apply-patchesjs
---

# test_resample_antialias_attenuates_above_nyquist()

## Connections
- [[Kaiser-windowed sinc anti-aliasing filter suppresses content above the output]] - `rationale_for` [EXTRACTED]
- [[_resample_s16le_mono()]] - `calls` [EXTRACTED]
- [[test_voice_gateway.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/apply-patchesjs