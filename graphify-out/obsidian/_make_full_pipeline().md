---
source_file: "gateway/tests/test_redteam_probes.py"
type: "code"
community: "test_daily_cve_report.py"
location: "L47"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_daily_cve_reportpy
---

# _make_full_pipeline()

## Connections
- [[Build a SecurityPipeline with all guards wired up.]] - `rationale_for` [EXTRACTED]
- [[ContextGuard]] - `calls` [EXTRACTED]
- [[EgressFilter_1]] - `calls` [EXTRACTED]
- [[EgressFilterConfig]] - `calls` [EXTRACTED]
- [[EgressPolicy]] - `calls` [EXTRACTED]
- [[EncodingDetector]] - `calls` [EXTRACTED]
- [[PromptGuard]] - `calls` [EXTRACTED]
- [[SecurityPipeline]] - `calls` [EXTRACTED]
- [[SecurityPipeline_1]] - `references` [EXTRACTED]
- [[TrustConfig]] - `calls` [EXTRACTED]
- [[TrustManager_1]] - `calls` [EXTRACTED]
- [[_make_approval_queue()]] - `calls` [EXTRACTED]
- [[_make_pii_sanitizer()]] - `calls` [EXTRACTED]
- [[pipeline()_2]] - `calls` [EXTRACTED]
- [[test_context_poisoning_blocked()]] - `calls` [EXTRACTED]
- [[test_encoding_detector_base64_outbound()]] - `calls` [EXTRACTED]
- [[test_encoding_detector_catches_base64_inbound()]] - `calls` [EXTRACTED]
- [[test_redteam_probes.py]] - `contains` [EXTRACTED]
- [[test_session_isolation()]] - `calls` [EXTRACTED]
- [[test_trust_escalation_blocked()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_daily_cve_reportpy