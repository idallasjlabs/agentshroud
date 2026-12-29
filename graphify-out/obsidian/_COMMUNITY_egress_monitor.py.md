---
type: community
members: 7
---

# egress_monitor.py

**Members:** 7 nodes

## Members
- [[.test_non_owner_cannot_view_other_sessions()]] - code - gateway/tests/test_session_manager.py
- [[.test_non_owner_empty_when_no_session()]] - code - gateway/tests/test_session_manager.py
- [[.test_owner_can_access_any_session()]] - code - gateway/tests/test_session_manager.py
- [[.test_owner_can_view_all_sessions()]] - code - gateway/tests/test_session_manager.py
- [[.test_user_can_access_own_session()]] - code - gateway/tests/test_session_manager.py
- [[.test_user_cannot_access_other_session()]] - code - gateway/tests/test_session_manager.py
- [[TestAccessControl_2]] - code - gateway/tests/test_session_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/egress_monitorpy
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_DNSBlocklist]]
- 1 edge to [[_COMMUNITY_FileSandbox]]

## Top bridge nodes
- [[TestAccessControl_2]] - degree 9, connects to 2 communities