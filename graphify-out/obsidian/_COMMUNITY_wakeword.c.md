---
type: community
members: 14
---

# wakeword.c

**Members:** 14 nodes

## Members
- [[.check_permission()_2]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_get_caller_passthrough()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_get_rbac_manager_builds_real_manager()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_is_group_admin_with_teams_config()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_is_group_admin_without_teams_config()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_is_owner_delegates_to_config()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_require_allowed_does_not_raise()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_require_denied_raises_403_with_reason()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_require_denied_without_reason_uses_forbidden()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[Minimal RBAC stand-in with controllable check_permission results.]] - rationale - gateway/tests/test_soc_realtime_coverage.py
- [[Public FastAPI dependency injected by SCL route handlers.]] - rationale - gateway/soc/auth.py
- [[TestSCLCaller]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[_FakeRBAC_2]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[get_caller()]] - code - gateway/soc/auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/wakewordc
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_lifespan.py]]
- 8 edges to [[_COMMUNITY_ingest_apimain.py]]
- 4 edges to [[_COMMUNITY_TrustManager]]

## Top bridge nodes
- [[_FakeRBAC_2]] - degree 17, connects to 2 communities
- [[TestSCLCaller]] - degree 14, connects to 2 communities
- [[get_caller()]] - degree 4, connects to 2 communities
- [[.test_is_group_admin_with_teams_config()]] - degree 4, connects to 2 communities
- [[.test_get_caller_passthrough()]] - degree 4, connects to 2 communities