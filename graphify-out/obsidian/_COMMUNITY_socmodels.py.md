---
type: community
members: 66
---

# soc/models.py

**Members:** 66 nodes

## Members
- [[dot-test_approved_status()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_confirmation_required()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_construction()_1]] - code - gateway/tests/test_soc_models.py
- [[dot-test_construction()_2]] - code - gateway/tests/test_soc_models.py
- [[dot-test_defaults()_2]] - code - gateway/tests/test_soc_models.py
- [[dot-test_destructive_requires_confirmation()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_error_model()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_pending_status_default()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_permission_denied_error()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_red_risk_high_threat()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_running_service()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_standby_service()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_stopped_service()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_unhealthy_service()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_with_resource_usage()]] - code - gateway/tests/test_soc_models.py
- [[AuditLogEntry]] - code - gateway/soc/models.py
- [[BaseModel_14]] - code
- [[ContributorRecord]] - code - gateway/soc/models.py
- [[EgressRequest_1]] - code - gateway/soc/models.py
- [[EgressStatus]] - code - gateway/soc/models.py
- [[Enum_41]] - code
- [[HealthStatus]] - code - gateway/soc/models.py
- [[Platform]] - code - gateway/soc/models.py
- [[ResourceUsage_1]] - code - gateway/soc/models.py
- [[Return 'running', 'stopped', or 'not_installed' for clamd (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for fluent-bit (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for openscap (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for wazuh-agentd (CC-01).]] - rationale - gateway/soc/services.py
- [[RiskLevel_6]] - code - gateway/soc/models.py
- [[SCLConfirmationRequired]] - code - gateway/soc/models.py
- [[SCLError]] - code - gateway/soc/models.py
- [[SCLInterface]] - code - gateway/soc/models.py
- [[SOC Contributor Manager — wraps RBACConfig + TeamsConfig → ContributorRecord.]] - rationale - gateway/soc/contributors.py
- [[SOC Service Manager — wraps container runtime engine to produce…]] - rationale - gateway/soc/services.py
- [[SOC unified data models. SecurityEvent, EgressRequest, ServiceDescriptor,…]] - rationale - gateway/soc/models.py
- [[STANDBY = binary installed but cannot run in this environment; should be…]] - rationale - gateway/tests/test_soc_services.py
- [[ServiceDescriptor]] - code - gateway/soc/models.py
- [[ServiceStatus]] - code - gateway/soc/models.py
- [[TestConfirmationModel]] - code - gateway/tests/test_soc_egress.py
- [[TestContributorRecord]] - code - gateway/tests/test_soc_models.py
- [[TestEgressRequest]] - code - gateway/tests/test_soc_models.py
- [[TestEgressRequestModel]] - code - gateway/tests/test_soc_egress.py
- [[TestSCLError]] - code - gateway/tests/test_soc_models.py
- [[TestServiceDescriptor]] - code - gateway/tests/test_soc_models.py
- [[TestServiceDescriptorDefaults]] - code - gateway/tests/test_soc_services.py
- [[Tests for SOC egress endpoints — model-level and confirmation model validation.]] - rationale - gateway/tests/test_soc_egress.py
- [[Tests for gatewaysocmodels.py — SCL data models.]] - rationale - gateway/tests/test_soc_models.py
- [[Tests for gatewaysocservices.py — ServiceManager unit tests.]] - rationale - gateway/tests/test_soc_services.py
- [[UserRole]] - code - gateway/soc/models.py
- [[Validate ServiceDescriptor model defaults — no real container calls.]] - rationale - gateway/tests/test_soc_services.py
- [[_check_clamd()]] - code - gateway/soc/services.py
- [[_check_fluent_bit()]] - code - gateway/soc/services.py
- [[_check_openscap()]] - code - gateway/soc/services.py
- [[_check_wazuh_agent()]] - code - gateway/soc/services.py
- [[_engine_health_to_health()]] - code - gateway/soc/services.py
- [[_engine_status_to_service_status()]] - code - gateway/soc/services.py
- [[_new_uuid()]] - code - gateway/soc/models.py
- [[_now_iso()]] - code - gateway/soc/models.py
- [[_role_enum()]] - code - gateway/soc/contributors.py
- [[contributors.py]] - code - gateway/soc/contributors.py
- [[services.py]] - code - gateway/soc/services.py
- [[socmodels.py]] - code - gateway/soc/models.py
- [[str_24]] - code
- [[test_soc_egress.py]] - code - gateway/tests/test_soc_egress.py
- [[test_soc_models.py]] - code - gateway/tests/test_soc_models.py
- [[test_soc_services.py]] - code - gateway/tests/test_soc_services.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/soc/modelspy
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_ServiceManager]]
- 10 edges to [[_COMMUNITY__coerce_to_ws_event]]
- 10 edges to [[_COMMUNITY_socrouter.py]]
- 9 edges to [[_COMMUNITY_ContributorManager]]
- 9 edges to [[_COMMUNITY_Severity_1]]
- 6 edges to [[_COMMUNITY_test_soc_services_coverage.py]]
- 6 edges to [[_COMMUNITY_test_soc_bots.py]]
- 1 edge to [[_COMMUNITY_TestServiceManagerGetLogs]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_ingest_apiconfig.py]]
- 1 edge to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 1 edge to [[_COMMUNITY_test_soc_edge.py]]
- 1 edge to [[_COMMUNITY_pydantic]]

## Top bridge nodes
- [[socmodels.py]] - degree 36, connects to 7 communities
- [[ServiceStatus]] - degree 16, connects to 3 communities
- [[services.py]] - degree 16, connects to 3 communities
- [[Enum_41]] - degree 11, connects to 3 communities
- [[str_24]] - degree 10, connects to 3 communities
