---
type: community
members: 2
---

# DeniedRequest

**Members:** 2 nodes

## Members
- [[.test_internal_url_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[Test that internal URLs are filtered.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/DeniedRequest
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]

## Top bridge nodes
- [[.test_internal_url_filtering()]] - degree 2, connects to 1 community