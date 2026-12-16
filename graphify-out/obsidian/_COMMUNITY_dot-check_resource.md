---
type: community
members: 2
---

# .check_resource

**Members:** 2 nodes

## Members
- [[dot-check_resource()]] - code - gateway/security/resource_guard.py
- [[Check if resource usage is allowed for an agent. Args agent_id Unique agent…]] - rationale - gateway/security/resource_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/check_resource
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_ResourceGuard]]

## Top bridge nodes
- [[dot-check_resource()]] - degree 2, connects to 1 community
