---
type: community
members: 6
---

# TestGoogleAPIProxy

**Members:** 6 nodes

## Members
- [[dot-test_google_proxy_json_body_passthrough()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_google_proxy_non_json_body_passthrough()]] - code - gateway/tests/test_main_endpoints.py
- [[JSON upstream responses must stay JSON.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Plain-text upstream errors must not turn into gateway 500s.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Regression tests for v1beta proxy response handling.]] - rationale - gateway/tests/test_main_endpoints.py
- [[TestGoogleAPIProxy]] - code - gateway/tests/test_main_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestGoogleAPIProxy
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_AsyncMock]]
- 2 edges to [[_COMMUNITY_app]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[dot-test_google_proxy_json_body_passthrough()]] - degree 4, connects to 2 communities
- [[dot-test_google_proxy_non_json_body_passthrough()]] - degree 4, connects to 2 communities
- [[TestGoogleAPIProxy]] - degree 4, connects to 1 community
