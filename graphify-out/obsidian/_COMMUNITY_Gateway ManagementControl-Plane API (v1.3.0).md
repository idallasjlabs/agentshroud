---
type: community
members: 89
---

# Gateway Management/Control-Plane API (v1.3.0)

**Members:** 89 nodes

## Members
- [[._gen()]] - code - gateway/tests/test_main_endpoints.py
- [[._patches()]] - code - gateway/tests/test_main_endpoints.py
- [[._run_proxy()]] - code - gateway/tests/test_main_endpoints.py
- [[.setup_method()_8]] - code - gateway/tests/test_main_endpoints.py
- [[.teardown_method()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_404_error()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_alerts_accepted_from_localhost()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_alerts_rejected_from_non_localhost()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_approval_decision()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_approval_queue_list()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_backslash_encoded_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_bots_inventory_matches_the_real_container_name()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_browser_accept_encoding_is_not_forwarded_upstream()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_clamav_default_target_passes_allowlist()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_clamav_invalid_target_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_decoded_body_drops_upstream_encoding_and_recomputes_length()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_discard_blocked_message_not_found_returns_error()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_dotdot_or_backslash_in_query_still_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_dotdot_path_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_encoded_slash_in_query_value_is_allowed()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_encoded_traversal_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_forward_middleware_allowed()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_forward_middleware_blocking()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_forward_middleware_error_handling()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_google_proxy_json_body_passthrough()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_google_proxy_non_json_body_passthrough()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_login_redirect_query_is_forwarded()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_mcp_proxy_endpoint()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_method_not_allowed()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_mixed_case_encoded_rejected()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_multiple_set_cookie_headers_are_not_folded()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_openscap_default_profile_passes_regex()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_openscap_invalid_profile_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_openscap_semicolon_profile_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_proxy_returns_400_on_traversal()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_proxy_returns_400_on_traversal_in_query()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_quarantine_summary_counts_inbound_and_outbound()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_release_blocked_outbound_marks_item_released()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_safe_path_passes()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_status_endpoint()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_trivy_default_scan_type_passes_allowlist()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_trivy_invalid_scan_type_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_undecoded_upstream_encoding_keeps_its_header()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_upstream_200_streams_sse_as_before()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_upstream_400_returns_400_with_body()]] - code - gateway/tests/test_main_endpoints.py
- [[apialerts must reject non-localhost callers (S1 fix).]] - rationale - gateway/tests/test_main_endpoints.py
- [[2026-10-16 a streaming request whose upstream answers 4xx must get that     sta]] - rationale - gateway/tests/test_main_endpoints.py
- [[Allowlist validation on ClamAV target, Trivy scan type, OpenSCAP profile.]] - rationale - gateway/tests/test_main_endpoints.py
- [[First item yielded by proxy_messages_streaming(with_head=True).      Carries the]] - rationale - gateway/proxy/llm_proxy.py
- [[Handler returns ok=True when called from 127.0.0.1.]] - rationale - gateway/tests/test_main_endpoints.py
- [[JSON upstream responses must stay JSON.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Plain-text upstream errors must not turn into gateway 500s.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Regression tests for v1beta proxy response handling.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Same Brotli bug as the Control UI proxy (marvin 2026-12-22) the         browser]] - rationale - gateway/tests/test_main_endpoints.py
- [[StreamHead]] - code - gateway/proxy/llm_proxy.py
- [[Test forward endpoint with middleware integration.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test mcpproxy endpoint.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test status endpoint.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test 404 handling for non-existent endpoints.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test 405 handling for wrong HTTP methods.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test MCP proxy endpoint basic functionality.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test approval queue endpoints.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test basic status endpoint functionality.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test error handling across endpoints.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test listing pending approvals.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test making approval decisions.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test quarantine management endpoints in main.py.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test that middleware allows requests when they pass checks.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test that middleware can block requests with HTTP 403.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test that middleware errors cause requests to be blocked.]] - rationale - gateway/tests/test_main_endpoints.py
- [[TestAlertsLocalhostEnforcement]] - code - gateway/tests/test_main_endpoints.py
- [[TestApprovalEndpoints]] - code - gateway/tests/test_main_endpoints.py
- [[TestErrorHandling]] - code - gateway/tests/test_main_endpoints.py
- [[TestForwardEndpoint]] - code - gateway/tests/test_main_endpoints.py
- [[TestGoogleAPIProxy]] - code - gateway/tests/test_main_endpoints.py
- [[TestHealthCheckDetailBotsInventory]] - code - gateway/tests/test_main_endpoints.py
- [[TestHermesDashboardPathTraversal]] - code - gateway/tests/test_main_endpoints.py
- [[TestHermesDashboardProxyHeaders]] - code - gateway/tests/test_main_endpoints.py
- [[TestMCPProxyEndpoint]] - code - gateway/tests/test_main_endpoints.py
- [[TestQuarantineEndpoints]] - code - gateway/tests/test_main_endpoints.py
- [[TestScanParameterAllowlists]] - code - gateway/tests/test_main_endpoints.py
- [[TestStatusEndpoint]] - code - gateway/tests/test_main_endpoints.py
- [[TestStreamingProxyStatusPropagation]] - code - gateway/tests/test_main_endpoints.py
- [[health_check_detail's per-bot inventory must key the Docker lookup by     each b]] - rationale - gateway/tests/test_main_endpoints.py
- [[hermes_dashboard_proxy must reject traversal sequences before forwarding.]] - rationale - gateway/tests/test_main_endpoints.py
- [[hermes_dashboard_proxy must relay upstream headers header-by-header.      Found]] - rationale - gateway/tests/test_main_endpoints.py
- [[hermes_dashboard_proxy raises HTTPException(400) for traversal in path.]] - rationale - gateway/tests/test_main_endpoints.py
- [[hermes_dashboard_proxy raises HTTPException(400) for traversal in query string.]] - rationale - gateway/tests/test_main_endpoints.py
- [[test_main_endpoints.py]] - code - gateway/tests/test_main_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Gateway_Management/Control-Plane_API_v130
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_Canvas Skill]]
- 12 edges to [[_COMMUNITY_EncryptedStore]]
- 4 edges to [[_COMMUNITY_TrustManager]]
- 3 edges to [[_COMMUNITY_WebProxyConfig]]
- 2 edges to [[_COMMUNITY_TestNetworkValidator]]
- 1 edge to [[_COMMUNITY_PHASE 4 CLEANUP & v0.4.0 RELEASE]]
- 1 edge to [[_COMMUNITY_ledger.py]]
- 1 edge to [[_COMMUNITY_Skill Technical Illustrator (TI)]]
- 1 edge to [[_COMMUNITY_.send()]]

## Top bridge nodes
- [[StreamHead]] - degree 23, connects to 5 communities
- [[.test_forward_middleware_blocking()]] - degree 4, connects to 2 communities
- [[.test_forward_middleware_error_handling()]] - degree 4, connects to 2 communities
- [[.test_alerts_accepted_from_localhost()]] - degree 4, connects to 2 communities
- [[test_main_endpoints.py]] - degree 14, connects to 1 community