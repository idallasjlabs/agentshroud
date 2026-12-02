---
type: community
members: 18
---

# Community 709

**Members:** 18 nodes

## Members
- [[._allowed_networks()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[._mock_request()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[.test_miss_debounced_within_rebuild_interval()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[.test_miss_rebuilds_and_recovers_when_secret_becomes_available()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[.test_miss_still_rejected_after_rebuild_if_truly_unknown()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[A genuinely-unregistered token must not be falsely accepted by the rebuild path…]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[A token missing from a stale cached registry is picked up on retry once its…]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[Build the Telegram bot-token → bot_id registry from configured secrets.]] - rationale - gateway/ingest_api/main.py
- [[Proxy Telegram Bot API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Repeated misses within the debounce window must not re-read secrets on every…]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[TestTelegramTokenRegistryRebuildOnMiss]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[Tests for multi-bot Telegram token registry in the gateway route handler. Phase…]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[The token registry is built lazily on the first telegram-api{path} request…]] - rationale - gateway/tests/test_telegram_proxy_multibot.py
- [[_build_telegram_token_registry()]] - code - gateway/ingest_api/main.py
- [[_fake_read_secret()]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[_fake_read_secret()_1]] - code - gateway/tests/test_telegram_proxy_multibot.py
- [[telegram_api_proxy()]] - code - gateway/ingest_api/main.py
- [[test_telegram_proxy_multibot.py]] - code - gateway/tests/test_telegram_proxy_multibot.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_709
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Community 1]]
- 2 edges to [[_COMMUNITY_Community 751]]
- 1 edge to [[_COMMUNITY_Community 27]]
- 1 edge to [[_COMMUNITY_Community 1033]]
- 1 edge to [[_COMMUNITY_Community 16]]
- 1 edge to [[_COMMUNITY_Community 492]]
- 1 edge to [[_COMMUNITY_Community 1177]]
- 1 edge to [[_COMMUNITY_Community 1887]]
- 1 edge to [[_COMMUNITY_Community 2]]
- 1 edge to [[_COMMUNITY_Community 13]]

## Top bridge nodes
- [[test_telegram_proxy_multibot.py]] - degree 10, connects to 6 communities
- [[telegram_api_proxy()]] - degree 11, connects to 3 communities
- [[._mock_request()]] - degree 5, connects to 1 community
- [[_build_telegram_token_registry()]] - degree 3, connects to 1 community