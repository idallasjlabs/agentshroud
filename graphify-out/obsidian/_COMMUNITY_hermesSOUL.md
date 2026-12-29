---
type: community
members: 7
---

# hermes/SOUL.md

**Members:** 7 nodes

## Members
- [[.__init__()_230]] - code - gateway/web/dashboard_endpoints.py
- [[.summary()]] - code - gateway/web/dashboard_endpoints.py
- [[Alert counts by severity.]] - rationale - gateway/web/dashboard_endpoints.py
- [[AlertStore]] - code - gateway/web/dashboard_endpoints.py
- [[Simple in-memory alert store. Thread-safe enough for single-process use.]] - rationale - gateway/web/dashboard_endpoints.py
- [[alerts_summary()]] - code - gateway/web/dashboard_endpoints.py
- [[test_alert_store_push_and_summary()]] - code - gateway/tests/test_dashboard_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/hermes/SOULmd
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_alert_dispatcher.py]]
- 1 edge to [[_COMMUNITY_TestKillSwitchScript]]
- 1 edge to [[_COMMUNITY_postmortem]]
- 1 edge to [[_COMMUNITY_background.js]]

## Top bridge nodes
- [[AlertStore]] - degree 7, connects to 3 communities
- [[alerts_summary()]] - degree 3, connects to 1 community
- [[test_alert_store_push_and_summary()]] - degree 2, connects to 1 community