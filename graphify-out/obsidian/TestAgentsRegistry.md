---
source_file: "gateway/tests/test_soc_edge.py"
type: "code"
community: "ToolResultSanitizer"
location: "L152"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ToolResultSanitizer
---

# TestAgentsRegistry

## Connections
- [[.test_agent_ids_are_unique()]] - `method` [EXTRACTED]
- [[.test_bad_mode_rejected()]] - `method` [EXTRACTED]
- [[.test_derived_hosted_local()]] - `method` [EXTRACTED]
- [[.test_derived_hosted_when_no_local_bots()]] - `method` [EXTRACTED]
- [[.test_edge_disabled_local_only_derived()]] - `method` [EXTRACTED]
- [[.test_edge_rows_carry_connection_and_support()]] - `method` [EXTRACTED]
- [[.test_explicit_mode_filters_rows()]] - `method` [EXTRACTED]
- [[.test_health_timeout_reads_unknown()]] - `method` [EXTRACTED]
- [[.test_hosted_rows_listed_from_disk_when_edge_disabled()]] - `method` [EXTRACTED]
- [[.test_local_health_from_service_manager()]] - `method` [EXTRACTED]
- [[.test_no_lockdown_module_reads_unknown()]] - `method` [EXTRACTED]
- [[.test_rbac_denial_is_403()]] - `method` [EXTRACTED]
- [[.test_requires_read_system()]] - `method` [EXTRACTED]
- [[.test_suspended_client_marks_vendor_suspended()]] - `method` [EXTRACTED]
- [[.test_unhooked_hosted_agents_never_ok()]] - `method` [EXTRACTED]
- [[.test_unreadable_profiles_with_edge_off_list_no_vendor_rows()]] - `method` [EXTRACTED]
- [[.test_vendor_rows_carry_edge_counters()]] - `method` [EXTRACTED]
- [[.test_vendor_status_values_are_honest()]] - `method` [EXTRACTED]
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