---
type: community
members: 8
---

# FakeCaller

**Members:** 8 nodes

## Members
- [[dot-__init__()_44]] - code - gateway/tests/test_soc_edge.py
- [[dot-is_owner()]] - code - gateway/tests/test_soc_edge.py
- [[dot-require()]] - code - gateway/tests/test_soc_edge.py
- [[dot-test_rbac_denial_is_403()]] - code - gateway/tests/test_soc_edge.py
- [[dot-test_requires_manage_and_owner()]] - code - gateway/tests/test_soc_edge.py
- [[dot-test_unkill_owner_only()]] - code - gateway/tests/test_soc_edge.py
- [[FakeCaller]] - code - gateway/tests/test_soc_edge.py
- [[RBAC is recorded, not enforced; owner is switchable.]] - rationale - gateway/tests/test_soc_edge.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/FakeCaller
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TestEdgeKill]]
- 2 edges to [[_COMMUNITY_test_soc_edge.py]]
- 1 edge to [[_COMMUNITY_TestEdgeEnroll]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_TestAgentsRegistry]]

## Top bridge nodes
- [[FakeCaller]] - degree 11, connects to 3 communities
- [[dot-test_rbac_denial_is_403()]] - degree 2, connects to 1 community
- [[dot-test_requires_manage_and_owner()]] - degree 2, connects to 1 community
- [[dot-test_unkill_owner_only()]] - degree 2, connects to 1 community
