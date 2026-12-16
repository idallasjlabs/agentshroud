---
type: community
members: 59
---

# create_auth_dependency

**Members:** 59 nodes

## Members
- [[Approval system routes. Human approval system endpoints - approve - Submit…]] - rationale - gateway/ingest_api/routes/approval.py
- [[ApprovalDecision]] - code - gateway/ingest_api/models.py
- [[Approve or reject a pending action Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Auth dependency that uses the app state config.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Auth dependency that uses the app state config._1]] - rationale - gateway/ingest_api/routes/health.py
- [[AuthRequired_1]] - code
- [[Create authentication dependency callable This is a synchronous wrapper that…]] - rationale - gateway/ingest_api/auth.py
- [[Factory that returns authentication dependency for FastAPI This allows us to…]] - rationale - gateway/ingest_api/auth.py
- [[Health check endpoint for the AgentShroud Gateway]] - rationale - gateway/ingest_api/routes/health.py
- [[List all pending approval requests Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Request]] - code
- [[Request_1]] - code
- [[Submit an action for human approval Called by agents when attempting sensitive…]] - rationale - gateway/ingest_api/routes/approval.py
- [[Test auth dependency with invalid auth scheme]] - rationale - gateway/tests/test_auth.py
- [[Test auth dependency with invalid token]] - rationale - gateway/tests/test_auth.py
- [[Test auth dependency with missing Authorization header]] - rationale - gateway/tests/test_auth.py
- [[Test auth dependency with valid token]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter allows requests under limit]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter blocks requests over limit]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter cleans up old requests]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter tracks clients separately]] - rationale - gateway/tests/test_auth.py
- [[Test that token verification uses constant-time comparison]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with invalid token]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with valid token]] - rationale - gateway/tests/test_auth.py
- [[Tests for authentication and rate limiting]] - rationale - gateway/tests/test_auth.py
- [[User's decision on a pending approval request]] - rationale - gateway/ingest_api/models.py
- [[Verify authentication doesn't leak timing information]] - rationale - gateway/tests/test_security.py
- [[Verify token comparison is constant-time]] - rationale - gateway/tests/test_security.py
- [[Verify token using constant-time comparison Uses hmac.compare_digest to prevent…]] - rationale - gateway/ingest_api/auth.py
- [[approval.py]] - code - gateway/ingest_api/routes/approval.py
- [[asyncio_14]] - code
- [[auth_check()]] - code - gateway/ingest_api/auth.py
- [[auth_dep()]] - code - gateway/ingest_api/routes/approval.py
- [[auth_dep()_1]] - code - gateway/ingest_api/routes/health.py
- [[create_auth_dependency()]] - code - gateway/ingest_api/auth.py
- [[decide_approval()]] - code - gateway/ingest_api/routes/approval.py
- [[dependency()]] - code - gateway/ingest_api/auth.py
- [[get_1]] - code
- [[get_auth_dependency()]] - code - gateway/ingest_api/auth.py
- [[health.py]] - code - gateway/ingest_api/routes/health.py
- [[ingest_apiauth.py]] - code - gateway/ingest_api/auth.py
- [[list_pending_approvals()]] - code - gateway/ingest_api/routes/approval.py
- [[post_1]] - code
- [[submit_approval_request()]] - code - gateway/ingest_api/routes/approval.py
- [[test_auth.py]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_invalid_scheme()]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_invalid_token()]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_missing_header()]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_valid_token()]] - code - gateway/tests/test_auth.py
- [[test_constant_time_comparison()]] - code - gateway/tests/test_security.py
- [[test_rate_limiter_allows_requests()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_blocks_excess_requests()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_separate_clients()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_window_cleanup()]] - code - gateway/tests/test_auth.py
- [[test_timing_attack_resistance()]] - code - gateway/tests/test_security.py
- [[test_verify_token_constant_time()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_invalid()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_valid()]] - code - gateway/tests/test_auth.py
- [[verify_token()]] - code - gateway/ingest_api/auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/create_auth_dependency
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_RateLimiter]]
- 6 edges to [[_COMMUNITY_lifespan.py]]
- 5 edges to [[_COMMUNITY_test_dashboard.py]]
- 4 edges to [[_COMMUNITY_ingest_apimain.py]]
- 4 edges to [[_COMMUNITY_test_security.py]]
- 4 edges to [[_COMMUNITY_make_event]]
- 4 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 3 edges to [[_COMMUNITY_AgentTarget]]
- 3 edges to [[_COMMUNITY_StatusResponse]]
- 3 edges to [[_COMMUNITY_test_forward_stream.py]]
- 2 edges to [[_COMMUNITY_test_main_simple.py]]
- 2 edges to [[_COMMUNITY_ApprovalRequest]]
- 2 edges to [[_COMMUNITY_test_main_endpoints.py]]
- 2 edges to [[_COMMUNITY_api.py]]
- 1 edge to [[_COMMUNITY_DataLedger]]
- 1 edge to [[_COMMUNITY_EnhancedApprovalQueue]]
- 1 edge to [[_COMMUNITY_patch]]
- 1 edge to [[_COMMUNITY__engine]]

## Top bridge nodes
- [[approval.py]] - degree 18, connects to 8 communities
- [[ingest_apiauth.py]] - degree 15, connects to 8 communities
- [[health.py]] - degree 13, connects to 7 communities
- [[create_auth_dependency()]] - degree 19, connects to 5 communities
- [[verify_token()]] - degree 12, connects to 3 communities
