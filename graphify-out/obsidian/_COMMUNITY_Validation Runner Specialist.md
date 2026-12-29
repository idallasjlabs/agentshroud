---
type: community
members: 4
---

# Validation Runner Specialist

**Members:** 4 nodes

## Members
- [[.get_private_access_events()]] - code - gateway/proxy/mcp_permissions.py
- [[.get_private_access_summary()]] - code - gateway/proxy/mcp_permissions.py
- [[Aggregate recent private-tool violations for SOC reporting.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Return recent blocked private-tool attempts for auditing.]] - rationale - gateway/proxy/mcp_permissions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Validation_Runner_Specialist
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TestRunningImageResolution]]

## Top bridge nodes
- [[.get_private_access_events()]] - degree 3, connects to 1 community
- [[.get_private_access_summary()]] - degree 3, connects to 1 community