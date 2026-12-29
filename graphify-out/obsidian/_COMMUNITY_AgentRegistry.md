---
type: community
members: 42
---

# AgentRegistry

**Members:** 42 nodes

## Members
- [[._event_fan_out()]] - code - gateway/soc/websocket.py
- [[._keepalive_loop()]] - code - gateway/soc/websocket.py
- [[._make_handler()]] - code - gateway/tests/test_soc_websocket.py
- [[._matches()]] - code - gateway/tests/test_soc_websocket.py
- [[._send_event()]] - code - gateway/soc/websocket.py
- [[.run()_10]] - code - gateway/soc/websocket.py
- [[.test_details_excludes_reserved_keys()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_edge_gateway_event_is_forwarded()]] - code - gateway/tests/test_soc_edge.py
- [[.test_egress_denied()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_event_type_key_fallback()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_fan_out_honours_edge_subscription()]] - code - gateway/tests/test_soc_edge.py
- [[.test_import()_1]] - code - gateway/tests/test_soc_websocket.py
- [[.test_instantiate()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_invalid_dict_returns_none()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_legacy_inbound_blocked()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_message_fallback_for_summary()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_multi_subscription()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_no_subscription_accepts_log_event()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_no_subscription_accepts_security_event()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_preserves_severity()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_returns_none_on_bad_input()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_security_event()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_source_key_fallback()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_subscription_filters_correctly()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_type_mapping()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_unknown_severity_defaults_to_info()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_unmapped_gateway_event_still_dropped()]] - code - gateway/tests/test_soc_edge.py
- [[.test_wsevent_passthrough()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[Convert an EventBus item to WSEvent, return None if conversion fails.]] - rationale - gateway/soc/websocket.py
- [[Main connection loop.]] - rationale - gateway/soc/websocket.py
- [[Replicate the filter logic from _event_fan_out.]] - rationale - gateway/tests/test_soc_websocket.py
- [[SOCWebSocketHandler_2]] - code - gateway/tests/test_soc_websocket.py
- [[Subscribe to EventBus and forward matching events to the client.]] - rationale - gateway/soc/websocket.py
- [[Test event filtering via the subscriptions set (mirrors _event_fan_out logic).]] - rationale - gateway/tests/test_soc_websocket.py
- [[TestCoerceToWSEvent]] - code - gateway/tests/test_soc_websocket.py
- [[TestCoerceToWSEventExtra]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestEdgeEventOverWebSocket]] - code - gateway/tests/test_soc_edge.py
- [[TestSOCWebSocketHandlerImport]] - code - gateway/tests/test_soc_websocket.py
- [[TestSubscriptionFilter]] - code - gateway/tests/test_soc_websocket.py
- [[WSEvent_1]] - code - gateway/soc/websocket.py
- [[_coerce_to_ws_event()]] - code - gateway/soc/websocket.py
- [[test_soc_websocket.py]] - code - gateway/tests/test_soc_websocket.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentRegistry
SORT file.name ASC
```

## Connections to other communities
- 23 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_TestProcScans]]
- 1 edge to [[_COMMUNITY_._run_and_read()]]
- 1 edge to [[_COMMUNITY_SessionManager]]
- 1 edge to [[_COMMUNITY_.mcp.json]]
- 1 edge to [[_COMMUNITY_.agentsskillsi-twSKILL]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_ToolResultSanitizer]]

## Top bridge nodes
- [[TestEdgeEventOverWebSocket]] - degree 13, connects to 7 communities
- [[.test_fan_out_honours_edge_subscription()]] - degree 4, connects to 3 communities
- [[_coerce_to_ws_event()]] - degree 21, connects to 2 communities
- [[WSEvent_1]] - degree 6, connects to 2 communities
- [[.run()_10]] - degree 5, connects to 2 communities