---
source_file: "gateway/tests/test_progressive_trust_integration.py"
type: "code"
community: "test_soc_router_coverage.py"
location: "L270"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_soc_router_coveragepy
---

# TestToolACLComposition

## Connections
- [[.test_enforcer_without_trust_manager_unchanged()]] - `method` [EXTRACTED]
- [[.test_trust_deny_wins_over_acl()]] - `method` [EXTRACTED]
- [[.test_unknown_tool_falls_through_to_acl()]] - `method` [EXTRACTED]
- [[ProgressiveTrustConfig]] - `uses` [INFERRED]
- [[PromotionThreshold]] - `uses` [INFERRED]
- [[ToolACLEnforcer]] - `uses` [INFERRED]
- [[TrustConfig]] - `uses` [INFERRED]
- [[TrustLevel]] - `uses` [INFERRED]
- [[TrustLevel_1]] - `uses` [INFERRED]
- [[TrustManager_1]] - `uses` [INFERRED]
- [[ViolationType]] - `uses` [INFERRED]
- [[test_progressive_trust_integration.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_soc_router_coveragepy