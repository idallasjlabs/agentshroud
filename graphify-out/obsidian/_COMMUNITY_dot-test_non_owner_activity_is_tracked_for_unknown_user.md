---
type: community
members: 4
---

# .test_non_owner_activity_is_tracked_for_unknown_user

**Members:** 4 nodes

## Members
- [[dot-test_non_owner_activity_is_tracked_for_unknown_user()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Unknown non-owner users should still be tracked at gateway level.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[__init__()_11]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[record_activity()]] - code - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_non_owner_activity_is_tracked_for_unknown_user
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY__wrap_response]]
- 1 edge to [[_COMMUNITY_PassthroughPipeline]]
- 1 edge to [[_COMMUNITY_asyncio]]

## Top bridge nodes
- [[dot-test_non_owner_activity_is_tracked_for_unknown_user()]] - degree 9, connects to 3 communities
