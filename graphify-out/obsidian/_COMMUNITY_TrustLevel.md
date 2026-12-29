---
type: community
members: 14
---

# TrustLevel

**Members:** 14 nodes

## Members
- [[.test_backslash_encoded_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_dotdot_or_backslash_in_query_still_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_dotdot_path_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_encoded_slash_in_query_value_is_allowed()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_encoded_traversal_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_login_redirect_query_is_forwarded()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_mixed_case_encoded_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_proxy_returns_400_on_traversal()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_proxy_returns_400_on_traversal_in_query()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_safe_path_passes()]] - code - gateway/tests/test_main_endpoints.py
- [[TestHermesDashboardPathTraversal]] - code - gateway/tests/test_main_endpoints.py
- [[hermes_dashboard_proxy must reject traversal sequences before forwarding.]] - rationale - gateway/tests/test_main_endpoints.py
- [[hermes_dashboard_proxy raises HTTPException(400) for traversal in path.]] - rationale - gateway/tests/test_main_endpoints.py
- [[hermes_dashboard_proxy raises HTTPException(400) for traversal in query string.]] - rationale - gateway/tests/test_main_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TrustLevel
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_Gateway ManagementControl-Plane API (v1.3.0)]]
- 1 edge to [[_COMMUNITY_Canvas Skill]]

## Top bridge nodes
- [[TestHermesDashboardPathTraversal]] - degree 14, connects to 2 communities
- [[.test_proxy_returns_400_on_traversal()]] - degree 3, connects to 1 community
- [[.test_proxy_returns_400_on_traversal_in_query()]] - degree 3, connects to 1 community