---
type: community
members: 7
---

# GSDL-715 (silent regression incident)

**Members:** 7 nodes

## Members
- [[_api()]] - code - gateway/soc/static/soc.js
- [[_connectWS()]] - code - gateway/soc/static/soc.js
- [[_delete()]] - code - gateway/soc/static/soc.js
- [[_post()]] - code - gateway/soc/static/soc.js
- [[_put()]] - code - gateway/soc/static/soc.js
- [[_setWSStatus()]] - code - gateway/soc/static/soc.js
- [[_showLoginModal()]] - code - gateway/soc/static/soc.js

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/GSDL-715_silent_regression_incident
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_gateway.security.daily_cve_report]]
- 1 edge to [[_COMMUNITY_Steps]]

## Top bridge nodes
- [[_api()]] - degree 5, connects to 2 communities
- [[_connectWS()]] - degree 4, connects to 1 community
- [[_post()]] - degree 3, connects to 1 community
- [[_put()]] - degree 2, connects to 1 community
- [[_delete()]] - degree 2, connects to 1 community