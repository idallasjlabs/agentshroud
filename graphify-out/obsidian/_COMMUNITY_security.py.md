---
type: community
members: 2
---

# security.py

**Members:** 2 nodes

## Members
- [[.remove_role()]] - code - gateway/security/group_rbac.py
- [[Remove a user's role entry from a group (falls back to READ_ONLY).]] - rationale - gateway/security/group_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/securitypy
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_setup-https-proxy.js]]

## Top bridge nodes
- [[.remove_role()]] - degree 2, connects to 1 community