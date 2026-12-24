---
type: community
members: 4
---

# Community 2048

**Members:** 4 nodes

## Members
- [[.test_initialization_with_config()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_monitor_mode()]] - code - gateway/tests/test_outbound_filter.py
- [[Test filter initializes with custom configuration.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that monitor mode logs but doesn't redact.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_2048
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_Community 881]]
- 2 edges to [[_COMMUNITY_Community 104]]

## Top bridge nodes
- [[.test_initialization_with_config()]] - degree 3, connects to 2 communities
- [[.test_monitor_mode()]] - degree 3, connects to 2 communities