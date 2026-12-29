---
type: community
members: 55
---

# EgressFilterConfig

**Members:** 55 nodes

## Members
- [[.__init__()_143]] - code - gateway/soc/services.py
- [[._describe_service()]] - code - gateway/soc/services.py
- [[._get_engine()]] - code - gateway/soc/services.py
- [[.get_service()]] - code - gateway/soc/services.py
- [[.list_services()]] - code - gateway/soc/services.py
- [[.mgr_with_engine()]] - code - gateway/tests/test_soc_services.py
- [[.restart_service()_1]] - code - gateway/soc/services.py
- [[.start_service()]] - code - gateway/soc/services.py
- [[.stop_service()_1]] - code - gateway/soc/services.py
- [[.test_get_logs_module_filter_case_insensitive()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_module_filter_empty_returns_all()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_module_filter_excludes_non_matching()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_module_filter_keeps_matching_lines()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_no_engine_returns_empty()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_no_filter_returns_tail()]] - code - gateway/tests/test_soc_services.py
- [[.test_import()]] - code - gateway/tests/test_soc_services.py
- [[.test_instantiate_without_engine()]] - code - gateway/tests/test_soc_services.py
- [[.test_running_service()]] - code - gateway/tests/test_soc_services.py
- [[.test_standby_service()]] - code - gateway/tests/test_soc_services.py
- [[.test_stopped_service()]] - code - gateway/tests/test_soc_services.py
- [[.test_unhealthy_service()]] - code - gateway/tests/test_soc_services.py
- [[.update_service()]] - code - gateway/soc/services.py
- [[Any_74]] - code - gateway/soc/services.py
- [[HealthStatus]] - code - gateway/soc/models.py
- [[HealthStatus_1]] - code - gateway/soc/services.py
- [[Pull the latest image then restart the container.]] - rationale - gateway/soc/services.py
- [[Query Docker daemon directly via Unix socket — no CLI needed.]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for clamd (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for fluent-bit (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for openscap (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for wazuh-agentd (CC-01).]] - rationale - gateway/soc/services.py
- [[Return ServiceDescriptor for each known container plus internal gateway services]] - rationale - gateway/soc/services.py
- [[Return the container engine from app_state if not injected.]] - rationale - gateway/soc/services.py
- [[Return the gateway's own container plus each configured bot's real     container]] - rationale - gateway/soc/services.py
- [[STANDBY = binary installed but cannot run in this environment; should be healthy]] - rationale - gateway/tests/test_soc_services.py
- [[ServiceDescriptor]] - code - gateway/soc/models.py
- [[ServiceDescriptor_1]] - code - gateway/soc/services.py
- [[ServiceStatus]] - code - gateway/soc/models.py
- [[ServiceStatus_1]] - code - gateway/soc/services.py
- [[TestServiceDescriptorDefaults]] - code - gateway/tests/test_soc_services.py
- [[TestServiceManagerGetLogs]] - code - gateway/tests/test_soc_services.py
- [[TestServiceManagerImport]] - code - gateway/tests/test_soc_services.py
- [[Unit tests for ServiceManager.get_logs — including module_filter behaviour.]] - rationale - gateway/tests/test_soc_services.py
- [[Validate ServiceDescriptor model defaults — no real container calls.]] - rationale - gateway/tests/test_soc_services.py
- [[Verify ServiceManager can be imported without a running container engine.]] - rationale - gateway/tests/test_soc_services.py
- [[_check_clamd()]] - code - gateway/soc/services.py
- [[_check_fluent_bit()]] - code - gateway/soc/services.py
- [[_check_openscap()]] - code - gateway/soc/services.py
- [[_check_wazuh_agent()]] - code - gateway/soc/services.py
- [[_engine_health_to_health()]] - code - gateway/soc/services.py
- [[_engine_status_to_service_status()]] - code - gateway/soc/services.py
- [[_inspect_via_socket()]] - code - gateway/soc/services.py
- [[_known_services()]] - code - gateway/soc/services.py
- [[services.py]] - code - gateway/soc/services.py
- [[test_soc_services.py]] - code - gateway/tests/test_soc_services.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EgressFilterConfig
SORT file.name ASC
```

## Connections to other communities
- 22 edges to [[_COMMUNITY_ingest_apimain.py]]
- 9 edges to [[_COMMUNITY_🟢 INFO (nice to have)]]
- 4 edges to [[_COMMUNITY_ConsentFramework]]
- 4 edges to [[_COMMUNITY_load_config()]]
- 2 edges to [[_COMMUNITY_FetchOutcome]]
- 2 edges to [[_COMMUNITY_GSDE&G Skills Reference Guide]]
- 1 edge to [[_COMMUNITY_PermissionLevel]]

## Top bridge nodes
- [[ServiceStatus]] - degree 13, connects to 5 communities
- [[HealthStatus]] - degree 12, connects to 4 communities
- [[ServiceDescriptor]] - degree 19, connects to 3 communities
- [[services.py]] - degree 14, connects to 3 communities
- [[._get_engine()]] - degree 11, connects to 2 communities