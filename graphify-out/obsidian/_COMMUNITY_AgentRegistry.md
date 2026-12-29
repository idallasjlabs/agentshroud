---
type: community
members: 67
---

# AgentRegistry

**Members:** 67 nodes

## Members
- [[.__init__()_144]] - code - gateway/soc/websocket.py
- [[.__init__()_212]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[._event_fan_out()]] - code - gateway/soc/websocket.py
- [[._handler()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[._keepalive_loop()]] - code - gateway/soc/websocket.py
- [[._make_handler()]] - code - gateway/tests/test_soc_websocket.py
- [[._matches()]] - code - gateway/tests/test_soc_websocket.py
- [[._send_event()]] - code - gateway/soc/websocket.py
- [[.run()_10]] - code - gateway/soc/websocket.py
- [[.subscribe()_1]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_command_invalid_json_ignored()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_command_message_updates_subscription()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_details_excludes_reserved_keys()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_egress_denied()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_event_type_key_fallback()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_fan_out_filters_and_forwards()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_fan_out_survives_coerce_exception()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_import()_1]] - code - gateway/tests/test_soc_websocket.py
- [[.test_initial_invalid_json_ignored()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_initial_subscribe_message_sets_filter()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_initial_timeout_subscribes_to_all()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_inner_timeout_continues_loop()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_instantiate()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_invalid_dict_returns_none()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_keepalive_breaks_on_construction_error()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_keepalive_sends_pings()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_legacy_inbound_blocked()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_message_fallback_for_summary()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_multi_subscription()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_no_subscription_accepts_log_event()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_no_subscription_accepts_security_event()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_none_bus_returns_immediately()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_preserves_severity()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_returns_none_on_bad_input()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_security_event()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_send_event_serializes()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_send_event_swallows_transport_error()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_source_key_fallback()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_subscription_filters_correctly()]] - code - gateway/tests/test_soc_websocket.py
- [[.test_type_mapping()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_unknown_severity_defaults_to_info()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_wsevent_passthrough()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.unsubscribe()_1]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[Convert an EventBus item to WSEvent, return None if conversion fails.]] - rationale - gateway/soc/websocket.py
- [[Main connection loop.]] - rationale - gateway/soc/websocket.py
- [[Manages a single wssoc client connection.]] - rationale - gateway/soc/websocket.py
- [[Replicate the filter logic from _event_fan_out.]] - rationale - gateway/tests/test_soc_websocket.py
- [[SOCWebSocketHandler]] - code - gateway/soc/websocket.py
- [[SOCWebSocketHandler_1]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[SOCWebSocketHandler_2]] - code - gateway/tests/test_soc_websocket.py
- [[Subscribe to EventBus and forward matching events to the client.]] - rationale - gateway/soc/websocket.py
- [[Test event filtering via the subscriptions set (mirrors _event_fan_out logic).]] - rationale - gateway/tests/test_soc_websocket.py
- [[TestCoerceToWSEvent]] - code - gateway/tests/test_soc_websocket.py
- [[TestCoerceToWSEventExtra]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestEventFanOut]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestHandlerRun]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestSOCWebSocketHandlerImport]] - code - gateway/tests/test_soc_websocket.py
- [[TestSendEventAndKeepalive]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[TestSubscriptionFilter]] - code - gateway/tests/test_soc_websocket.py
- [[WSEvent]] - code - gateway/soc/models.py
- [[WSEvent_1]] - code - gateway/soc/websocket.py
- [[WSEventType]] - code - gateway/soc/models.py
- [[WebSocket_6]] - code - gateway/soc/websocket.py
- [[_FakeBus]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[_coerce_to_ws_event()]] - code - gateway/soc/websocket.py
- [[_spin()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[test_soc_websocket.py]] - code - gateway/tests/test_soc_websocket.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentRegistry
SORT file.name ASC
```

## Connections to other communities
- 36 edges to [[_COMMUNITY_lifespan.py]]
- 18 edges to [[_COMMUNITY_AgentShroud -- USPTO Trademark Application]]
- 9 edges to [[_COMMUNITY_🟢 INFO (nice to have)]]
- 8 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 7 edges to [[_COMMUNITY_.agentsskillsi-crSKILL]]
- 6 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 4 edges to [[_COMMUNITY_hermesskillsi-bsREADME]]
- 4 edges to [[_COMMUNITY_test_e2e.py]]
- 2 edges to [[_COMMUNITY_ConsentFramework]]
- 2 edges to [[_COMMUNITY_Development Workflow Read-Only Filesystem Strat]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[SOCWebSocketHandler]] - degree 49, connects to 7 communities
- [[WSEventType]] - degree 11, connects to 5 communities
- [[_coerce_to_ws_event()]] - degree 24, connects to 4 communities
- [[WSEvent]] - degree 13, connects to 4 communities
- [[TestCoerceToWSEventExtra]] - degree 15, connects to 3 communities