---
type: community
members: 7
---

# graphify reference: extra exports and benchmark

**Members:** 7 nodes

## Members
- [[._make_proxy()_6]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_400_retry_no_loop()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_400_retry_succeeds_when_text_strippable()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[B1 one-shot 400-retry for unbalanced HTML parse errors.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[First sendMessage returns 400 'can't parse entities'; retry with plain text succ]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Persistent 400 returns the error after exactly one retry (no infinite loop).]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[TestTelegram400Retry]] - code - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/graphify_reference_extra_exports_and_benchmark
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_test_trust_manager.py]]
- 1 edge to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[TestTelegram400Retry]] - degree 9, connects to 2 communities
- [[._make_proxy()_6]] - degree 5, connects to 2 communities