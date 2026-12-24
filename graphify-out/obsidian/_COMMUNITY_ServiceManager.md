---
type: community
members: 56
---

# ServiceManager

**Members:** 56 nodes

## Members
- [[dot-__init__()_22]] - code - gateway/soc/services.py
- [[dot-_describe_service()]] - code - gateway/soc/services.py
- [[dot-_get_engine()]] - code - gateway/soc/services.py
- [[dot-_logs_via_socket()]] - code - gateway/soc/services.py
- [[dot-get_logs()]] - code - gateway/soc/services.py
- [[dot-get_service()]] - code - gateway/soc/services.py
- [[dot-list_services()]] - code - gateway/soc/services.py
- [[dot-restart_service()]] - code - gateway/soc/services.py
- [[dot-start_service()]] - code - gateway/soc/services.py
- [[dot-stop_service()]] - code - gateway/soc/services.py
- [[dot-test_all_actions_false_without_engine()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_empty_info_means_container_not_found()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_engine_failure_falls_back_to_socket_data()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_engine_failure_falls_back_to_socket_then_unknown()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_full_running_descriptor()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_import()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_injected_engine_returned()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_instantiate_without_engine()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_internal_probe_failure_keeps_container_descriptors()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_internal_services_status_mapping()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_malformed_sections_fall_back_to_defaults()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_parse_exception_returns_unknown()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_resolution_failure_returns_none()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_resolved_from_runtime_module()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_restart_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_start_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_stop_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_unparseable_started_at_yields_no_uptime()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_update_engine_without_pull_support()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_update_pull_failure_still_restarts()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_update_pull_then_restart()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_update_restart_failure_returns_false()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_zero_started_at_skips_uptime()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-update_service()]] - code - gateway/soc/services.py
- [[Any_13]] - code
- [[Pull the latest image then restart the container.]] - rationale - gateway/soc/services.py
- [[Query Docker daemon directly via Unix socket — no CLI needed.]] - rationale - gateway/soc/services.py
- [[Read container logs via Docker Unix socket — fallback when engine unavailable.…]] - rationale - gateway/soc/services.py
- [[Return ServiceDescriptor for each known container plus internal gateway…]] - rationale - gateway/soc/services.py
- [[Return the container engine from app_state if not injected.]] - rationale - gateway/soc/services.py
- [[Return the gateway's own container plus each configured bot's real container…]] - rationale - gateway/soc/services.py
- [[ServiceManager]] - code - gateway/soc/services.py
- [[TestDescribeService]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestGetEngine]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestLifecycleActions]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestListServices]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestServiceManagerImport]] - code - gateway/tests/test_soc_services.py
- [[Thin wrapper around the container engine that produces ServiceDescriptors.]] - rationale - gateway/soc/services.py
- [[Verify ServiceManager can be imported without a running container engine.]] - rationale - gateway/tests/test_soc_services.py
- [[_boom()_1]] - code - gateway/tests/test_soc_services_coverage.py
- [[_boom()_2]] - code - gateway/tests/test_soc_services_coverage.py
- [[_full_inspect_info()]] - code - gateway/tests/test_soc_services_coverage.py
- [[_inspect_via_socket()]] - code - gateway/soc/services.py
- [[_known_services()]] - code - gateway/soc/services.py
- [[connect()]] - code - gateway/soc/services.py
- [[connect()_1]] - code - gateway/soc/services.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ServiceManager
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_socmodels.py]]
- 11 edges to [[_COMMUNITY_test_soc_services_coverage.py]]
- 10 edges to [[_COMMUNITY_socrouter.py]]
- 5 edges to [[_COMMUNITY__patch_http_connection]]
- 3 edges to [[_COMMUNITY_TestServiceManagerGetLogs]]
- 1 edge to [[_COMMUNITY_ingest_apiconfig.py]]
- 1 edge to [[_COMMUNITY_patch]]
- 1 edge to [[_COMMUNITY_TestKnownServices]]

## Top bridge nodes
- [[ServiceManager]] - degree 68, connects to 5 communities
- [[TestDescribeService]] - degree 12, connects to 2 communities
- [[TestListServices]] - degree 6, connects to 2 communities
- [[_known_services()]] - degree 4, connects to 2 communities
- [[dot-_get_engine()]] - degree 11, connects to 1 community
