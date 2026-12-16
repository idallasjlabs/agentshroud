---
type: community
members: 4
---

# .test_status_endpoint

**Members:** 4 nodes

## Members
- [[dot-test_status_endpoint()]] - code - gateway/tests/test_main_endpoints.py
- [[Test status endpoint.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test basic status endpoint functionality.]] - rationale - gateway/tests/test_main_endpoints.py
- [[TestStatusEndpoint]] - code - gateway/tests/test_main_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_status_endpoint
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_app]]

## Top bridge nodes
- [[dot-test_status_endpoint()]] - degree 4, connects to 2 communities
- [[TestStatusEndpoint]] - degree 3, connects to 1 community
