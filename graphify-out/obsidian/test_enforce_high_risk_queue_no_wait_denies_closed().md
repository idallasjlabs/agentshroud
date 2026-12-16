---
source_file: "gateway/tests/test_mcp_policy.py"
type: "code"
community: "MCPPolicyEngine"
location: "L344"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/MCPPolicyEngine
---

# test_enforce_high_risk_queue_no_wait_denies_closed()

## Connections
- [[Fail-closed if the queue returns requires_wait=False for a call the engine…]] - `rationale_for` [EXTRACTED]
- [[MCPPolicyAction]] - `uses` [INFERRED]
- [[MCPPolicyEngine]] - `calls` [EXTRACTED]
- [[_FakeApprovalQueue]] - `calls` [EXTRACTED]
- [[_base_config()_1]] - `calls` [EXTRACTED]
- [[test_mcp_policy.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/MCPPolicyEngine
