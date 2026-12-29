---
type: community
members: 26
---

# AgentShroud (system, C4 context)

**Members:** 26 nodes

## Members
- [[.__init__()_52]] - code - gateway/proxy/telegram_egress_notify.py
- [[._api_url()]] - code - gateway/proxy/telegram_egress_notify.py
- [[._send_request()]] - code - gateway/proxy/telegram_egress_notify.py
- [[._token_for()]] - code - gateway/proxy/telegram_egress_notify.py
- [[.cleanup_expired()]] - code - gateway/proxy/telegram_egress_notify.py
- [[.get_pending_count()]] - code - gateway/proxy/telegram_egress_notify.py
- [[.handle_callback()_1]] - code - gateway/proxy/telegram_egress_notify.py
- [[.notifier()]] - code - gateway/tests/test_egress_telegram_notify.py
- [[.notify_pending()]] - code - gateway/proxy/telegram_egress_notify.py
- [[EgressTelegramNotifier]] - code - gateway/proxy/telegram_egress_notify.py
- [[HTTPError]] - code - scripts/sync-cve-registry.py
- [[Process inline button callback. Returns action result.          Actions allow_1]] - rationale - gateway/proxy/telegram_egress_notify.py
- [[Remove pending requests older than max_age_seconds. Returns count removed.]] - rationale - gateway/proxy/telegram_egress_notify.py
- [[Return the Telegram bot token to use for a given agent_id.          If the agent]] - rationale - gateway/proxy/telegram_egress_notify.py
- [[Send Telegram message with time-limited approvedeny buttons.          Buttons]] - rationale - gateway/proxy/telegram_egress_notify.py
- [[Send a request to Telegram Bot API (sync, run in executor).]] - rationale - gateway/proxy/telegram_egress_notify.py
- [[Sends Telegram inline keyboard notifications for egress approval.      Supports]] - rationale - gateway/proxy/telegram_egress_notify.py
- [[_real_err()]] - code - gateway/tests/test_egress_callback_stale.py
- [[_stale_callback_err()]] - code - gateway/tests/test_egress_callback_stale.py
- [[_stale_edit_err()]] - code - gateway/tests/test_egress_callback_stale.py
- [[test_answer_callback_real_error_still_logs_error()]] - code - gateway/tests/test_egress_callback_stale.py
- [[test_answer_callback_stale_logs_debug_not_error()]] - code - gateway/tests/test_egress_callback_stale.py
- [[test_edit_decision_message_real_error_still_logs_error()]] - code - gateway/tests/test_egress_callback_stale.py
- [[test_edit_decision_message_stale_logs_debug_not_error()]] - code - gateway/tests/test_egress_callback_stale.py
- [[test_egress_callback_stale.py]] - code - gateway/tests/test_egress_callback_stale.py
- [[test_stale_detectors()]] - code - gateway/tests/test_egress_callback_stale.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_system_C4_context
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_TestDockerEngine]]
- 2 edges to [[_COMMUNITY_RateLimitGuard]]
- 2 edges to [[_COMMUNITY_A2AMessage]]
- 1 edge to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_StdioConnection]]

## Top bridge nodes
- [[EgressTelegramNotifier]] - degree 21, connects to 3 communities
- [[HTTPError]] - degree 6, connects to 2 communities
- [[test_stale_detectors()]] - degree 6, connects to 1 community
- [[.notify_pending()]] - degree 4, connects to 1 community
- [[.notifier()]] - degree 2, connects to 1 community