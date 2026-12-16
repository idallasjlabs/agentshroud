---
type: community
members: 8
---

# Community 1419

**Members:** 8 nodes

## Members
- [[.test_confirm_required()]] - code - gateway/tests/test_soc_edge.py
- [[.test_disabled_edge_is_503()]] - code - gateway/tests/test_soc_edge.py
- [[.test_killed_vendor_cannot_enroll()]] - code - gateway/tests/test_soc_edge.py
- [[.test_owner_only()]] - code - gateway/tests/test_soc_edge.py
- [[.test_returns_working_code_once_and_never_logs_it()]] - code - gateway/tests/test_soc_edge.py
- [[.test_ttl_capped_at_900()]] - code - gateway/tests/test_soc_edge.py
- [[.test_vendor_must_exist_and_be_enabled()]] - code - gateway/tests/test_soc_edge.py
- [[TestEdgeEnroll]] - code - gateway/tests/test_soc_edge.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1419
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_Community 1418]]
- 1 edge to [[_COMMUNITY_Community 3]]

## Top bridge nodes
- [[TestEdgeEnroll]] - degree 8, connects to 1 community
- [[.test_owner_only()]] - degree 2, connects to 1 community