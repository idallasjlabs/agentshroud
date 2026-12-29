---
type: community
members: 5
---

# gateway.security.agent_cve_registry

**Members:** 5 nodes

## Members
- [[.__init__()_231]] - code - gateway/web/dashboard_endpoints.py
- [[LogBuffer]] - code - gateway/web/dashboard_endpoints.py
- [[Ring buffer for recent logaudit entries.]] - rationale - gateway/web/dashboard_endpoints.py
- [[test_log_buffer_ring()]] - code - gateway/tests/test_dashboard_endpoints.py
- [[test_log_buffer_tail()]] - code - gateway/tests/test_dashboard_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/gatewaysecurityagent_cve_registry
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TestKillSwitchScript]]
- 1 edge to [[_COMMUNITY_alert_dispatcher.py]]
- 1 edge to [[_COMMUNITY_postmortem]]
- 1 edge to [[_COMMUNITY_background.js]]

## Top bridge nodes
- [[LogBuffer]] - degree 7, connects to 3 communities
- [[test_log_buffer_ring()]] - degree 2, connects to 1 community
- [[test_log_buffer_tail()]] - degree 2, connects to 1 community