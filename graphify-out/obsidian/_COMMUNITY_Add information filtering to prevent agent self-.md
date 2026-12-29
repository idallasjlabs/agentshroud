---
type: community
members: 2
---

# Add information filtering to prevent agent self-

**Members:** 2 nodes

## Members
- [[.test_workspace_internal_path_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[Workspace runtime paths should be redacted.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Add_information_filtering_to_prevent_agent_self-
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]

## Top bridge nodes
- [[.test_workspace_internal_path_filtering()]] - degree 2, connects to 1 community