---
type: community
members: 4
---

# alert_dispatcher.py

**Members:** 4 nodes

## Members
- [[SSH host connectivity status.]] - rationale - gateway/web/dashboard_endpoints.py
- [[TCP connect to port 22 to check if host is reachable.]] - rationale - gateway/web/dashboard_endpoints.py
- [[_check_host()]] - code - gateway/web/dashboard_endpoints.py
- [[ssh_hosts()_1]] - code - gateway/web/dashboard_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/alert_dispatcherpy
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_hermesSOUL]]
- 1 edge to [[_COMMUNITY_background.js]]
- 1 edge to [[_COMMUNITY_postmortem]]

## Top bridge nodes
- [[_check_host()]] - degree 4, connects to 2 communities
- [[ssh_hosts()_1]] - degree 4, connects to 2 communities