---
type: community
members: 4
---

# Community 719

**Members:** 4 nodes

## Members
- [[Fallback minimal dashboard when template file is missing.]] - rationale - gateway/soc/router.py
- [[Serve the unified SOC web dashboard.]] - rationale - gateway/soc/router.py
- [[_minimal_dashboard_html()]] - code - gateway/soc/router.py
- [[soc_dashboard()]] - code - gateway/soc/router.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_719
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[soc_dashboard()]] - degree 4, connects to 2 communities
- [[_minimal_dashboard_html()]] - degree 3, connects to 1 community