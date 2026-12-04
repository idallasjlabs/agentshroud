---
type: community
members: 63
---

# test_main_simple.py

**Members:** 63 nodes

## Members
- [[Approval system routes. Human approval system endpoints - approve - Submit…]] - rationale - gateway/ingest_api/routes/approval.py
- [[ApprovalDecision]] - code - gateway/ingest_api/models.py
- [[Approve or reject a pending action Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Auth dependency that uses the app state config._2]] - rationale - gateway/ingest_api/routes/approval.py
- [[AuthRequired_2]] - code
- [[Catch-all error handler Never leaks stack traces or internal details to client.…]] - rationale - gateway/ingest_api/main.py
- [[Exception_9]] - code
- [[List all pending approval requests Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Request_4]] - code
- [[Simplified unit tests for main.py to achieve 90% coverage Focuses on easily…]] - rationale - gateway/tests/test_main_simple.py
- [[Submit an action for human approval Called by agents when attempting sensitive…]] - rationale - gateway/ingest_api/routes/approval.py
- [[Test ApprovalDecision with valid data]] - rationale - gateway/tests/test_main_simple.py
- [[Test ApprovalRequest with valid data]] - rationale - gateway/tests/test_main_simple.py
- [[Test FastAPI lifespan initialization]] - rationale - gateway/tests/test_main_simple.py
- [[Test ForwardRequest rejects empty content]] - rationale - gateway/tests/test_main_simple.py
- [[Test ForwardRequest rejects invalid source]] - rationale - gateway/tests/test_main_simple.py
- [[Test ForwardRequest with valid data]] - rationale - gateway/tests/test_main_simple.py
- [[Test global exception handler]] - rationale - gateway/tests/test_main_simple.py
- [[Test global exception handler with HTTPException]] - rationale - gateway/tests/test_main_simple.py
- [[Test request logging middleware]] - rationale - gateway/tests/test_main_simple.py
- [[User's decision on a pending approval request]] - rationale - gateway/ingest_api/models.py
- [[approval.py]] - code - gateway/ingest_api/routes/approval.py
- [[asyncio_43]] - code
- [[auth_dep()_3]] - code - gateway/ingest_api/routes/approval.py
- [[decide_approval()]] - code - gateway/ingest_api/routes/approval.py
- [[disconnecting_stream()]] - code - gateway/tests/test_main_simple.py
- [[exception_handler]] - code
- [[get_4]] - code
- [[global_exception_handler()]] - code - gateway/ingest_api/main.py
- [[limit_request_body re-injects a fully-read chunked body and calls downstream.]] - rationale - gateway/tests/test_main_simple.py
- [[limit_request_body rejects chunked bodies over 1MB with 413.]] - rationale - gateway/tests/test_main_simple.py
- [[limit_request_body returns a clean 400 when the client drops mid-upload.…]] - rationale - gateway/tests/test_main_simple.py
- [[list_pending_approvals()]] - code - gateway/ingest_api/routes/approval.py
- [[mock_call_next()]] - code - gateway/tests/test_main_simple.py
- [[mock_call_next()_1]] - code - gateway/tests/test_main_simple.py
- [[mock_call_next()_2]] - code - gateway/tests/test_main_simple.py
- [[mock_call_next()_3]] - code - gateway/tests/test_main_simple.py
- [[mock_call_next()_4]] - code - gateway/tests/test_main_simple.py
- [[mock_call_next_raises()]] - code - gateway/tests/test_main_simple.py
- [[mock_call_next_raises()_1]] - code - gateway/tests/test_main_simple.py
- [[oversized_stream()]] - code - gateway/tests/test_main_simple.py
- [[post_2]] - code
- [[security_headers_middleware adds expected security headers.]] - rationale - gateway/tests/test_main_simple.py
- [[security_headers_middleware re-raises BaseExceptions that are not groups.]] - rationale - gateway/tests/test_main_simple.py
- [[security_headers_middleware returns 500 when anyio BaseExceptionGroup is…]] - rationale - gateway/tests/test_main_simple.py
- [[small_stream()]] - code - gateway/tests/test_main_simple.py
- [[submit_approval_request()]] - code - gateway/ingest_api/routes/approval.py
- [[test_approval_decision_valid()]] - code - gateway/tests/test_main_simple.py
- [[test_approval_request_valid()]] - code - gateway/tests/test_main_simple.py
- [[test_forward_request_valid()]] - code - gateway/tests/test_main_simple.py
- [[test_forward_request_validation_empty_content()]] - code - gateway/tests/test_main_simple.py
- [[test_forward_request_validation_invalid_source()]] - code - gateway/tests/test_main_simple.py
- [[test_global_exception_handler()]] - code - gateway/tests/test_main_simple.py
- [[test_global_exception_handler_http_exception()]] - code - gateway/tests/test_main_simple.py
- [[test_lifespan_initialization()]] - code - gateway/tests/test_main_simple.py
- [[test_limit_request_body_chunked_body_over_limit_rejected()]] - code - gateway/tests/test_main_simple.py
- [[test_limit_request_body_chunked_body_within_limit_passes_through()]] - code - gateway/tests/test_main_simple.py
- [[test_limit_request_body_client_disconnect_returns_clean_response()]] - code - gateway/tests/test_main_simple.py
- [[test_log_requests_middleware()]] - code - gateway/tests/test_main_simple.py
- [[test_main_simple.py]] - code - gateway/tests/test_main_simple.py
- [[test_security_headers_middleware_catches_exception_group()]] - code - gateway/tests/test_main_simple.py
- [[test_security_headers_middleware_normal_response()]] - code - gateway/tests/test_main_simple.py
- [[test_security_headers_middleware_reraises_non_group()]] - code - gateway/tests/test_main_simple.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_main_simplepy
SORT file.name ASC
```

## Connections to other communities
- 22 edges to [[_COMMUNITY_ingest_apimain.py]]
- 7 edges to [[_COMMUNITY_ForwardRequest]]
- 5 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 4 edges to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_BaseModel]]
- 1 edge to [[_COMMUNITY_app]]
- 1 edge to [[_COMMUNITY_lifespan.py]]

## Top bridge nodes
- [[test_main_simple.py]] - degree 26, connects to 4 communities
- [[approval.py]] - degree 18, connects to 4 communities
- [[ApprovalDecision]] - degree 7, connects to 2 communities
- [[submit_approval_request()]] - degree 7, connects to 2 communities
- [[test_lifespan_initialization()]] - degree 5, connects to 2 communities
