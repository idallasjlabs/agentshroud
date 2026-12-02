---
source_file: "gateway/tests/test_pipeline_unit.py"
type: "code"
community: "Community 1241"
location: "L651"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_1241
---

# TestPromptGuardToolResultTrustGate

## Connections
- [[._blocking_prompt_guard()]] - `method` [EXTRACTED]
- [[._passthrough_pii()_1]] - `method` [EXTRACTED]
- [[.test_full_trust_tool_result_injection_audited_not_blocked()]] - `method` [EXTRACTED]
- [[.test_standard_trust_tool_result_injection_is_blocked()]] - `method` [EXTRACTED]
- [[.test_untrusted_tool_result_injection_is_blocked()]] - `method` [EXTRACTED]
- [[ScanResult_1]] - `uses` [INFERRED]
- [[SecurityPipeline]] - `uses` [INFERRED]
- [[Step 1.76 PromptGuard tool-result scan must respect user_trust_level.…]] - `rationale_for` [EXTRACTED]
- [[ThreatAction]] - `uses` [INFERRED]
- [[test_pipeline_unit.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_1241