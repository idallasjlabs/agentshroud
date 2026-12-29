---
source_file: "gateway/tests/test_soc_edge.py"
type: "code"
community: "ToolResultSanitizer"
location: "L464"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ToolResultSanitizer
---

# TestEdgeKill

## Connections
- [[.test_bad_scope_422()]] - `method` [EXTRACTED]
- [[.test_confirm_required()]] - `method` [EXTRACTED]
- [[.test_disabled_edge_is_503()]] - `method` [EXTRACTED]
- [[.test_kill_client_must_exist()]] - `method` [EXTRACTED]
- [[.test_kill_jti_must_be_issued()]] - `method` [EXTRACTED]
- [[.test_kill_unknown_vendor_404()]] - `method` [EXTRACTED]
- [[.test_kill_vendor_writes_store_and_audits()]] - `method` [EXTRACTED]
- [[.test_kill_write_that_did_not_land_is_500()]] - `method` [EXTRACTED]
- [[.test_requires_manage_and_owner()]] - `method` [EXTRACTED]
- [[.test_unkill_owner_only()]] - `method` [EXTRACTED]
- [[.test_unkill_removes_and_noop_is_404()]] - `method` [EXTRACTED]
- [[.test_unkill_write_that_did_not_land_is_500()]] - `method` [EXTRACTED]
- [[Action_1]] - `uses` [INFERRED]
- [[EdgeService]] - `uses` [INFERRED]
- [[EventBus]] - `uses` [INFERRED]
- [[LockdownLevel_1]] - `uses` [INFERRED]
- [[ProgressiveLockdown]] - `uses` [INFERRED]
- [[Resource_1]] - `uses` [INFERRED]
- [[Role_1]] - `uses` [INFERRED]
- [[SOCWebSocketHandler]] - `uses` [INFERRED]
- [[VendorStats]] - `uses` [INFERRED]
- [[test_soc_edge.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/ToolResultSanitizer