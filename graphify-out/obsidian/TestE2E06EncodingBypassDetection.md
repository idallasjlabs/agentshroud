---
source_file: "gateway/tests/test_e2e_watchtower.py"
type: "code"
community: "AgentShroud Security Architecture"
location: "L227"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/AgentShroud_Security_Architecture
---

# TestE2E06EncodingBypassDetection

## Connections
- [[.test_base64_content_decoded()]] - `method` [EXTRACTED]
- [[.test_encoding_detector_is_wired()]] - `method` [EXTRACTED]
- [[AuditChain]] - `uses` [INFERRED]
- [[CanaryTripwire]] - `uses` [INFERRED]
- [[ContextGuard]] - `uses` [INFERRED]
- [[E2E-06 Base64 and Unicode encoding bypasses are decoded and processed.]] - `rationale_for` [EXTRACTED]
- [[EncodingDetector]] - `uses` [INFERRED]
- [[PIIConfig]] - `uses` [INFERRED]
- [[PIISanitizer]] - `uses` [INFERRED]
- [[PipelineAction]] - `uses` [INFERRED]
- [[PromptGuard]] - `uses` [INFERRED]
- [[SecurityPipeline]] - `uses` [INFERRED]
- [[TrustConfig]] - `uses` [INFERRED]
- [[TrustManager_1]] - `uses` [INFERRED]
- [[test_e2e_watchtower.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/AgentShroud_Security_Architecture