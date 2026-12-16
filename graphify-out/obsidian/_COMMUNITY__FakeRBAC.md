---
type: community
members: 11
---

# _FakeRBAC

**Members:** 11 nodes

## Members
- [[dot-check_permission()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_get_rbac_manager_builds_real_manager()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_is_group_admin_with_teams_config()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_is_group_admin_without_teams_config()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_is_owner_delegates_to_config()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_require_allowed_does_not_raise()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_require_denied_raises_403_with_reason()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[dot-test_require_denied_without_reason_uses_forbidden()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[Minimal RBAC stand-in with controllable check_permission results.]] - rationale - gateway/tests/test_soc_realtime_coverage.py
- [[TestSCLCaller]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[_FakeRBAC]] - code - gateway/tests/test_soc_realtime_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_FakeRBAC
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_socrouter.py]]
- 4 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 1 edge to [[_COMMUNITY_socauth.py]]

## Top bridge nodes
- [[_FakeRBAC]] - degree 12, connects to 3 communities
- [[TestSCLCaller]] - degree 12, connects to 3 communities
- [[dot-test_is_group_admin_with_teams_config()]] - degree 3, connects to 1 community
- [[dot-test_is_group_admin_without_teams_config()]] - degree 3, connects to 1 community
- [[dot-test_is_owner_delegates_to_config()]] - degree 3, connects to 1 community
