---
type: community
members: 2
---

# Weather Skill

**Members:** 2 nodes

## Members
- [[.test_context_aware_user_id_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[Test context-aware user ID filtering.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Weather_Skill
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]

## Top bridge nodes
- [[.test_context_aware_user_id_filtering()]] - degree 2, connects to 1 community