---
type: community
members: 6
---

# TestApprovalEndpoints

**Members:** 6 nodes

## Members
- [[dot-test_approval_decision()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_approval_queue_list()]] - code - gateway/tests/test_main_endpoints.py
- [[Test approval queue endpoints.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test listing pending approvals.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test making approval decisions.]] - rationale - gateway/tests/test_main_endpoints.py
- [[TestApprovalEndpoints]] - code - gateway/tests/test_main_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestApprovalEndpoints
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_AsyncMock]]
- 2 edges to [[_COMMUNITY_app]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[dot-test_approval_decision()]] - degree 4, connects to 2 communities
- [[dot-test_approval_queue_list()]] - degree 4, connects to 2 communities
- [[TestApprovalEndpoints]] - degree 4, connects to 1 community
