---
type: community
members: 51
---

# ServiceManager

**Members:** 51 nodes

## Members
- [[dot-_get_engine()]] - code - gateway/soc/services.py
- [[dot-_logs_via_socket()]] - code - gateway/soc/services.py
- [[dot-get_logs()_1]] - code - gateway/soc/services.py
- [[dot-restart_service()_1]] - code - gateway/soc/services.py
- [[dot-start_service()]] - code - gateway/soc/services.py
- [[dot-stop_service()_1]] - code - gateway/soc/services.py
- [[dot-test_all_actions_false_without_engine()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_bytes_payload_is_decoded()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_empty_info_means_container_not_found()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_engine_error_falls_back_to_socket()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_engine_failure_falls_back_to_socket_data()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_engine_failure_falls_back_to_socket_then_unknown()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_full_running_descriptor()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_import()_1]] - code - gateway/tests/test_soc_services.py
- [[dot-test_injected_engine_returned()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_instantiate_without_engine()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_internal_probe_failure_keeps_container_descriptors()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_internal_services_status_mapping()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_malformed_sections_fall_back_to_defaults()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_no_engine_no_socket()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_parse_exception_returns_unknown()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_resolution_failure_returns_none()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_resolved_from_runtime_module()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_restart_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_socket_fallback_empty_lines()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_start_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_stop_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_unparseable_started_at_yields_no_uptime()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_update_engine_without_pull_support()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_update_pull_failure_still_restarts()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_update_pull_then_restart()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_update_restart_failure_returns_false()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_zero_started_at_skips_uptime()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-update_service()]] - code - gateway/soc/services.py
- [[Pull the latest image then restart the container.]] - rationale - gateway/soc/services.py
- [[Read container logs via Docker Unix socket — fallback when engine unavailable.…]] - rationale - gateway/soc/services.py
- [[Return the container engine from app_state if not injected.]] - rationale - gateway/soc/services.py
- [[ServiceManager]] - code - gateway/soc/services.py
- [[TestDescribeService]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestGetEngine_1]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestGetLogs]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestLifecycleActions]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestListServices]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestServiceManagerImport]] - code - gateway/tests/test_soc_services.py
- [[Thin wrapper around the container engine that produces ServiceDescriptors.]] - rationale - gateway/soc/services.py
- [[Verify ServiceManager can be imported without a running container engine.]] - rationale - gateway/tests/test_soc_services.py
- [[_boom()_23]] - code - gateway/tests/test_soc_services_coverage.py
- [[_boom()_24]] - code - gateway/tests/test_soc_services_coverage.py
- [[_fake_socket_logs()]] - code - gateway/tests/test_soc_services_coverage.py
- [[_full_inspect_info()]] - code - gateway/tests/test_soc_services_coverage.py
- [[connect()_2]] - code - gateway/soc/services.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ServiceManager
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_test_soc_services_coverage.py]]
- 10 edges to [[_COMMUNITY_socrouter.py]]
- 9 edges to [[_COMMUNITY_socmodels.py]]
- 8 edges to [[_COMMUNITY_services.py]]
- 5 edges to [[_COMMUNITY__patch_http_connection]]
- 3 edges to [[_COMMUNITY_TestServiceManagerGetLogs]]
- 1 edge to [[_COMMUNITY_patch]]

## Top bridge nodes
- [[ServiceManager]] - degree 68, connects to 6 communities
- [[TestDescribeService]] - degree 12, connects to 2 communities
- [[dot-_get_engine()]] - degree 11, connects to 2 communities
- [[TestListServices]] - degree 6, connects to 2 communities
- [[TestLifecycleActions]] - degree 10, connects to 1 community
