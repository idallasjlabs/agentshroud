---
type: community
members: 72
---

# app

**Members:** 72 nodes

## Members
- [[(method, path) for every non-destructive route declaring a requestBody.]] - rationale - gateway/tests/test_api_contract_fuzz.py
- [[dot-setup_method()_11]] - code - gateway/tests/test_main_endpoints.py
- [[dot-teardown_method()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_404_error()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_clamav_default_target_passes_allowlist()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_clamav_invalid_target_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_discard_blocked_message_not_found_returns_error()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_email_send_routes_through_injectable_service()]] - code - gateway/tests/test_gateway_email_service.py
- [[dot-test_empty_payload_returns_200()]] - code - gateway/tests/test_channel_ownership.py
- [[dot-test_method_not_allowed()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_non_json_body_returns_200()]] - code - gateway/tests/test_channel_ownership.py
- [[dot-test_openscap_default_profile_passes_regex()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_openscap_invalid_profile_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_openscap_semicolon_profile_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_passthrough_status_without_pipeline()]] - code - gateway/tests/test_channel_ownership.py
- [[dot-test_quarantine_summary_counts_inbound_and_outbound()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_release_blocked_outbound_marks_item_released()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_requires_auth()_1]] - code - gateway/tests/test_channel_ownership.py
- [[dot-test_response_has_status_field()]] - code - gateway/tests/test_channel_ownership.py
- [[dot-test_trivy_default_scan_type_passes_allowlist()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_trivy_invalid_scan_type_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[dot-test_valid_payload_returns_200()]] - code - gateway/tests/test_channel_ownership.py
- [[Allowlist validation on ClamAV target, Trivy scan type, OpenSCAP profile.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Authentication dependency for protected endpoints]] - rationale - gateway/ingest_api/main.py
- [[Create a test FastAPI app with version routes.]] - rationale - gateway/tests/test_version_routes.py
- [[Empty payload is handled gracefully (skipped, not error).]] - rationale - gateway/tests/test_channel_ownership.py
- [[Endpoint returns 401 without auth override.]] - rationale - gateway/tests/test_channel_ownership.py
- [[Malformed body is handled defensively (empty dict fallback).]] - rationale - gateway/tests/test_channel_ownership.py
- [[POST emailsend to the owner sends via forward._email_service — proving the…]] - rationale - gateway/tests/test_gateway_email_service.py
- [[Response always includes a 'status' field.]] - rationale - gateway/tests/test_channel_ownership.py
- [[Schema-driven contract fuzzing for the ingestdata-plane API (SCRUM-76).…]] - rationale - gateway/tests/test_api_contract_fuzz.py
- [[Standard Telegram message payload is accepted.]] - rationale - gateway/tests/test_channel_ownership.py
- [[Sync TestClient for WebSocket tests]] - rationale - gateway/tests/test_dashboard.py
- [[Sync TestClient for WebSocket tests_1]] - rationale - gateway/tests/test_security_fixes.py
- [[Test 404 handling for non-existent endpoints.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test 405 handling for wrong HTTP methods.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test error handling across endpoints.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test quarantine management endpoints in main.py.]] - rationale - gateway/tests/test_main_endpoints.py
- [[TestEndpointUsesService]] - code - gateway/tests/test_gateway_email_service.py
- [[TestErrorHandling]] - code - gateway/tests/test_main_endpoints.py
- [[TestQuarantineEndpoints]] - code - gateway/tests/test_main_endpoints.py
- [[TestScanParameterAllowlists]] - code - gateway/tests/test_main_endpoints.py
- [[TestTelegramWebhook]] - code - gateway/tests/test_channel_ownership.py
- [[Tests for P3 Channel Ownership — Telegram webhook + email send. TDD red phase…]] - rationale - gateway/tests/test_channel_ownership.py
- [[Tests that owner-bound email bypasses PII sanitisation. Root cause of the…]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[Without a pipeline configured, status is passthrough (not error).]] - rationale - gateway/tests/test_channel_ownership.py
- [[_deep_nest()]] - code - gateway/tests/test_api_contract_fuzz.py
- [[_fuzzable_endpoints()]] - code - gateway/tests/test_api_contract_fuzz.py
- [[app()]] - code - gateway/tests/test_version_routes.py
- [[auth_dep()_3]] - code - gateway/ingest_api/main.py
- [[bypass_auth()]] - code - gateway/tests/test_channel_ownership.py
- [[bypass_auth()_1]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[client()_3]] - code - gateway/tests/test_api_contract_fuzz.py
- [[client()_4]] - code - gateway/tests/test_channel_ownership.py
- [[client()_5]] - code - gateway/tests/test_dashboard.py
- [[client()_6]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[client()_7]] - code - gateway/tests/test_security_fixes.py
- [[fixture_44]] - code
- [[fixture_45]] - code
- [[fixture_46]] - code
- [[fixture_47]] - code
- [[fixture_48]] - code
- [[parametrize_12]] - code
- [[send()]] - code - gateway/tests/test_gateway_email_service.py
- [[sync_client()]] - code - gateway/tests/test_dashboard.py
- [[sync_client()_1]] - code - gateway/tests/test_security_fixes.py
- [[test_api_contract_fuzz.py]] - code - gateway/tests/test_api_contract_fuzz.py
- [[test_channel_ownership.py]] - code - gateway/tests/test_channel_ownership.py
- [[test_destructive_routes_are_excluded()]] - code - gateway/tests/test_api_contract_fuzz.py
- [[test_email_owner_bypasses_pii.py]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[test_endpoint_survives_adversarial_body()]] - code - gateway/tests/test_api_contract_fuzz.py
- [[test_fuzz_surface_is_nonempty()]] - code - gateway/tests/test_api_contract_fuzz.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/app
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_ingest_apimain.py]]
- 10 edges to [[_COMMUNITY_test_voice_gateway.py]]
- 7 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 5 edges to [[_COMMUNITY_test_forward_routing.py]]
- 4 edges to [[_COMMUNITY_forward.py]]
- 3 edges to [[_COMMUNITY__is_op_reference_allowed]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_asyncio_9]]
- 3 edges to [[_COMMUNITY_mock_stream]]
- 2 edges to [[_COMMUNITY_GatewayEmailService]]
- 2 edges to [[_COMMUNITY_TestEmailSend]]
- 2 edges to [[_COMMUNITY_StreamHead]]
- 2 edges to [[_COMMUNITY_TestForwardEndpoint]]
- 2 edges to [[_COMMUNITY_AgentTarget]]
- 2 edges to [[_COMMUNITY_TestApprovalEndpoints]]
- 2 edges to [[_COMMUNITY_TestGoogleAPIProxy]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_ProxyResult]]
- 1 edge to [[_COMMUNITY_fastapi]]
- 1 edge to [[_COMMUNITY_test_chat_completions_alias.py]]
- 1 edge to [[_COMMUNITY_test_v1_models_synthetic.py]]
- 1 edge to [[_COMMUNITY_fixture_2]]
- 1 edge to [[_COMMUNITY_version_routes.py]]
- 1 edge to [[_COMMUNITY_DataLedger]]
- 1 edge to [[_COMMUNITY_TestOpenAPIContract]]
- 1 edge to [[_COMMUNITY_test_dashboard_endpoints.py]]
- 1 edge to [[_COMMUNITY_asyncio_10]]
- 1 edge to [[_COMMUNITY_hermes_dashboard_ws_proxy]]
- 1 edge to [[_COMMUNITY_dot-test_mcp_proxy_endpoint]]
- 1 edge to [[_COMMUNITY_dot-test_status_endpoint]]
- 1 edge to [[_COMMUNITY_test_main_simple.py]]
- 1 edge to [[_COMMUNITY_test_soc_egress_endpoints.py]]

## Top bridge nodes
- [[app()]] - degree 67, connects to 26 communities
- [[auth_dep()_3]] - degree 17, connects to 5 communities
- [[test_channel_ownership.py]] - degree 9, connects to 3 communities
- [[test_email_owner_bypasses_pii.py]] - degree 8, connects to 3 communities
- [[client()_5]] - degree 4, connects to 2 communities
