---
type: community
members: 2
---

# .remove_role

**Members:** 2 nodes

## Members
- [[dot-remove_role()]] - code - gateway/security/group_rbac.py
- [[Remove a user's role entry from a group (falls back to READ_ONLY).]] - rationale - gateway/security/group_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/remove_role
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]

## Top bridge nodes
- [[dot-remove_role()]] - degree 2, connects to 1 community
