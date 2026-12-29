---
type: community
members: 2
---

# Post-v1.0.0 — Deferred

**Members:** 2 nodes

## Members
- [[.test_operational_path_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[Test that internal file paths are filtered.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Post-v100__Deferred
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]

## Top bridge nodes
- [[.test_operational_path_filtering()]] - degree 2, connects to 1 community