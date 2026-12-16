---
type: community
members: 136
---

# soc/models.py

**Members:** 136 nodes

## Members
- [[dot-_describe_service()]] - code - gateway/soc/services.py
- [[dot-blocked()]] - code - gateway/security/skill_guard.py
- [[dot-severity()]] - code - gateway/security/skill_guard.py
- [[dot-test_approved_status()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_confirmation_required()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_construction()_1]] - code - gateway/tests/test_soc_models.py
- [[dot-test_construction()_2]] - code - gateway/tests/test_soc_models.py
- [[dot-test_conversion_error_path()_1]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_defaults()_1]] - code - gateway/tests/test_soc_models.py
- [[dot-test_destructive_requires_confirmation()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_details_excludes_reserved_keys()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_dict_allowed_without_reason()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_dict_blocked_with_reason()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_egress_denied()]] - code - gateway/tests/test_soc_websocket.py
- [[dot-test_engine_health_mapping()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_engine_status_mapping()]] - code - gateway/tests/test_soc_services_coverage.py
- [[dot-test_error_model()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_event_type_key_fallback()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_invalid_dict_returns_none()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_keepalive_breaks_on_construction_error()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_legacy_inbound_blocked()]] - code - gateway/tests/test_soc_websocket.py
- [[dot-test_message_fallback_for_summary()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_minimal_construction()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_object_form()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_optional_fields_default_none()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_pending_status_default()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_permission_denied_error()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_preserves_severity()]] - code - gateway/tests/test_soc_websocket.py
- [[dot-test_red_risk_high_threat()]] - code - gateway/tests/test_soc_egress.py
- [[dot-test_returns_none_on_bad_input()]] - code - gateway/tests/test_soc_websocket.py
- [[dot-test_running_service()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_security_event()]] - code - gateway/tests/test_soc_websocket.py
- [[dot-test_send_event_serializes()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_send_event_swallows_transport_error()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_severity_enum_passthrough()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_severity_ordering()_1]] - code - gateway/tests/test_soc_models.py
- [[dot-test_source_key_fallback()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_standby_service()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_stopped_service()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_string_mapping()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_type_mapping()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_unhealthy_service()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_unknown_severity_defaults_to_info()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_with_resource_usage()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_wsevent_passthrough()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[Any_64]] - code
- [[AuditLogEntry]] - code - gateway/soc/models.py
- [[BaseModel_10]] - code
- [[Best-effort conversion of arbitrary event dict to SecurityEvent.]] - rationale - gateway/soc/event_adapter.py
- [[Best-effort mapping of arbitrary severity strings to Severity enum.]] - rationale - gateway/soc/event_adapter.py
- [[Collect recent SecurityEvents from AuditStore (async-safe read).]] - rationale - gateway/soc/event_adapter.py
- [[Convert AuditEvent (from AuditStore) to SecurityEvent. AuditEvent fields…]] - rationale - gateway/soc/event_adapter.py
- [[Convert a PipelineResult to SecurityEvent.]] - rationale - gateway/soc/event_adapter.py
- [[Convert an AnomalyAlert (from EgressMonitorSOCCorrelation) to SecurityEvent.]] - rationale - gateway/soc/event_adapter.py
- [[Convert an EgressAttempt or egress dict to SecurityEvent.]] - rationale - gateway/soc/event_adapter.py
- [[Convert an EventBus item to WSEvent, return None if conversion fails.]] - rationale - gateway/soc/websocket.py
- [[EgressRequest_1]] - code - gateway/soc/models.py
- [[EgressStatus]] - code - gateway/soc/models.py
- [[Enum_28]] - code
- [[HealthStatus]] - code - gateway/soc/models.py
- [[Highest severity across all findings (``NONE`` when clean).]] - rationale - gateway/security/skill_guard.py
- [[Platform]] - code - gateway/soc/models.py
- [[Query Docker daemon directly via Unix socket — no CLI needed.]] - rationale - gateway/soc/services.py
- [[ResourceUsage]] - code - gateway/soc/models.py
- [[Return 'running', 'stopped', or 'not_installed' for clamd (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for fluent-bit (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for openscap (CC-01).]] - rationale - gateway/soc/services.py
- [[Return 'running', 'stopped', or 'not_installed' for wazuh-agentd (CC-01).]] - rationale - gateway/soc/services.py
- [[RiskLevel_5]] - code - gateway/soc/models.py
- [[SCLConfirmationRequired]] - code - gateway/soc/models.py
- [[SCLError]] - code - gateway/soc/models.py
- [[SCLInterface]] - code - gateway/soc/models.py
- [[SOC Contributor Manager — wraps RBACConfig + TeamsConfig → ContributorRecord.]] - rationale - gateway/soc/contributors.py
- [[SOC Service Manager — wraps container runtime engine to produce…]] - rationale - gateway/soc/services.py
- [[SOC event adapter — normalises heterogeneous event sources into SecurityEvent.…]] - rationale - gateway/soc/event_adapter.py
- [[SOC unified data models. SecurityEvent, EgressRequest, ServiceDescriptor,…]] - rationale - gateway/soc/models.py
- [[STANDBY = binary installed but cannot run in this environment; should be…]] - rationale - gateway/tests/test_soc_services.py
- [[SecurityEvent]] - code - gateway/soc/models.py
- [[ServiceDescriptor]] - code - gateway/soc/models.py
- [[ServiceStatus]] - code - gateway/soc/models.py
- [[Severity_1]] - code - gateway/soc/models.py
- [[TestCoerceToWSEvent]] - code - gateway/tests/test_soc_websocket.py
- [[TestCoerceToWSEventExtra]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestConfirmationModel]] - code - gateway/tests/test_soc_egress.py
- [[TestContributorRecord]] - code - gateway/tests/test_soc_models.py
- [[TestEgressRequest]] - code - gateway/tests/test_soc_models.py
- [[TestEgressRequestModel]] - code - gateway/tests/test_soc_egress.py
- [[TestFromEgressAttempt]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestMapSeverity]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestSCLError]] - code - gateway/tests/test_soc_models.py
- [[TestSecurityEvent]] - code - gateway/tests/test_soc_models.py
- [[TestSendEventAndKeepalive]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestServiceDescriptor]] - code - gateway/tests/test_soc_models.py
- [[TestServiceDescriptorDefaults]] - code - gateway/tests/test_soc_services.py
- [[TestStatusMappings]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestWSEvent]] - code - gateway/tests/test_soc_models.py
- [[Tests for SOC egress endpoints — model-level and confirmation model validation.]] - rationale - gateway/tests/test_soc_egress.py
- [[Tests for gatewaysocmodels.py — SCL data models.]] - rationale - gateway/tests/test_soc_models.py
- [[Tests for gatewaysocservices.py — ServiceManager unit tests.]] - rationale - gateway/tests/test_soc_services.py
- [[Tests for gatewaysocwebsocket.py — SOCWebSocketHandler unit tests.]] - rationale - gateway/tests/test_soc_websocket.py
- [[UserRole]] - code - gateway/soc/models.py
- [[Validate ServiceDescriptor model defaults — no real container calls.]] - rationale - gateway/tests/test_soc_services.py
- [[WSEvent]] - code - gateway/soc/models.py
- [[WSEventType]] - code - gateway/soc/models.py
- [[_check_clamd()]] - code - gateway/soc/services.py
- [[_check_fluent_bit()]] - code - gateway/soc/services.py
- [[_check_openscap()]] - code - gateway/soc/services.py
- [[_check_wazuh_agent()]] - code - gateway/soc/services.py
- [[_coerce_to_ws_event()]] - code - gateway/soc/websocket.py
- [[_engine_health_to_health()]] - code - gateway/soc/services.py
- [[_engine_status_to_service_status()]] - code - gateway/soc/services.py
- [[_inspect_via_socket()]] - code - gateway/soc/services.py
- [[_map_severity()]] - code - gateway/soc/event_adapter.py
- [[_new_uuid()]] - code - gateway/soc/models.py
- [[_now_iso()]] - code - gateway/soc/models.py
- [[_role_enum()]] - code - gateway/soc/contributors.py
- [[boom()_15]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[collect_recent_events()]] - code - gateway/soc/event_adapter.py
- [[connect()_4]] - code - gateway/soc/services.py
- [[contributors.py]] - code - gateway/soc/contributors.py
- [[domain()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[event_adapter.py]] - code - gateway/soc/event_adapter.py
- [[from_anomaly_alert()]] - code - gateway/soc/event_adapter.py
- [[from_audit_chain_entry()]] - code - gateway/soc/event_adapter.py
- [[from_dict()]] - code - gateway/soc/event_adapter.py
- [[from_egress_attempt()]] - code - gateway/soc/event_adapter.py
- [[from_pipeline_result()]] - code - gateway/soc/event_adapter.py
- [[parametrize_22]] - code
- [[parametrize_23]] - code
- [[services.py]] - code - gateway/soc/services.py
- [[socmodels.py]] - code - gateway/soc/models.py
- [[str_15]] - code
- [[test_soc_egress.py]] - code - gateway/tests/test_soc_egress.py
- [[test_soc_models.py]] - code - gateway/tests/test_soc_models.py
- [[test_soc_services.py]] - code - gateway/tests/test_soc_services.py
- [[test_soc_websocket.py]] - code - gateway/tests/test_soc_websocket.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/soc/modelspy
SORT file.name ASC
```

## Connections to other communities
- 24 edges to [[_COMMUNITY_ServiceManager]]
- 20 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 15 edges to [[_COMMUNITY_test_soc_bots.py]]
- 15 edges to [[_COMMUNITY_socrouter.py]]
- 9 edges to [[_COMMUNITY_ContributorManager]]
- 9 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 5 edges to [[_COMMUNITY_AsyncMock]]
- 4 edges to [[_COMMUNITY_make_event]]
- 3 edges to [[_COMMUNITY_test_soc_edge.py]]
- 3 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY__audit_entry]]
- 2 edges to [[_COMMUNITY_ScanResult]]
- 2 edges to [[_COMMUNITY_PipelineResult]]
- 1 edge to [[_COMMUNITY_SkillGuard]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_dot-verify_export_integrity]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_AlertTelegramRelay]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[socmodels.py]] - degree 36, connects to 6 communities
- [[_coerce_to_ws_event()]] - degree 26, connects to 4 communities
- [[Severity_1]] - degree 25, connects to 4 communities
- [[SecurityEvent]] - degree 22, connects to 4 communities
- [[WSEventType]] - degree 15, connects to 4 communities
