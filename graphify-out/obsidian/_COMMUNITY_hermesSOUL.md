---
type: community
members: 13
---

# hermes/SOUL.md

**Members:** 13 nodes

## Members
- [[.__init__()_230]] - code - gateway/web/dashboard_endpoints.py
- [[.push()_4]] - code - gateway/web/dashboard_endpoints.py
- [[.summary()]] - code - gateway/web/dashboard_endpoints.py
- [[Alert]] - code - gateway/web/dashboard_endpoints.py
- [[Alert counts by severity.]] - rationale - gateway/web/dashboard_endpoints.py
- [[AlertStore]] - code - gateway/web/dashboard_endpoints.py
- [[Proxy statistics (requests allowedblockedflagged).]] - rationale - gateway/web/dashboard_endpoints.py
- [[Simple in-memory alert store. Thread-safe enough for single-process use.]] - rationale - gateway/web/dashboard_endpoints.py
- [[_tcp_check()]] - code - gateway/web/dashboard_endpoints.py
- [[alerts_summary()]] - code - gateway/web/dashboard_endpoints.py
- [[dashboard_endpoints.py]] - code - gateway/web/dashboard_endpoints.py
- [[proxy_status()_1]] - code - gateway/web/dashboard_endpoints.py
- [[test_alert_store_push_and_summary()]] - code - gateway/tests/test_dashboard_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/hermes/SOULmd
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_postmortem]]
- 2 edges to [[_COMMUNITY_alert_dispatcher.py]]
- 2 edges to [[_COMMUNITY_background.js]]
- 1 edge to [[_COMMUNITY_TestKillSwitchScript]]
- 1 edge to [[_COMMUNITY_ServiceManager]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_gateway.security.agent_cve_registry]]

## Top bridge nodes
- [[dashboard_endpoints.py]] - degree 12, connects to 6 communities
- [[AlertStore]] - degree 7, connects to 1 community
- [[.push()_4]] - degree 3, connects to 1 community
- [[test_alert_store_push_and_summary()]] - degree 2, connects to 1 community