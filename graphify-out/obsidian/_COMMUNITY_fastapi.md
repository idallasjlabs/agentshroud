---
type: community
members: 75
---

# fastapi.md

**Members:** 75 nodes

## Members
- [[Auth dependency that uses the app state config._2]] - rationale - gateway/ingest_api/routes/health.py
- [[AuthRequired_3]] - code
- [[Create authentication dependency callable This is a synchronous wrapper that…]] - rationale - gateway/ingest_api/auth.py
- [[Detailed health check endpoint — authentication required. Returns full system…]] - rationale - gateway/ingest_api/routes/health.py
- [[Every content_type an iOS Shortcut can emit is accepted with source=shortcut. -…]] - rationale - gateway/tests/test_security.py
- [[Factory that returns authentication dependency for FastAPI This allows us to…]] - rationale - gateway/ingest_api/auth.py
- [[FastAPI_1]] - document - docs/vault/05 - Dependencies/fastapi.md
- [[Health check endpoint for the AgentShroud Gateway]] - rationale - gateway/ingest_api/routes/health.py
- [[Key FastAPI Features Used]] - document - docs/vault/05 - Dependencies/fastapi.md
- [[Minimal health check endpoint — no authentication required. Returns only basic…]] - rationale - gateway/ingest_api/routes/health.py
- [[Purpose_18]] - document - docs/vault/05 - Dependencies/fastapi.md
- [[Related Notes_22]] - document - docs/vault/05 - Dependencies/fastapi.md
- [[Request_3]] - code
- [[Security and edge case tests for AgentShroud Gateway]] - rationale - gateway/tests/test_security.py
- [[Test PII detection with special characters nearby]] - rationale - gateway/tests/test_security.py
- [[Test auth dependency with invalid auth scheme]] - rationale - gateway/tests/test_auth.py
- [[Test auth dependency with invalid token]] - rationale - gateway/tests/test_auth.py
- [[Test auth dependency with missing Authorization header]] - rationale - gateway/tests/test_auth.py
- [[Test auth dependency with valid token]] - rationale - gateway/tests/test_auth.py
- [[Test content with Unicode characters]] - rationale - gateway/tests/test_security.py
- [[Test content with multiple instances of same PII type]] - rationale - gateway/tests/test_security.py
- [[Test handling of extremely long content (10MB)]] - rationale - gateway/tests/test_security.py
- [[Test handling of malformed metadata]] - rationale - gateway/tests/test_security.py
- [[Test handling of null bytes (potential injection attack)]] - rationale - gateway/tests/test_security.py
- [[Test handling of very large content (1MB+)]] - rationale - gateway/tests/test_security.py
- [[Test overlapping or nested PII patterns]] - rationale - gateway/tests/test_security.py
- [[Test that SQL injection is prevented]] - rationale - gateway/tests/test_security.py
- [[Test that XSS payloads are safely stored]] - rationale - gateway/tests/test_security.py
- [[Test that common false positives are handled]] - rationale - gateway/tests/test_security.py
- [[Test that token verification uses constant-time comparison]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with invalid token]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with valid token]] - rationale - gateway/tests/test_auth.py
- [[Tests for authentication and rate limiting]] - rationale - gateway/tests/test_auth.py
- [[Verify authentication doesn't leak timing information]] - rationale - gateway/tests/test_security.py
- [[Verify token comparison is constant-time]] - rationale - gateway/tests/test_security.py
- [[Verify token using constant-time comparison Uses hmac.compare_digest to prevent…]] - rationale - gateway/ingest_api/auth.py
- [[Where Used]] - document - docs/vault/05 - Dependencies/fastapi.md
- [[asyncio_19]] - code
- [[asyncio_20]] - code
- [[auth_check()]] - code - gateway/ingest_api/auth.py
- [[auth_dep()_2]] - code - gateway/ingest_api/routes/health.py
- [[create_auth_dependency()]] - code - gateway/ingest_api/auth.py
- [[dependency()]] - code - gateway/ingest_api/auth.py
- [[fastapi]] - document - docs/vault/05 - Dependencies/fastapi.md
- [[get_3]] - code
- [[get_auth_dependency()]] - code - gateway/ingest_api/auth.py
- [[health.py]] - code - gateway/ingest_api/routes/health.py
- [[health_check()]] - code - gateway/ingest_api/routes/health.py
- [[health_check_detail()]] - code - gateway/ingest_api/routes/health.py
- [[ingest_apiauth.py]] - code - gateway/ingest_api/auth.py
- [[parametrize_5]] - code
- [[test_auth.py]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_invalid_scheme()]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_invalid_token()]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_missing_header()]] - code - gateway/tests/test_auth.py
- [[test_auth_dependency_valid_token()]] - code - gateway/tests/test_auth.py
- [[test_constant_time_comparison()]] - code - gateway/tests/test_security.py
- [[test_extremely_long_content()]] - code - gateway/tests/test_security.py
- [[test_false_positive_patterns()]] - code - gateway/tests/test_security.py
- [[test_malformed_json_metadata()]] - code - gateway/tests/test_security.py
- [[test_multiple_same_type_pii()]] - code - gateway/tests/test_security.py
- [[test_nested_pii_patterns()]] - code - gateway/tests/test_security.py
- [[test_null_bytes_in_content()]] - code - gateway/tests/test_security.py
- [[test_security.py]] - code - gateway/tests/test_security.py
- [[test_shortcut_content_types_accepted()]] - code - gateway/tests/test_security.py
- [[test_special_characters_in_pii()]] - code - gateway/tests/test_security.py
- [[test_sql_injection_attempt()]] - code - gateway/tests/test_security.py
- [[test_timing_attack_resistance()]] - code - gateway/tests/test_security.py
- [[test_unicode_content()]] - code - gateway/tests/test_security.py
- [[test_verify_token_constant_time()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_invalid()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_valid()]] - code - gateway/tests/test_auth.py
- [[test_very_large_content()]] - code - gateway/tests/test_security.py
- [[test_xss_attempt()]] - code - gateway/tests/test_security.py
- [[verify_token()]] - code - gateway/ingest_api/auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/fastapimd
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_ingest_apimain.py]]
- 9 edges to [[_COMMUNITY_TestConfigValidation]]
- 8 edges to [[_COMMUNITY_RateLimiter]]
- 7 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 5 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 4 edges to [[_COMMUNITY_forward.py]]
- 3 edges to [[_COMMUNITY_api.py]]
- 2 edges to [[_COMMUNITY_StatusResponse]]
- 2 edges to [[_COMMUNITY_version_routes.py]]
- 2 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 1 edge to [[_COMMUNITY_patch]]
- 1 edge to [[_COMMUNITY_decide_approval]]
- 1 edge to [[_COMMUNITY_app]]
- 1 edge to [[_COMMUNITY_require_auth]]
- 1 edge to [[_COMMUNITY_EdgeOAuthService]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_socrouter.py]]
- 1 edge to [[_COMMUNITY_EdgeStore]]
- 1 edge to [[_COMMUNITY_test_edge_fuzz.py]]
- 1 edge to [[_COMMUNITY_test_edge_service_routes.py]]
- 1 edge to [[_COMMUNITY_test_intel_endpoint.py]]
- 1 edge to [[_COMMUNITY_test_main_simple.py]]
- 1 edge to [[_COMMUNITY_test_skill_guard.py]]
- 1 edge to [[_COMMUNITY_dot-from_source]]
- 1 edge to [[_COMMUNITY_test_soc_edge.py]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY__engine]]
- 1 edge to [[_COMMUNITY_dashboard_endpoints.py]]
- 1 edge to [[_COMMUNITY_installer.py]]
- 1 edge to [[_COMMUNITY_management.py]]

## Top bridge nodes
- [[fastapi]] - degree 32, connects to 22 communities
- [[create_auth_dependency()]] - degree 19, connects to 6 communities
- [[ingest_apiauth.py]] - degree 15, connects to 6 communities
- [[health.py]] - degree 13, connects to 5 communities
- [[test_security.py]] - degree 27, connects to 3 communities
