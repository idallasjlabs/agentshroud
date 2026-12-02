---
source_file: "gateway/inbound_edge/edge_jwt.py"
type: "code"
community: "Community 3"
location: "L64"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_3
---

# EdgePrincipal

## Connections
- [[._alert()]] - `references` [EXTRACTED]
- [[._authenticate()]] - `references` [EXTRACTED]
- [[._check_limits()]] - `references` [EXTRACTED]
- [[._record()_1]] - `references` [EXTRACTED]
- [[._strike()]] - `references` [EXTRACTED]
- [[.principal_id()]] - `method` [EXTRACTED]
- [[.verify_access()]] - `calls` [EXTRACTED]
- [[ApprovalContext]] - `uses` [INFERRED]
- [[CallContext]] - `uses` [INFERRED]
- [[EdgeCallPipeline]] - `uses` [INFERRED]
- [[_principal()]] - `calls` [EXTRACTED]
- [[approvals.py]] - `imports` [EXTRACTED]
- [[call_pipeline.py]] - `imports` [EXTRACTED]
- [[edge_jwt.py]] - `contains` [EXTRACTED]
- [[test_edge_approvals.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_3