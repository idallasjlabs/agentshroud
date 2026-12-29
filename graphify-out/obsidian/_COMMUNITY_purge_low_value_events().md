---
type: community
members: 2
---

# purge_low_value_events()

**Members:** 2 nodes

## Members
- [[.test_admin_private_service_data_redacted()]] - code - gateway/tests/test_outbound_filter.py
- [[Admin-private service references should be redacted.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/purge_low_value_events
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]

## Top bridge nodes
- [[.test_admin_private_service_data_redacted()]] - degree 2, connects to 1 community