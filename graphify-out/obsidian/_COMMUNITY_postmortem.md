---
type: community
members: 5
---

# postmortem.md

**Members:** 5 nodes

## Members
- [[.append()_1]] - code - gateway/web/dashboard_endpoints.py
- [[.emit()_1]] - code - gateway/web/dashboard_endpoints.py
- [[.push()_4]] - code - gateway/web/dashboard_endpoints.py
- [[Alert]] - code - gateway/web/dashboard_endpoints.py
- [[LogRecord_3]] - code - gateway/web/dashboard_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/postmortemmd
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_alert_dispatcher.py]]
- 1 edge to [[_COMMUNITY_hermesSOUL]]
- 1 edge to [[_COMMUNITY_gateway.security.agent_cve_registry]]
- 1 edge to [[_COMMUNITY_background.js]]

## Top bridge nodes
- [[.append()_1]] - degree 5, connects to 3 communities
- [[.push()_4]] - degree 3, connects to 1 community
- [[.emit()_1]] - degree 3, connects to 1 community
- [[Alert]] - degree 2, connects to 1 community