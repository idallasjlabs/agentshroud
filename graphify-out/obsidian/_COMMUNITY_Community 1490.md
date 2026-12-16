---
type: community
members: 7
---

# Community 1490

**Members:** 7 nodes

## Members
- [[._cleanup_expired()]] - code - gateway/security/delegation.py
- [[.get_active_delegations()]] - code - gateway/security/delegation.py
- [[.get_delegations_for_user()]] - code - gateway/security/delegation.py
- [[.is_delegated()]] - code - gateway/security/delegation.py
- [[Return True if the user currently holds the delegated privilege.]] - rationale - gateway/security/delegation.py
- [[Return all active delegations held by a specific user.]] - rationale - gateway/security/delegation.py
- [[Return all currently active (non-expired) delegations.]] - rationale - gateway/security/delegation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1490
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Community 1018]]
- 2 edges to [[_COMMUNITY_Community 1320]]
- 1 edge to [[_COMMUNITY_Community 1158]]

## Top bridge nodes
- [[.get_active_delegations()]] - degree 4, connects to 2 communities
- [[.get_delegations_for_user()]] - degree 4, connects to 2 communities
- [[.is_delegated()]] - degree 4, connects to 2 communities
- [[._cleanup_expired()]] - degree 4, connects to 1 community