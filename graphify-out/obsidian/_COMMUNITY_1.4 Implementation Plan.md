---
type: community
members: 2
---

# 1.4 Implementation Plan

**Members:** 2 nodes

## Members
- [[.test_admin_private_service_data_redacted()]] - code - gateway/tests/test_outbound_filter.py
- [[Admin-private service references should be redacted.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/14_Implementation_Plan
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]

## Top bridge nodes
- [[.test_admin_private_service_data_redacted()]] - degree 2, connects to 1 community