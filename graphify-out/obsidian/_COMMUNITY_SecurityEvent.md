---
type: community
members: 46
---

# SecurityEvent

**Members:** 46 nodes

## Members
- [[dot-blocked()]] - code - gateway/security/skill_guard.py
- [[dot-test_collects_and_converts()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_conversion_error_path()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_conversion_error_path()_1]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_dict_allowed_without_reason()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_dict_blocked_with_reason()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_full_context_summary_from_details()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_minimal_construction()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_missing_timestamp_uses_now()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_none_store_returns_empty()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_object_form()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_optional_fields_default_none()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_severity_filter_drops_lower()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_severity_ordering()]] - code - gateway/tests/test_soc_models.py
- [[dot-test_summary_falls_back_to_block_reason()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_summary_falls_back_to_event_type()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_summary_falls_back_to_message()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_summary_from_agent_id()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_summary_from_non_allowed_action()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_user_key_fallback()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[Any_3]] - code
- [[Best-effort conversion of arbitrary event dict to SecurityEvent.]] - rationale - gateway/soc/event_adapter.py
- [[Best-effort mapping of arbitrary severity strings to Severity enum.]] - rationale - gateway/soc/event_adapter.py
- [[Collect recent SecurityEvents from AuditStore (async-safe read).]] - rationale - gateway/soc/event_adapter.py
- [[Convert AuditEvent (from AuditStore) to SecurityEvent. AuditEvent fields…]] - rationale - gateway/soc/event_adapter.py
- [[Convert a PipelineResult to SecurityEvent.]] - rationale - gateway/soc/event_adapter.py
- [[Convert an AnomalyAlert (from EgressMonitorSOCCorrelation) to SecurityEvent.]] - rationale - gateway/soc/event_adapter.py
- [[Convert an EgressAttempt or egress dict to SecurityEvent.]] - rationale - gateway/soc/event_adapter.py
- [[SOC event adapter — normalises heterogeneous event sources into SecurityEvent.…]] - rationale - gateway/soc/event_adapter.py
- [[SecurityEvent]] - code - gateway/soc/models.py
- [[SimpleNamespace]] - code
- [[TestCollectRecentEvents]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestFromAuditChainEntry]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestFromEgressAttempt]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestSecurityEvent]] - code - gateway/tests/test_soc_models.py
- [[_audit_entry()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[_map_severity()]] - code - gateway/soc/event_adapter.py
- [[collect_recent_events()]] - code - gateway/soc/event_adapter.py
- [[domain()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[event_adapter.py]] - code - gateway/soc/event_adapter.py
- [[from_anomaly_alert()]] - code - gateway/soc/event_adapter.py
- [[from_audit_chain_entry()]] - code - gateway/soc/event_adapter.py
- [[from_dict()]] - code - gateway/soc/event_adapter.py
- [[from_egress_attempt()]] - code - gateway/soc/event_adapter.py
- [[from_pipeline_result()]] - code - gateway/soc/event_adapter.py
- [[timestamp()]] - code - gateway/tests/test_soc_realtime_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SecurityEvent
SORT file.name ASC
```

## Connections to other communities
- 20 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 7 edges to [[_COMMUNITY_test_soc_bots.py]]
- 4 edges to [[_COMMUNITY_socrouter.py]]
- 3 edges to [[_COMMUNITY_AsyncMock]]
- 3 edges to [[_COMMUNITY_ScanResult]]
- 2 edges to [[_COMMUNITY_SecurityPipeline]]
- 1 edge to [[_COMMUNITY_AuditExporter]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]

## Top bridge nodes
- [[collect_recent_events()]] - degree 10, connects to 3 communities
- [[SecurityEvent]] - degree 22, connects to 2 communities
- [[TestCollectRecentEvents]] - degree 7, connects to 2 communities
- [[dot-blocked()]] - degree 5, connects to 2 communities
- [[TestFromAuditChainEntry]] - degree 12, connects to 1 community
