---
type: community
members: 63
---

# make_event

**Members:** 63 nodes

## Members
- [[dot-__init__()_5]] - code - gateway/ingest_api/event_bus.py
- [[dot-emit()]] - code - gateway/ingest_api/event_bus.py
- [[dot-get_recent()]] - code - gateway/ingest_api/event_bus.py
- [[dot-get_stats()_1]] - code - gateway/ingest_api/event_bus.py
- [[dot-subscribe()]] - code - gateway/ingest_api/event_bus.py
- [[dot-to_dict()_1]] - code - gateway/ingest_api/event_bus.py
- [[dot-unsubscribe()]] - code - gateway/ingest_api/event_bus.py
- [[3+ auth failures in 5 min escalates to critical]] - rationale - gateway/tests/test_event_bus.py
- [[A single gateway event]] - rationale - gateway/ingest_api/event_bus.py
- [[Any_9]] - code
- [[Approval system routes. Human approval system endpoints - approve - Submit…]] - rationale - gateway/ingest_api/routes/approval.py
- [[Approve or reject a pending action Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Auth dependency that uses the app state config.]] - rationale - gateway/ingest_api/routes/approval.py
- [[AuthRequired]] - code
- [[Emit an event to all subscribers]] - rationale - gateway/ingest_api/event_bus.py
- [[Emitting with no subscribers doesn't raise]] - rationale - gateway/tests/test_event_bus.py
- [[EventBus]] - code - gateway/ingest_api/event_bus.py
- [[Events have type, timestamp, summary, details, severity]] - rationale - gateway/tests/test_event_bus.py
- [[Execute SSH command with validation and approval]] - rationale - gateway/ingest_api/main.py
- [[GatewayEvent]] - code - gateway/ingest_api/event_bus.py
- [[Helper to create a GatewayEvent with current timestamp]] - rationale - gateway/ingest_api/event_bus.py
- [[List all pending approval requests Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Multiple subscribers all receive the same event]] - rationale - gateway/tests/test_event_bus.py
- [[Recent events are returned in order]] - rationale - gateway/tests/test_event_bus.py
- [[Request_1]] - code
- [[Response from SSH command execution]] - rationale - gateway/ingest_api/models.py
- [[SSHExecResponse]] - code - gateway/ingest_api/models.py
- [[Simple in-process event bus with async support]] - rationale - gateway/ingest_api/event_bus.py
- [[Stats track event counts]] - rationale - gateway/tests/test_event_bus.py
- [[Submit an action for human approval Called by agents when attempting sensitive…]] - rationale - gateway/ingest_api/routes/approval.py
- [[Subscribe to all events]] - rationale - gateway/ingest_api/event_bus.py
- [[Subscriber receives emitted events]] - rationale - gateway/tests/test_event_bus.py
- [[Unsubscribe from events]] - rationale - gateway/ingest_api/event_bus.py
- [[Unsubscribed callback stops receiving events]] - rationale - gateway/tests/test_event_bus.py
- [[WebSocket endpoint for real-time approval notifications Protocol 1. Client…]] - rationale - gateway/ingest_api/routes/approval.py
- [[_execute_and_record()]] - code - gateway/ingest_api/main.py
- [[approval.py]] - code - gateway/ingest_api/routes/approval.py
- [[approval_websocket()]] - code - gateway/ingest_api/routes/approval.py
- [[asyncio_3]] - code
- [[auth_dep()]] - code - gateway/ingest_api/routes/approval.py
- [[bus()]] - code - gateway/tests/test_event_bus.py
- [[cb()]] - code - gateway/tests/test_event_bus.py
- [[cb()_1]] - code - gateway/tests/test_event_bus.py
- [[decide_approval()]] - code - gateway/ingest_api/routes/approval.py
- [[event_bus.py]] - code - gateway/ingest_api/event_bus.py
- [[fixture_8]] - code
- [[get_1]] - code
- [[list_pending_approvals()_1]] - code - gateway/ingest_api/routes/approval.py
- [[make_event()]] - code - gateway/ingest_api/event_bus.py
- [[post_1]] - code
- [[ssh_exec()]] - code - gateway/ingest_api/main.py
- [[submit_approval_request()]] - code - gateway/ingest_api/routes/approval.py
- [[test_async_subscriber()]] - code - gateway/tests/test_event_bus.py
- [[test_auth_failure_escalation()]] - code - gateway/tests/test_event_bus.py
- [[test_emit_no_subscribers_no_error()]] - code - gateway/tests/test_event_bus.py
- [[test_emit_to_multiple_subscribers()]] - code - gateway/tests/test_event_bus.py
- [[test_event_bus.py]] - code - gateway/tests/test_event_bus.py
- [[test_event_has_required_fields()]] - code - gateway/tests/test_event_bus.py
- [[test_get_recent()]] - code - gateway/tests/test_event_bus.py
- [[test_get_stats()]] - code - gateway/tests/test_event_bus.py
- [[test_subscribe_receive_events()]] - code - gateway/tests/test_event_bus.py
- [[test_unsubscribe_stops_events()]] - code - gateway/tests/test_event_bus.py
- [[websocket_1]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/make_event
SORT file.name ASC
```

## Connections to other communities
- 19 edges to [[_COMMUNITY_ingest_apimain.py]]
- 12 edges to [[_COMMUNITY_test_dashboard.py]]
- 8 edges to [[_COMMUNITY__coerce_to_ws_event]]
- 7 edges to [[_COMMUNITY_AlertTelegramRelay]]
- 7 edges to [[_COMMUNITY_ingest_apimodels.py]]
- 5 edges to [[_COMMUNITY_EdgeStore]]
- 4 edges to [[_COMMUNITY_PromptGuard]]
- 4 edges to [[_COMMUNITY_test_soc_egress_endpoints.py]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_test_e2e.py]]
- 3 edges to [[_COMMUNITY_test_soc_edge.py]]
- 3 edges to [[_COMMUNITY_ApprovalRequest]]
- 3 edges to [[_COMMUNITY_ForwardRequest]]
- 3 edges to [[_COMMUNITY_EgressFilter]]
- 2 edges to [[_COMMUNITY_EdgeCallPipeline]]
- 2 edges to [[_COMMUNITY_EgressRule]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_EnhancedApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_forward_stream.py]]
- 1 edge to [[_COMMUNITY_dot-_extract_egress_targets]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_mcp_proxy.py]]
- 1 edge to [[_COMMUNITY_telegram_proxy.py]]
- 1 edge to [[_COMMUNITY_ApprovalMode]]

## Top bridge nodes
- [[make_event()]] - degree 67, connects to 19 communities
- [[event_bus.py]] - degree 18, connects to 11 communities
- [[EventBus]] - degree 22, connects to 6 communities
- [[approval.py]] - degree 18, connects to 6 communities
- [[ssh_exec()]] - degree 10, connects to 4 communities
