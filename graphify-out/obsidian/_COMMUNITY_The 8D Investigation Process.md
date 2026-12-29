---
type: community
members: 13
---

# The 8D Investigation Process

**Members:** 13 nodes

## Members
- [[Test auth dependency with invalid auth scheme]] - rationale - gateway/tests/test_auth.py
- [[Test auth dependency with missing Authorization header]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter allows requests under limit]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter blocks requests over limit]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter cleans up old requests]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter tracks clients separately]] - rationale - gateway/tests/test_auth.py
- [[test_auth.py]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_invalid_scheme()]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_missing_header()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_allows_requests()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_blocks_excess_requests()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_separate_clients()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_window_cleanup()]] - code - gateway/tests/test_auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/The_8D_Investigation_Process
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_test_dashboard.py]]
- 4 edges to [[_COMMUNITY_Any]]
- 3 edges to [[_COMMUNITY_TestOutboundClassifierHelpers]]

## Top bridge nodes
- [[test_auth.py]] - degree 11, connects to 2 communities
- [[test_rate_limiter_allows_requests()]] - degree 3, connects to 1 community
- [[test_rate_limiter_blocks_excess_requests()]] - degree 3, connects to 1 community
- [[test_rate_limiter_separate_clients()]] - degree 3, connects to 1 community
- [[test_rate_limiter_window_cleanup()]] - degree 3, connects to 1 community