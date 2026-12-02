---
source_file: "gateway/soc/services.py"
type: "code"
community: "Community 15"
location: "L215"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_15
---

# ServiceManager

## Connections
- [[.__init__()_129]] - `method` [EXTRACTED]
- [[._describe_service()]] - `method` [EXTRACTED]
- [[._get_engine()]] - `method` [EXTRACTED]
- [[._logs_via_socket()]] - `method` [EXTRACTED]
- [[.get_logs()_1]] - `method` [EXTRACTED]
- [[.get_service()]] - `method` [EXTRACTED]
- [[.list_services()]] - `method` [EXTRACTED]
- [[.mgr_with_engine()]] - `calls` [EXTRACTED]
- [[.restart_service()_1]] - `method` [EXTRACTED]
- [[.start_service()]] - `method` [EXTRACTED]
- [[.stop_service()_1]] - `method` [EXTRACTED]
- [[.test_all_actions_false_without_engine()]] - `calls` [EXTRACTED]
- [[.test_bytes_payload_is_decoded()]] - `calls` [EXTRACTED]
- [[.test_empty_info_means_container_not_found()]] - `calls` [EXTRACTED]
- [[.test_engine_error_falls_back_to_socket()]] - `calls` [EXTRACTED]
- [[.test_engine_failure_falls_back_to_socket_data()]] - `calls` [EXTRACTED]
- [[.test_engine_failure_falls_back_to_socket_then_unknown()]] - `calls` [EXTRACTED]
- [[.test_exception_returns_empty()]] - `calls` [EXTRACTED]
- [[.test_full_running_descriptor()]] - `calls` [EXTRACTED]
- [[.test_get_logs_no_engine_returns_empty()]] - `calls` [EXTRACTED]
- [[.test_injected_engine_returned()]] - `calls` [EXTRACTED]
- [[.test_instantiate_without_engine()]] - `calls` [EXTRACTED]
- [[.test_internal_probe_failure_keeps_container_descriptors()]] - `calls` [EXTRACTED]
- [[.test_internal_services_status_mapping()]] - `calls` [EXTRACTED]
- [[.test_malformed_sections_fall_back_to_defaults()]] - `calls` [EXTRACTED]
- [[.test_no_engine_no_socket()]] - `calls` [EXTRACTED]
- [[.test_non_200_returns_empty()]] - `calls` [EXTRACTED]
- [[.test_parse_exception_returns_unknown()]] - `calls` [EXTRACTED]
- [[.test_parses_multiplexed_frames()]] - `calls` [EXTRACTED]
- [[.test_resolution_failure_returns_none()]] - `calls` [EXTRACTED]
- [[.test_resolved_from_runtime_module()]] - `calls` [EXTRACTED]
- [[.test_restart_success_and_failure()]] - `calls` [EXTRACTED]
- [[.test_socket_fallback_empty_lines()]] - `calls` [EXTRACTED]
- [[.test_start_success_and_failure()]] - `calls` [EXTRACTED]
- [[.test_stop_success_and_failure()]] - `calls` [EXTRACTED]
- [[.test_tail_limit_applied()]] - `calls` [EXTRACTED]
- [[.test_unparseable_started_at_yields_no_uptime()]] - `calls` [EXTRACTED]
- [[.test_update_engine_without_pull_support()]] - `calls` [EXTRACTED]
- [[.test_update_pull_failure_still_restarts()]] - `calls` [EXTRACTED]
- [[.test_update_pull_then_restart()]] - `calls` [EXTRACTED]
- [[.test_update_restart_failure_returns_false()]] - `calls` [EXTRACTED]
- [[.test_zero_started_at_skips_uptime()]] - `calls` [EXTRACTED]
- [[.update_service()]] - `method` [EXTRACTED]
- [[HealthStatus]] - `uses` [INFERRED]
- [[ServiceDescriptor]] - `uses` [INFERRED]
- [[ServiceStatus]] - `uses` [INFERRED]
- [[TestDescribeService]] - `uses` [INFERRED]
- [[TestGetEngine_1]] - `uses` [INFERRED]
- [[TestGetLogs]] - `uses` [INFERRED]
- [[TestLifecycleActions]] - `uses` [INFERRED]
- [[TestListServices]] - `uses` [INFERRED]
- [[TestLogsViaSocket]] - `uses` [INFERRED]
- [[TestServiceManagerGetLogs]] - `uses` [INFERRED]
- [[TestServiceManagerImport]] - `uses` [INFERRED]
- [[Thin wrapper around the container engine that produces ServiceDescriptors.]] - `rationale_for` [EXTRACTED]
- [[_local_agent_health()]] - `calls` [EXTRACTED]
- [[get_health()]] - `uses` [INFERRED]
- [[get_service_logs()]] - `uses` [INFERRED]
- [[list_services()]] - `uses` [INFERRED]
- [[restart_service()]] - `uses` [INFERRED]
- [[services.py]] - `contains` [EXTRACTED]
- [[socrouter.py]] - `imports` [EXTRACTED]
- [[start_service()]] - `uses` [INFERRED]
- [[stop_service()]] - `uses` [INFERRED]
- [[test_soc_services.py]] - `imports` [EXTRACTED]
- [[test_soc_services_coverage.py]] - `imports` [EXTRACTED]
- [[update_service()]] - `uses` [INFERRED]
- [[upgrade_hermes()]] - `uses` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/Community_15