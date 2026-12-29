---
type: community
members: 6
---

# Path

**Members:** 6 nodes

## Members
- [[.get_next_trust_level()]] - code - gateway/security/progressive_trust_config.py
- [[.get_previous_trust_level()]] - code - gateway/security/progressive_trust_config.py
- [[.get_trust_level_order()]] - code - gateway/security/progressive_trust_config.py
- [[Get the next trust level for promotion, or None if already at max.]] - rationale - gateway/security/progressive_trust_config.py
- [[Get the previous trust level for demotion, or None if already at min.]] - rationale - gateway/security/progressive_trust_config.py
- [[Get trust levels in ascending order.]] - rationale - gateway/security/progressive_trust_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Path
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 3 edges to [[_COMMUNITY_AgentShroud™ README]]

## Top bridge nodes
- [[.get_trust_level_order()]] - degree 5, connects to 2 communities
- [[.get_next_trust_level()]] - degree 4, connects to 2 communities
- [[.get_previous_trust_level()]] - degree 4, connects to 2 communities