---
source_file: "gateway/tests/test_soc_edge.py"
type: "code"
community: "ToolResultSanitizer"
location: "L606"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/ToolResultSanitizer
---

# TestEdgeEnroll

## Connections
- [[.test_confirm_required()_1]] - `method` [EXTRACTED]
- [[.test_disabled_edge_is_503()_1]] - `method` [EXTRACTED]
- [[.test_killed_vendor_cannot_enroll()]] - `method` [EXTRACTED]
- [[.test_owner_only()]] - `method` [EXTRACTED]
- [[.test_returns_working_code_once_and_never_logs_it()]] - `method` [EXTRACTED]
- [[.test_ttl_capped_at_900()]] - `method` [EXTRACTED]
- [[.test_vendor_must_exist_and_be_enabled()]] - `method` [EXTRACTED]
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

#graphify/code #graphify/INFERRED #community/ToolResultSanitizer