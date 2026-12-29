---
type: community
members: 2
---

# TestMultiBotIsolation

**Members:** 2 nodes

## Members
- [[.test_owner_whoami_with_bot_mention_uses_local_notice()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Owner whoami@bot should be normalized and handled locally.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestMultiBotIsolation
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_MemoryIntegrityMonitor]]

## Top bridge nodes
- [[.test_owner_whoami_with_bot_mention_uses_local_notice()]] - degree 7, connects to 2 communities