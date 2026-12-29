---
type: community
members: 5
---

# postmortem.md

**Members:** 5 nodes

## Members
- [[.append()_1]] - code - gateway/web/dashboard_endpoints.py
- [[.emit()_1]] - code - gateway/web/dashboard_endpoints.py
- [[BufferHandler]] - code - gateway/web/dashboard_endpoints.py
- [[LogRecord_3]] - code - gateway/web/dashboard_endpoints.py
- [[Logging handler that pushes records into the LogBuffer.]] - rationale - gateway/web/dashboard_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/postmortemmd
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_hermesSOUL]]
- 1 edge to [[_COMMUNITY_gateway.security.agent_cve_registry]]
- 1 edge to [[_COMMUNITY_background.js]]
- 1 edge to [[_COMMUNITY_alert_dispatcher.py]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]

## Top bridge nodes
- [[.append()_1]] - degree 5, connects to 4 communities
- [[BufferHandler]] - degree 4, connects to 2 communities