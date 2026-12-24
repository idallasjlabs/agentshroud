---
type: community
members: 39
---

# make_event

**Members:** 39 nodes

## Members
- [[3+ auth failures in 5 min escalates to critical]] - rationale - gateway/tests/test_event_bus.py
- [[Emitting with no subscribers doesn't raise]] - rationale - gateway/tests/test_event_bus.py
- [[Events have type, timestamp, summary, details, severity]] - rationale - gateway/tests/test_event_bus.py
- [[Execute SSH command with validation and approval]] - rationale - gateway/ingest_api/main.py
- [[Helper to create a GatewayEvent with current timestamp]] - rationale - gateway/ingest_api/event_bus.py
- [[Multiple subscribers all receive the same event]] - rationale - gateway/tests/test_event_bus.py
- [[Recent events are returned in order]] - rationale - gateway/tests/test_event_bus.py
- [[Response from SSH command execution]] - rationale - gateway/ingest_api/models.py
- [[SSHExecResponse]] - code - gateway/ingest_api/models.py
- [[Stats track event counts]] - rationale - gateway/tests/test_event_bus.py
- [[Subscriber receives emitted events]] - rationale - gateway/tests/test_event_bus.py
- [[Unsubscribed callback stops receiving events]] - rationale - gateway/tests/test_event_bus.py
- [[Validate a WebSocket token (single-use, time-limited).]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[WebSocket endpoint for real-time approval notifications Protocol 1. Client…]] - rationale - gateway/ingest_api/routes/approval.py
- [[WebSocket for real-time activity feed]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[WebSocket stream specialized for egresssecurity dashboard updates.]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[_execute_and_record()]] - code - gateway/ingest_api/main.py
- [[_validate_ws_token()]] - code - gateway/ingest_api/routes/dashboard.py
- [[activity_websocket()]] - code - gateway/ingest_api/routes/dashboard.py
- [[approval_websocket()]] - code - gateway/ingest_api/routes/approval.py
- [[asyncio_37]] - code
- [[cb()]] - code - gateway/tests/test_event_bus.py
- [[cb()_1]] - code - gateway/tests/test_event_bus.py
- [[egress_websocket()]] - code - gateway/ingest_api/routes/dashboard.py
- [[make_event()]] - code - gateway/ingest_api/event_bus.py
- [[on_event()]] - code - gateway/ingest_api/routes/dashboard.py
- [[on_event()_1]] - code - gateway/ingest_api/routes/dashboard.py
- [[ssh_exec()]] - code - gateway/ingest_api/main.py
- [[test_async_subscriber()]] - code - gateway/tests/test_event_bus.py
- [[test_auth_failure_escalation()]] - code - gateway/tests/test_event_bus.py
- [[test_emit_no_subscribers_no_error()]] - code - gateway/tests/test_event_bus.py
- [[test_emit_to_multiple_subscribers()]] - code - gateway/tests/test_event_bus.py
- [[test_event_has_required_fields()]] - code - gateway/tests/test_event_bus.py
- [[test_get_recent()]] - code - gateway/tests/test_event_bus.py
- [[test_get_stats()_1]] - code - gateway/tests/test_event_bus.py
- [[test_subscribe_receive_events()]] - code - gateway/tests/test_event_bus.py
- [[test_unsubscribe_stops_events()]] - code - gateway/tests/test_event_bus.py
- [[websocket_3]] - code
- [[websocket_4]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/make_event
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_ingest_apimain.py]]
- 12 edges to [[_COMMUNITY_lifespan.py]]
- 11 edges to [[_COMMUNITY_test_dashboard.py]]
- 5 edges to [[_COMMUNITY_EdgeStore]]
- 5 edges to [[_COMMUNITY_fastapi]]
- 4 edges to [[_COMMUNITY_ApprovalRequest]]
- 3 edges to [[_COMMUNITY__coerce_to_ws_event]]
- 3 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 3 edges to [[_COMMUNITY_EgressFilter]]
- 3 edges to [[_COMMUNITY_AlertTelegramRelay]]
- 3 edges to [[_COMMUNITY_test_soc_egress_endpoints.py]]
- 2 edges to [[_COMMUNITY_forward.py]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_test_forward_stream.py]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_Request]]
- 1 edge to [[_COMMUNITY_dot-_extract_egress_targets]]
- 1 edge to [[_COMMUNITY_SOCWebSocketHandler]]
- 1 edge to [[_COMMUNITY_test_mcp_proxy.py]]
- 1 edge to [[_COMMUNITY_telegram_proxy.py]]
- 1 edge to [[_COMMUNITY_TestEgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_soc_edge.py]]

## Top bridge nodes
- [[make_event()]] - degree 67, connects to 20 communities
- [[ssh_exec()]] - degree 10, connects to 3 communities
- [[SSHExecResponse]] - degree 6, connects to 2 communities
- [[_validate_ws_token()]] - degree 6, connects to 2 communities
- [[egress_websocket()]] - degree 8, connects to 1 community
