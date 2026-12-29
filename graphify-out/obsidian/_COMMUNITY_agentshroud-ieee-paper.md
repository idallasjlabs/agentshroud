---
type: community
members: 4
---

# agentshroud-ieee-paper.md

**Members:** 4 nodes

## Members
- [[.get_private_redaction_events()]] - code - gateway/proxy/mcp_permissions.py
- [[.get_private_redaction_summary()]] - code - gateway/proxy/mcp_permissions.py
- [[Aggregate recent private-data redaction events.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Return recent private-data redaction events.]] - rationale - gateway/proxy/mcp_permissions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/agentshroud-ieee-papermd
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TestRunningImageResolution]]

## Top bridge nodes
- [[.get_private_redaction_events()]] - degree 3, connects to 1 community
- [[.get_private_redaction_summary()]] - degree 3, connects to 1 community