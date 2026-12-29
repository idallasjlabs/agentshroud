---
type: community
members: 6
---

# FakeProcess

**Members:** 6 nodes

## Members
- [[.get_role()]] - code - gateway/security/group_rbac.py
- [[.is_member_or_higher()]] - code - gateway/security/group_rbac.py
- [[.is_owner()]] - code - gateway/security/group_rbac.py
- [[Return True if user_id is at least a member (member or owner).]] - rationale - gateway/security/group_rbac.py
- [[Return True if user_id is the owner in group_chat_id.]] - rationale - gateway/security/group_rbac.py
- [[Return the GroupRole for user_id in group_chat_id.          Returns GroupRole.RE]] - rationale - gateway/security/group_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/FakeProcess
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_setup-https-proxy.js]]
- 1 edge to [[_COMMUNITY_TestMCPResultEndpoint]]

## Top bridge nodes
- [[.get_role()]] - degree 5, connects to 2 communities
- [[.is_owner()]] - degree 3, connects to 1 community
- [[.is_member_or_higher()]] - degree 3, connects to 1 community