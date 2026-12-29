---
type: community
members: 2
---

# .complete_task()

**Members:** 2 nodes

## Members
- [[.test_self_diagnose_local_notice_is_deduped_per_update()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Self-diagnose local handler should dedupe repeated delivery of same update_id.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/complete_task
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_MemoryIntegrityMonitor]]

## Top bridge nodes
- [[.test_self_diagnose_local_notice_is_deduped_per_update()]] - degree 7, connects to 2 communities