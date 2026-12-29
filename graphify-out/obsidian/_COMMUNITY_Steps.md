---
type: community
members: 15
---

# Steps

**Members:** 15 nodes

## Members
- [[_botParam()]] - code - gateway/soc/static/soc.js
- [[_get()]] - code - gateway/soc/static/soc.js
- [[_loadAgentCves()]] - code - gateway/soc/static/soc.js
- [[_loadConfig()]] - code - gateway/soc/static/soc.js
- [[_loadEgress()]] - code - gateway/soc/static/soc.js
- [[_loadScorecard()]] - code - gateway/soc/static/soc.js
- [[_loadServices()]] - code - gateway/soc/static/soc.js
- [[_renderAgentCveTable()]] - code - gateway/soc/static/soc.js
- [[_renderComplianceBadges()]] - code - gateway/soc/static/soc.js
- [[_renderEgressHistory()]] - code - gateway/soc/static/soc.js
- [[_renderEgressRules()]] - code - gateway/soc/static/soc.js
- [[_renderPendingEgress()]] - code - gateway/soc/static/soc.js
- [[_renderScorecard()]] - code - gateway/soc/static/soc.js
- [[_renderServices()]] - code - gateway/soc/static/soc.js
- [[_renderTrivyCveTable()]] - code - gateway/soc/static/soc.js

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Steps
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_gateway.security.daily_cve_report]]
- 7 edges to [[_COMMUNITY_pytest.ini]]
- 2 edges to [[_COMMUNITY_gh-issuesSKILL]]
- 2 edges to [[_COMMUNITY_Community 1545]]
- 1 edge to [[_COMMUNITY_GSDL-715 (silent regression incident)]]

## Top bridge nodes
- [[_get()]] - degree 15, connects to 5 communities
- [[_botParam()]] - degree 9, connects to 3 communities
- [[_loadServices()]] - degree 5, connects to 2 communities
- [[_renderScorecard()]] - degree 4, connects to 2 communities
- [[_loadEgress()]] - degree 6, connects to 1 community