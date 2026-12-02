---
type: community
members: 65
---

# Community 71

**Members:** 65 nodes

## Members
- [[._check_cross_session_access()]] - code - gateway/ingest_api/middleware.py
- [[._check_rbac_permissions()]] - code - gateway/ingest_api/middleware.py
- [[._critical_guard_failure()]] - code - gateway/ingest_api/middleware.py
- [[._enforce_session_isolation()]] - code - gateway/ingest_api/middleware.py
- [[._extract_file_paths()]] - code - gateway/ingest_api/middleware.py
- [[._extract_user_id()]] - code - gateway/ingest_api/middleware.py
- [[._is_owner()]] - code - gateway/ingest_api/middleware.py
- [[._is_path_allowed_for_user()]] - code - gateway/ingest_api/middleware.py
- [[._is_tool_call_request()]] - code - gateway/ingest_api/middleware.py
- [[._record_guard_init_failure()]] - code - gateway/ingest_api/middleware.py
- [[.close()]] - code - gateway/ingest_api/middleware.py
- [[.filter_outbound_response()]] - code - gateway/ingest_api/middleware.py
- [[.get_alert_dispatcher()]] - code - gateway/ingest_api/middleware.py
- [[.get_dns_filter()]] - code - gateway/ingest_api/middleware.py
- [[.get_drift_detector()]] - code - gateway/ingest_api/middleware.py
- [[.get_enhanced_tool_sanitizer()]] - code - gateway/ingest_api/middleware.py
- [[.get_killswitch_monitor()]] - code - gateway/ingest_api/middleware.py
- [[.get_multi_turn_tracker()]] - code - gateway/ingest_api/middleware.py
- [[.get_network_validator()]] - code - gateway/ingest_api/middleware.py
- [[.get_output_canary()]] - code - gateway/ingest_api/middleware.py
- [[.get_rbac_manager()]] - code - gateway/ingest_api/middleware.py
- [[.get_tool_chain_analyzer()]] - code - gateway/ingest_api/middleware.py
- [[.process_request()]] - code - gateway/ingest_api/middleware.py
- [[.process_tool_result()]] - code - gateway/ingest_api/middleware.py
- [[.scan_tool_result()]] - code - gateway/ingest_api/middleware.py
- [[.setup_method()]] - code - gateway/tests/test_rbac.py
- [[.test_all_module_attrs_exist_after_init()]] - code - gateway/tests/test_docs_accuracy.py
- [[.test_defaults()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_denied_with_reason()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_endpoint_reports_no_key_collisions_and_high_total()]] - code - gateway/tests/test_docs_accuracy.py
- [[.test_full_init_success_and_getters()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_init_all_modules_fail_falls_back_to_none()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_manage_modules_endpoint_uses_the_same_registry()]] - code - gateway/tests/test_docs_accuracy.py
- [[.test_middleware_set_config()]] - code - gateway/tests/test_tool_result_pii.py
- [[Any]] - code
- [[Check RBAC permissions for the request.]] - rationale - gateway/ingest_api/middleware.py
- [[Check for unauthorized cross-session access attempts. Implementation note…]] - rationale - gateway/ingest_api/middleware.py
- [[Check if a file path is allowed for a user to access.]] - rationale - gateway/ingest_api/middleware.py
- [[Check if user_id is the system owner via RBAC config (single source of truth).]] - rationale - gateway/ingest_api/middleware.py
- [[Enforce per-user, per-bot session isolation rules. Each (user_id, bot_id) pair…]] - rationale - gateway/ingest_api/middleware.py
- [[Exception]] - code
- [[Execute the real endpoint against a fully-populated app_state and verify it…]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Extract potential file paths from message content.]] - rationale - gateway/ingest_api/middleware.py
- [[Extract user ID from request data.]] - rationale - gateway/ingest_api/middleware.py
- [[Filter outbound response to remove sensitive XML and path information. Args…]] - rationale - gateway/ingest_api/middleware.py
- [[Get the RBAC manager for external access.]] - rationale - gateway/ingest_api/middleware.py
- [[Manages the P1 security middleware modules.]] - rationale - gateway/ingest_api/middleware.py
- [[MiddlewareManager]] - code - gateway/ingest_api/middleware.py
- [[MiddlewareResult]] - code - gateway/ingest_api/middleware.py
- [[Process request through all middleware modules.]] - rationale - gateway/ingest_api/middleware.py
- [[Process tool result through PII sanitization before it reaches agent Args…]] - rationale - gateway/ingest_api/middleware.py
- [[Record a guard __init__ exception so the request path can fail closed. For…]] - rationale - gateway/ingest_api/middleware.py
- [[Result from middleware processing.]] - rationale - gateway/ingest_api/middleware.py
- [[Return True only when the request contains actual tool calls or tool results.…]] - rationale - gateway/ingest_api/middleware.py
- [[Return the name of a failed critical guard, or None if all healthy. Uses…]] - rationale - gateway/ingest_api/middleware.py
- [[Scan tool result for injection attempts and return sanitized content. Args…]] - rationale - gateway/ingest_api/middleware.py
- [[Set up test environment.]] - rationale - gateway/tests/test_rbac.py
- [[Shutdown middleware background tasks cleanly.]] - rationale - gateway/ingest_api/middleware.py
- [[Test middleware configuration setup]] - rationale - gateway/tests/test_tool_result_pii.py
- [[TestInit]] - code - gateway/tests/test_middleware_coverage.py
- [[TestManageModulesEndpointAccuracy]] - code - gateway/tests/test_docs_accuracy.py
- [[TestMiddlewareResult]] - code - gateway/tests/test_middleware_coverage.py
- [[The endpoint's P1 section must be generated from ALL_MODULE_ATTRS, not a…]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Verify managemodules enumerates every module MiddlewareManager wires.…]] - rationale - gateway/tests/test_docs_accuracy.py
- [[asyncio]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_71
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_Community 0]]
- 8 edges to [[_COMMUNITY_Community 5]]
- 5 edges to [[_COMMUNITY_Community 8]]
- 5 edges to [[_COMMUNITY_Community 25]]
- 5 edges to [[_COMMUNITY_Community 585]]
- 4 edges to [[_COMMUNITY_Community 302]]
- 4 edges to [[_COMMUNITY_Community 45]]
- 3 edges to [[_COMMUNITY_Community 54]]
- 3 edges to [[_COMMUNITY_Community 1]]
- 3 edges to [[_COMMUNITY_Community 135]]
- 3 edges to [[_COMMUNITY_Community 7]]
- 3 edges to [[_COMMUNITY_Community 586]]
- 2 edges to [[_COMMUNITY_Community 78]]
- 2 edges to [[_COMMUNITY_Community 56]]
- 2 edges to [[_COMMUNITY_Community 30]]
- 2 edges to [[_COMMUNITY_Community 34]]
- 2 edges to [[_COMMUNITY_Community 107]]
- 2 edges to [[_COMMUNITY_Community 74]]
- 2 edges to [[_COMMUNITY_Community 41]]
- 2 edges to [[_COMMUNITY_Community 1405]]
- 1 edge to [[_COMMUNITY_Community 18]]
- 1 edge to [[_COMMUNITY_Community 38]]
- 1 edge to [[_COMMUNITY_Community 453]]
- 1 edge to [[_COMMUNITY_Community 1017]]
- 1 edge to [[_COMMUNITY_Community 575]]
- 1 edge to [[_COMMUNITY_Community 6]]
- 1 edge to [[_COMMUNITY_Community 95]]
- 1 edge to [[_COMMUNITY_Community 67]]
- 1 edge to [[_COMMUNITY_Community 111]]
- 1 edge to [[_COMMUNITY_Community 23]]
- 1 edge to [[_COMMUNITY_Community 458]]
- 1 edge to [[_COMMUNITY_Community 343]]
- 1 edge to [[_COMMUNITY_Community 489]]
- 1 edge to [[_COMMUNITY_Community 396]]
- 1 edge to [[_COMMUNITY_Community 61]]
- 1 edge to [[_COMMUNITY_Community 544]]
- 1 edge to [[_COMMUNITY_Community 57]]
- 1 edge to [[_COMMUNITY_Community 105]]
- 1 edge to [[_COMMUNITY_Community 85]]
- 1 edge to [[_COMMUNITY_Community 147]]
- 1 edge to [[_COMMUNITY_Community 517]]
- 1 edge to [[_COMMUNITY_Community 490]]
- 1 edge to [[_COMMUNITY_Community 62]]
- 1 edge to [[_COMMUNITY_Community 945]]
- 1 edge to [[_COMMUNITY_Community 621]]
- 1 edge to [[_COMMUNITY_Community 668]]
- 1 edge to [[_COMMUNITY_Community 401]]
- 1 edge to [[_COMMUNITY_Community 323]]
- 1 edge to [[_COMMUNITY_Community 278]]
- 1 edge to [[_COMMUNITY_Community 81]]

## Top bridge nodes
- [[MiddlewareManager]] - degree 113, connects to 45 communities
- [[MiddlewareResult]] - degree 20, connects to 7 communities
- [[.process_request()]] - degree 15, connects to 2 communities
- [[TestManageModulesEndpointAccuracy]] - degree 8, connects to 2 communities
- [[Any]] - degree 8, connects to 1 community