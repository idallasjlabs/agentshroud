---
source_file: "gateway/tests/test_a2a_trust_scoring.py"
type: "code"
community: "ProgressiveTrustConfig"
location: "L1"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ProgressiveTrustConfig
---

# test_a2a_trust_scoring.py

## Connections
- [[A2APolicyConfig]] - `imports` [EXTRACTED]
- [[A2APolicyEngine]] - `imports` [EXTRACTED]
- [[A2AProxy]] - `imports` [EXTRACTED]
- [[ProgressiveTrustConfig]] - `imports` [EXTRACTED]
- [[SCRUM-129 Phase 4 — A2A trust-scoring wiring. Reuses TrustManager as-is…]] - `rationale_for` [EXTRACTED]
- [[TrustManager]] - `imports` [EXTRACTED]
- [[ViolationType]] - `imports` [EXTRACTED]
- [[_StubForwarder_1]] - `contains` [EXTRACTED]
- [[_jsonrpc()_1]] - `contains` [EXTRACTED]
- [[a2a_policy.py]] - `imports_from` [EXTRACTED]
- [[a2a_proxy.py]] - `imports_from` [EXTRACTED]
- [[progressive_trust_config.py]] - `imports_from` [EXTRACTED]
- [[test_a2a_ssrf_callback_is_a_severe_violation_by_default()]] - `contains` [EXTRACTED]
- [[test_a2a_ssrf_callback_penalty_matches_malicious_intent_tier()]] - `contains` [EXTRACTED]
- [[test_a2a_task_ownership_violation_has_a_configured_penalty_heavier_than_generic_policy()]] - `contains` [EXTRACTED]
- [[test_a2a_violation_types_exist()]] - `contains` [EXTRACTED]
- [[test_generic_denial_does_not_record_a2a_specific_violation_types()]] - `contains` [EXTRACTED]
- [[test_proxy_without_trust_manager_does_not_raise()]] - `contains` [EXTRACTED]
- [[test_ssrf_callback_rejection_triggers_severe_demotion()]] - `contains` [EXTRACTED]
- [[test_task_ownership_violation_records_a2a_violation_type()]] - `contains` [EXTRACTED]
- [[trust_manager()_5]] - `contains` [EXTRACTED]
- [[trust_manager.py]] - `imports_from` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/ProgressiveTrustConfig
