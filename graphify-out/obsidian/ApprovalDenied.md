---
source_file: "gateway/inbound_edge/approvals.py"
type: "code"
community: "Community 0"
location: "L58"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_0
---

# ApprovalDenied

## Connections
- [[.redeem()]] - `calls` [EXTRACTED]
- [[EdgeCallPipeline]] - `uses` [INFERRED]
- [[Exception_11]] - `inherits` [EXTRACTED]
- [[TestIdempotency]] - `uses` [INFERRED]
- [[TestNoApprovalNoExecution]] - `uses` [INFERRED]
- [[TestTicketBinding]] - `uses` [INFERRED]
- [[The ticket cannot authorise this call. ``str(exc)`` is safe to return.]] - `rationale_for` [EXTRACTED]
- [[approvals.py]] - `contains` [EXTRACTED]
- [[call_pipeline.py]] - `imports` [EXTRACTED]
- [[test_edge_approvals.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_0