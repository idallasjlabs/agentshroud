---
type: community
members: 56
---

# hermes/skills/i-bs/README.md

**Members:** 56 nodes

## Members
- [[.__call__()_1]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[.__call__()_2]] - code - gateway/tests/test_alert_telegram_relay.py
- [[.__init__()_24]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[.__init__()_27]] - code - gateway/ingest_api/event_bus.py
- [[.__init__()_152]] - code - gateway/tests/test_alert_telegram_relay.py
- [[._clean_tool()]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[._coerce()]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[._dedup_key()]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[._handle()]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[._spawn_send()]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[.emit()]] - code - gateway/ingest_api/event_bus.py
- [[.filter()_1]] - code - gateway/ingest_api/lifespan.py
- [[.flush()]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[.get_recent()]] - code - gateway/ingest_api/event_bus.py
- [[.get_stats()]] - code - gateway/ingest_api/event_bus.py
- [[.subscribe()]] - code - gateway/ingest_api/event_bus.py
- [[.to_dict()]] - code - gateway/ingest_api/event_bus.py
- [[.unsubscribe()]] - code - gateway/ingest_api/event_bus.py
- [[A single gateway event]] - rationale - gateway/ingest_api/event_bus.py
- [[Accept GatewayEvent objects or plain dicts from legacy emitters.]] - rationale - gateway/ingest_api/alert_telegram_relay.py
- [[AlertTelegramRelay]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[Any_15]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[Any_16]] - code - gateway/ingest_api/event_bus.py
- [[Await in-flight sends (testshutdown helper).]] - rationale - gateway/ingest_api/alert_telegram_relay.py
- [[Emit an event to all subscribers]] - rationale - gateway/ingest_api/event_bus.py
- [[EventBus]] - code - gateway/ingest_api/event_bus.py
- [[GatewayEvent]] - code - gateway/ingest_api/event_bus.py
- [[LogRecord_1]] - code - gateway/ingest_api/lifespan.py
- [[Regression (SCRUM-61) apialerts used to call event_bus.publish(),     a metho]] - rationale - gateway/tests/test_alert_telegram_relay.py
- [[Simple in-process event bus with async support]] - rationale - gateway/ingest_api/event_bus.py
- [[Subscribe to all events]] - rationale - gateway/ingest_api/event_bus.py
- [[Subscribe to the gateway EventBus; relay security alerts to Telegram.]] - rationale - gateway/ingest_api/alert_telegram_relay.py
- [[Unsubscribe from events]] - rationale - gateway/ingest_api/event_bus.py
- [[_SendSpy]] - code - gateway/tests/test_alert_telegram_relay.py
- [[_alert_event()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[alert_telegram_relay.py]] - code - gateway/ingest_api/alert_telegram_relay.py
- [[event_bus.py]] - code - gateway/ingest_api/event_bus.py
- [[test_alert_telegram_relay.py]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_api_alerts_endpoint_emits_bus_event()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_async_sanitizer_supported()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_critical_alert_relayed_to_owner()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_dedup_key_includes_source()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_dedup_same_alert_sent_once()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_final_text_capped_below_telegram_limit()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_info_severity_not_relayed()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_non_alert_events_ignored()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_outgoing_text_passes_through_sanitizer()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_plain_dict_event_tolerated()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_rate_limit_caps_sends_per_hour()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_send_failure_rolls_back_dedup_for_retry()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_send_failure_swallowed()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_subscribed_relay_receives_bus_emissions()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_tool_field_control_chars_stripped_and_capped()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_warning_alert_relayed_with_orange_marker()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[test_warning_flood_cannot_starve_critical()]] - code - gateway/tests/test_alert_telegram_relay.py
- [[websocket.py]] - code - gateway/soc/websocket.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/hermes/skills/i-bs/READMEmd
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_test_e2e.py]]
- 7 edges to [[_COMMUNITY_MiddlewareManager]]
- 6 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 5 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 4 edges to [[_COMMUNITY_AgentRegistry]]
- 3 edges to [[_COMMUNITY_DraftEntry]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_AgentShroud -- USPTO Trademark Application]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_SecurityConfig]]
- 2 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 2 edges to [[_COMMUNITY_🟢 INFO (nice to have)]]
- 1 edge to [[_COMMUNITY_📋 Detailed Step-by-Step]]
- 1 edge to [[_COMMUNITY_Canvas Skill]]
- 1 edge to [[_COMMUNITY_test_trust_manager.py]]
- 1 edge to [[_COMMUNITY__make_cve()]]
- 1 edge to [[_COMMUNITY_KeyVaultConfig]]

## Top bridge nodes
- [[EventBus]] - degree 32, connects to 7 communities
- [[LogRecord_1]] - degree 10, connects to 6 communities
- [[websocket.py]] - degree 13, connects to 5 communities
- [[event_bus.py]] - degree 10, connects to 5 communities
- [[AlertTelegramRelay]] - degree 33, connects to 2 communities