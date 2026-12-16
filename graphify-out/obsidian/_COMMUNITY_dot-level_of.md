---
type: community
members: 4
---

# .level_of

**Members:** 4 nodes

## Members
- [[dot-is_suspended()]] - code - gateway/security/progressive_lockdown.py
- [[dot-level_of()]] - code - gateway/security/progressive_lockdown.py
- [[Return True if the principal's session is currently suspended.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return the principal's current level (decay applied); NORMAL if unknown.]] - rationale - gateway/security/progressive_lockdown.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/level_of
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 1 edge to [[_COMMUNITY_test_soc_edge.py]]
- 1 edge to [[_COMMUNITY_dot-escalate_to]]

## Top bridge nodes
- [[dot-level_of()]] - degree 5, connects to 3 communities
- [[dot-is_suspended()]] - degree 3, connects to 1 community
