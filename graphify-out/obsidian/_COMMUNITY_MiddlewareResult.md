---
type: community
members: 36
---

# MiddlewareResult

**Members:** 36 nodes

## Members
- [[dot-_analyze_request_for_rbac()]] - code - gateway/ingest_api/middleware.py
- [[dot-_check_cross_session_access()]] - code - gateway/ingest_api/middleware.py
- [[dot-_check_rbac_permissions()]] - code - gateway/ingest_api/middleware.py
- [[dot-_critical_guard_failure()]] - code - gateway/ingest_api/middleware.py
- [[dot-_enforce_session_isolation()]] - code - gateway/ingest_api/middleware.py
- [[dot-_extract_file_paths()]] - code - gateway/ingest_api/middleware.py
- [[dot-_extract_user_id()_1]] - code - gateway/ingest_api/middleware.py
- [[dot-_is_owner()_1]] - code - gateway/ingest_api/middleware.py
- [[dot-_is_path_allowed_for_user()]] - code - gateway/ingest_api/middleware.py
- [[dot-_is_tool_call_request()]] - code - gateway/ingest_api/middleware.py
- [[dot-process_request()]] - code - gateway/ingest_api/middleware.py
- [[dot-process_tool_result()_1]] - code - gateway/ingest_api/middleware.py
- [[dot-test_defaults()_2]] - code - gateway/tests/test_middleware_coverage.py
- [[dot-test_denied_with_reason()]] - code - gateway/tests/test_middleware_coverage.py
- [[dot-test_forward_middleware_allowed()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_forward_middleware_blocking()]] - code - gateway/tests/test_main_endpoints.py
- [[Analyze request to determine RBAC action, resource, and tool tier.]] - rationale - gateway/ingest_api/middleware.py
- [[Any_79]] - code
- [[Check RBAC permissions for the request.]] - rationale - gateway/ingest_api/middleware.py
- [[Check for unauthorized cross-session access attempts. Implementation note…]] - rationale - gateway/ingest_api/middleware.py
- [[Check if a file path is allowed for a user to access.]] - rationale - gateway/ingest_api/middleware.py
- [[Check if user_id is the system owner via RBAC config (single source of truth).]] - rationale - gateway/ingest_api/middleware.py
- [[Enforce per-user, per-bot session isolation rules. Each (user_id, bot_id) pair…]] - rationale - gateway/ingest_api/middleware.py
- [[Extract potential file paths from message content.]] - rationale - gateway/ingest_api/middleware.py
- [[Extract user ID from request data.]] - rationale - gateway/ingest_api/middleware.py
- [[MiddlewareResult]] - code - gateway/ingest_api/middleware.py
- [[Process request through all middleware modules.]] - rationale - gateway/ingest_api/middleware.py
- [[Process tool result through PII sanitization before it reaches agent Args…]] - rationale - gateway/ingest_api/middleware.py
- [[Result from middleware processing.]] - rationale - gateway/ingest_api/middleware.py
- [[Return True only when the request contains actual tool calls or tool results.…]] - rationale - gateway/ingest_api/middleware.py
- [[Return the name of a failed critical guard, or None if all healthy. Uses…]] - rationale - gateway/ingest_api/middleware.py
- [[Test forward endpoint with middleware integration.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test that middleware allows requests when they pass checks.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test that middleware can block requests with HTTP 403.]] - rationale - gateway/tests/test_main_endpoints.py
- [[TestForwardEndpoint]] - code - gateway/tests/test_main_endpoints.py
- [[TestMiddlewareResult]] - code - gateway/tests/test_middleware_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MiddlewareResult
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_MiddlewareManager]]
- 4 edges to [[_COMMUNITY_TestFullAccessMiddlewareBypass]]
- 3 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_test_file_sandbox_message_gate.py]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_test_middleware_coverage.py]]
- 2 edges to [[_COMMUNITY_app]]
- 2 edges to [[_COMMUNITY_socrouter.py]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY__wrap_response]]
- 1 edge to [[_COMMUNITY_normalize_input]]

## Top bridge nodes
- [[MiddlewareResult]] - degree 20, connects to 6 communities
- [[dot-process_request()]] - degree 15, connects to 3 communities
- [[dot-_analyze_request_for_rbac()]] - degree 7, connects to 3 communities
- [[TestForwardEndpoint]] - degree 6, connects to 2 communities
- [[dot-test_forward_middleware_blocking()]] - degree 5, connects to 2 communities
