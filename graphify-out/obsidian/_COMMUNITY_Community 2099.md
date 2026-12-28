---
type: community
members: 2
---

# Community 2099

**Members:** 2 nodes

## Members
- [[get_activity_summary returns a by_bot breakdown keyed by bot_id.]] - rationale - gateway/tests/test_collaborator_tracker.py
- [[test_get_activity_summary_includes_by_bot()]] - code - gateway/tests/test_collaborator_tracker.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_2099
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_Community 135]]

## Top bridge nodes
- [[test_get_activity_summary_includes_by_bot()]] - degree 2, connects to 1 community