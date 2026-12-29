---
type: community
members: 7
---

# Community 1663

**Members:** 7 nodes

## Members
- [[.get_lifecycle_status()]] - code - gateway/security/memory_lifecycle.py
- [[.get_recent_actions()]] - code - gateway/security/memory_lifecycle.py
- [[.get_recent_threats()]] - code - gateway/security/memory_lifecycle.py
- [[Any_55]] - code - gateway/security/memory_lifecycle.py
- [[Get current lifecycle management status.]] - rationale - gateway/security/memory_lifecycle.py
- [[Get retention actions taken in the last N hours.]] - rationale - gateway/security/memory_lifecycle.py
- [[Get threats detected in the last N hours.]] - rationale - gateway/security/memory_lifecycle.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1663
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_Community 0]]
- 2 edges to [[_COMMUNITY_Community 308]]
- 1 edge to [[_COMMUNITY_Community 886]]

## Top bridge nodes
- [[.get_recent_threats()]] - degree 4, connects to 2 communities
- [[.get_recent_actions()]] - degree 4, connects to 2 communities
- [[.get_lifecycle_status()]] - degree 5, connects to 1 community
- [[Any_55]] - degree 2, connects to 1 community