---
type: community
members: 6
---

# .get_role

**Members:** 6 nodes

## Members
- [[dot-get_role()]] - code - gateway/security/group_rbac.py
- [[dot-is_member_or_higher()]] - code - gateway/security/group_rbac.py
- [[dot-is_owner()_1]] - code - gateway/security/group_rbac.py
- [[Return True if user_id is at least a member (member or owner).]] - rationale - gateway/security/group_rbac.py
- [[Return True if user_id is the owner in group_chat_id.]] - rationale - gateway/security/group_rbac.py
- [[Return the GroupRole for user_id in group_chat_id. Returns GroupRole.READ_ONLY…]] - rationale - gateway/security/group_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/get_role
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_GroupRole]]

## Top bridge nodes
- [[dot-get_role()]] - degree 5, connects to 2 communities
- [[dot-is_member_or_higher()]] - degree 3, connects to 1 community
- [[dot-is_owner()_1]] - degree 3, connects to 1 community
