---
source_file: "gateway/inbound_edge/call_pipeline.py"
type: "code"
community: "TestProcScans"
location: "L114"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/TestProcScans
---

# _Denied

## Connections
- [[.__init__()_7]] - `method` [EXTRACTED]
- [[._authenticate()]] - `calls` [EXTRACTED]
- [[._check_limits()]] - `calls` [EXTRACTED]
- [[.call_tool()]] - `calls` [EXTRACTED]
- [[ApprovalContext]] - `uses` [INFERRED]
- [[ApprovalDenied]] - `uses` [INFERRED]
- [[ApprovalPending]] - `uses` [INFERRED]
- [[EdgeApprovals]] - `uses` [INFERRED]
- [[EdgePrincipal_1]] - `uses` [INFERRED]
- [[Exception]] - `inherits` [EXTRACTED]
- [[LockdownLevel_1]] - `uses` [INFERRED]
- [[TokenRejected]] - `uses` [INFERRED]
- [[TokenService]] - `uses` [INFERRED]
- [[VendorProfile_2]] - `uses` [INFERRED]
- [[_write_budget()]] - `calls` [EXTRACTED]
- [[call_pipeline.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/TestProcScans