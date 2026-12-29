---
source_file: "gateway/tests/test_e2e_watchtower.py"
type: "rationale"
community: "test_voice_stt_model_ab.py"
location: "L392"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_voice_stt_model_abpy
---

# Pipeline must BLOCK (not pass through) when EnhancedToolResultSanitizer crashes

## Connections
- [[test_pipeline_fails_closed_on_enhanced_sanitizer_error()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_voice_stt_model_abpy