---
type: community
members: 6
---

# TestOwnerGroupContext

**Members:** 6 nodes

## Members
- [[dot-test_owner_allowed_all_tools_in_group()]] - code - gateway/tests/test_group_rbac.py
- [[dot-test_owner_unrestricted_matches_dm_behavior()]] - code - gateway/tests/test_group_rbac.py
- [[Owner group-context check must match standard can_use_tool result.]] - rationale - gateway/tests/test_group_rbac.py
- [[Owner is allowed ALL tools in group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[Owner must have unrestricted access even in group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[TestOwnerGroupContext]] - code - gateway/tests/test_group_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestOwnerGroupContext
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]

## Top bridge nodes
- [[TestOwnerGroupContext]] - degree 4, connects to 1 community
