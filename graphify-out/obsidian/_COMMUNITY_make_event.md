---
type: community
members: 50
---

# make_event

**Members:** 50 nodes

## Members
- [[dot-__init__()_107]] - code - gateway/ingest_api/event_bus.py
- [[dot-emit()_1]] - code - gateway/ingest_api/event_bus.py
- [[dot-get_recent()]] - code - gateway/ingest_api/event_bus.py
- [[dot-get_stats()_8]] - code - gateway/ingest_api/event_bus.py
- [[dot-subscribe()]] - code - gateway/ingest_api/event_bus.py
- [[dot-test_edge_gateway_event_is_forwarded()]] - code - gateway/tests/test_soc_edge.py
- [[dot-test_fan_out_honours_edge_subscription()]] - code - gateway/tests/test_soc_edge.py
- [[dot-test_unmapped_gateway_event_still_dropped()]] - code - gateway/tests/test_soc_edge.py
- [[dot-to_dict()_7]] - code - gateway/ingest_api/event_bus.py
- [[dot-unsubscribe()]] - code - gateway/ingest_api/event_bus.py
- [[3+ auth failures in 5 min escalates to critical]] - rationale - gateway/tests/test_event_bus.py
- [[A single gateway event]] - rationale - gateway/ingest_api/event_bus.py
- [[Any_35]] - code
- [[Emit an event to all subscribers]] - rationale - gateway/ingest_api/event_bus.py
- [[Emitting with no subscribers doesn't raise]] - rationale - gateway/tests/test_event_bus.py
- [[EventBus]] - code - gateway/ingest_api/event_bus.py
- [[Events have type, timestamp, summary, details, severity]] - rationale - gateway/tests/test_event_bus.py
- [[Execute SSH command with validation and approval]] - rationale - gateway/ingest_api/main.py
- [[GatewayEvent]] - code - gateway/ingest_api/event_bus.py
- [[Helper to create a GatewayEvent with current timestamp]] - rationale - gateway/ingest_api/event_bus.py
- [[Multiple subscribers all receive the same event]] - rationale - gateway/tests/test_event_bus.py
- [[Recent events are returned in order]] - rationale - gateway/tests/test_event_bus.py
- [[Response from SSH command execution]] - rationale - gateway/ingest_api/models.py
- [[SSHExecResponse]] - code - gateway/ingest_api/models.py
- [[Simple in-process event bus with async support]] - rationale - gateway/ingest_api/event_bus.py
- [[Stats track event counts]] - rationale - gateway/tests/test_event_bus.py
- [[Subscribe to all events]] - rationale - gateway/ingest_api/event_bus.py
- [[Subscriber receives emitted events]] - rationale - gateway/tests/test_event_bus.py
- [[TestEdgeEventOverWebSocket]] - code - gateway/tests/test_soc_edge.py
- [[Unsubscribe from events]] - rationale - gateway/ingest_api/event_bus.py
- [[Unsubscribed callback stops receiving events]] - rationale - gateway/tests/test_event_bus.py
- [[_execute_and_record()]] - code - gateway/ingest_api/main.py
- [[_send()]] - code - gateway/tests/test_soc_edge.py
- [[asyncio_39]] - code
- [[bus()]] - code - gateway/tests/test_event_bus.py
- [[cb()]] - code - gateway/tests/test_event_bus.py
- [[cb()_1]] - code - gateway/tests/test_event_bus.py
- [[fixture_79]] - code
- [[make_event()]] - code - gateway/ingest_api/event_bus.py
- [[ssh_exec()]] - code - gateway/ingest_api/main.py
- [[test_async_subscriber()]] - code - gateway/tests/test_event_bus.py
- [[test_auth_failure_escalation()]] - code - gateway/tests/test_event_bus.py
- [[test_emit_no_subscribers_no_error()]] - code - gateway/tests/test_event_bus.py
- [[test_emit_to_multiple_subscribers()]] - code - gateway/tests/test_event_bus.py
- [[test_event_bus.py]] - code - gateway/tests/test_event_bus.py
- [[test_event_has_required_fields()]] - code - gateway/tests/test_event_bus.py
- [[test_get_recent()]] - code - gateway/tests/test_event_bus.py
- [[test_get_stats()_1]] - code - gateway/tests/test_event_bus.py
- [[test_subscribe_receive_events()]] - code - gateway/tests/test_event_bus.py
- [[test_unsubscribe_stops_events()]] - code - gateway/tests/test_event_bus.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/make_event
SORT file.name ASC
```

## Connections to other communities
- 16 edges to [[_COMMUNITY_test_dashboard.py]]
- 13 edges to [[_COMMUNITY_ingest_apimain.py]]
- 6 edges to [[_COMMUNITY_AlertTelegramRelay]]
- 6 edges to [[_COMMUNITY_test_soc_edge.py]]
- 5 edges to [[_COMMUNITY_AgentTarget]]
- 4 edges to [[_COMMUNITY_socmodels.py]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_test_soc_egress_endpoints.py]]
- 2 edges to [[_COMMUNITY_test_e2e.py]]
- 2 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 2 edges to [[_COMMUNITY_EgressRule]]
- 2 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 2 edges to [[_COMMUNITY_EgressFilter]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_lifespan]]
- 1 edge to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_Request]]
- 1 edge to [[_COMMUNITY_test_forward_stream.py]]
- 1 edge to [[_COMMUNITY_dot-_extract_egress_targets]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_mcp_proxy.py]]
- 1 edge to [[_COMMUNITY_TeamsConfig]]
- 1 edge to [[_COMMUNITY_ApprovalMode]]
- 1 edge to [[_COMMUNITY_EgressFilterConfig]]

## Top bridge nodes
- [[make_event()]] - degree 67, connects to 18 communities
- [[EventBus]] - degree 22, connects to 6 communities
- [[ssh_exec()]] - degree 10, connects to 4 communities
- [[GatewayEvent]] - degree 7, connects to 3 communities
- [[TestEdgeEventOverWebSocket]] - degree 7, connects to 3 communities
