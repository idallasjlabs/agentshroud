---
type: community
members: 2
---

# TestSSRFDetection

**Members:** 2 nodes

## Members
- [[.test_owner_deny_command_requires_pending_request()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Owner deny should fail closed when target has no pending request.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestSSRFDetection
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_MemoryIntegrityMonitor]]

## Top bridge nodes
- [[.test_owner_deny_command_requires_pending_request()]] - degree 7, connects to 2 communities