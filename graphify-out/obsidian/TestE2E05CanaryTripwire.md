---
source_file: "gateway/tests/test_e2e_watchtower.py"
type: "code"
community: "test_voice_stt_model_ab.py"
location: "L197"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_voice_stt_model_abpy
---

# TestE2E05CanaryTripwire

## Connections
- [[.test_canary_token_triggers_block()]] - `method` [EXTRACTED]
- [[.test_clean_response_not_blocked()]] - `method` [EXTRACTED]
- [[AuditChain]] - `uses` [INFERRED]
- [[CanaryTripwire]] - `uses` [INFERRED]
- [[ContextGuard]] - `uses` [INFERRED]
- [[E2E-05 Canary tokens in responses trigger full block.]] - `rationale_for` [EXTRACTED]
- [[EncodingDetector]] - `uses` [INFERRED]
- [[PIIConfig]] - `uses` [INFERRED]
- [[PIISanitizer]] - `uses` [INFERRED]
- [[PipelineAction]] - `uses` [INFERRED]
- [[PromptGuard]] - `uses` [INFERRED]
- [[SecurityPipeline]] - `uses` [INFERRED]
- [[TrustConfig]] - `uses` [INFERRED]
- [[TrustManager_1]] - `uses` [INFERRED]
- [[test_e2e_watchtower.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_voice_stt_model_abpy