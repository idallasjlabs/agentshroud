---
type: community
members: 12
---

# alert_dispatcher.py

**Members:** 12 nodes

## Members
- [[Attach BufferHandler to the root agentshroud logger.]] - rationale - gateway/web/dashboard_endpoints.py
- [[BufferHandler]] - code - gateway/web/dashboard_endpoints.py
- [[Logging handler that pushes records into the LogBuffer.]] - rationale - gateway/web/dashboard_endpoints.py
- [[Proxy statistics (requests allowedblockedflagged).]] - rationale - gateway/web/dashboard_endpoints.py
- [[SSH host connectivity status.]] - rationale - gateway/web/dashboard_endpoints.py
- [[TCP connect to port 22 to check if host is reachable.]] - rationale - gateway/web/dashboard_endpoints.py
- [[_check_host()]] - code - gateway/web/dashboard_endpoints.py
- [[_tcp_check()]] - code - gateway/web/dashboard_endpoints.py
- [[dashboard_endpoints.py]] - code - gateway/web/dashboard_endpoints.py
- [[install_log_handler()]] - code - gateway/web/dashboard_endpoints.py
- [[proxy_status()_1]] - code - gateway/web/dashboard_endpoints.py
- [[ssh_hosts()_1]] - code - gateway/web/dashboard_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/alert_dispatcherpy
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_postmortem]]
- 2 edges to [[_COMMUNITY_hermesSOUL]]
- 2 edges to [[_COMMUNITY_background.js]]
- 1 edge to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_ServiceManager]]
- 1 edge to [[_COMMUNITY_gateway.security.agent_cve_registry]]

## Top bridge nodes
- [[dashboard_endpoints.py]] - degree 12, connects to 5 communities
- [[_check_host()]] - degree 4, connects to 1 community
- [[BufferHandler]] - degree 4, connects to 1 community
- [[install_log_handler()]] - degree 4, connects to 1 community
- [[ssh_hosts()_1]] - degree 4, connects to 1 community