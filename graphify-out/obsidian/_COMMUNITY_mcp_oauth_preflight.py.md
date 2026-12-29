---
type: community
members: 16
---

# mcp_oauth_preflight.py

**Members:** 16 nodes

## Members
- [[._allowed_networks()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[._mock_request()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[.test_client_disconnect_returns_499()]] - code - gateway/tests/test_security_fixes.py
- [[.test_miss_debounced_within_rebuild_interval()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[.test_miss_rebuilds_and_recovers_when_secret_becomes_available()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[.test_miss_still_rejected_after_rebuild_if_truly_unknown()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[A genuinely-unregistered token must not be falsely accepted by the         rebui]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[A token missing from a stale cached registry is picked up on retry         once]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[Build the Telegram bot-token → bot_id registry from configured secrets.]] - rationale - gateway/ingest_api/main.py
- [[Proxy Telegram Bot API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Repeated misses within the debounce window must not re-read secrets         on e]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[TestTelegramTokenRegistryRebuildOnMiss]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[The token registry is built lazily on the first telegram-api{path} request]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[When body() raises ClientDisconnect the handler returns 499 without crashing.]] - rationale - gateway/tests/test_security_fixes.py
- [[_build_telegram_token_registry()]] - code - gateway/ingest_api/main.py
- [[telegram_api_proxy()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/mcp_oauth_preflightpy
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_AgentTarget]]
- 2 edges to [[_COMMUNITY_EncryptedStore]]
- 1 edge to [[_COMMUNITY_AgentShroud Device Pairing Management]]
- 1 edge to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_HTTPConnectProxy]]
- 1 edge to [[_COMMUNITY_Skill Project Management (PM)]]

## Top bridge nodes
- [[TestTelegramTokenRegistryRebuildOnMiss]] - degree 9, connects to 3 communities
- [[telegram_api_proxy()]] - degree 10, connects to 2 communities
- [[.test_client_disconnect_returns_499()]] - degree 4, connects to 2 communities
- [[._mock_request()]] - degree 5, connects to 1 community
- [[_build_telegram_token_registry()]] - degree 3, connects to 1 community