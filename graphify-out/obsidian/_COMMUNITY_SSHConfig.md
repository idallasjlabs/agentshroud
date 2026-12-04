---
type: community
members: 71
---

# SSHConfig

**Members:** 71 nodes

## Members
- [[dot-expand_key_path()]] - code - gateway/ingest_api/ssh_config.py
- [[dot-expand_known_hosts()]] - code - gateway/ingest_api/ssh_config.py
- [[dot-test_client_disconnect_returns_499()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_cookie_not_secure_on_http()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_dashboard_bad_cookie_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_dashboard_bad_token_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_dashboard_cookie_auth_serves_html()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_dashboard_no_auth_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_dashboard_token_sets_cookie_and_redirects()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_json_api_has_cache_control()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_ssh_approval_sanitizes_command_pii()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_ssh_command_uses_strict_checking()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_ssh_disabled_config()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_status_has_security_headers()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_status_returns_current_version()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_strict_host_key_checking_in_source()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_ws_token_with_bad_cookie_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_ws_token_with_valid_cookie()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_ws_token_without_cookie_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[All API responses should include basic security headers.]] - rationale - gateway/tests/test_security_fixes.py
- [[Approval queue details must be PII-sanitized before storage]] - rationale - gateway/tests/test_security_fixes.py
- [[BaseModel_9]] - code
- [[ClientDisconnect mid-body-read must not crash the gateway process.]] - rationale - gateway/tests/test_security_fixes.py
- [[Configuration for a single SSH host]] - rationale - gateway/ingest_api/ssh_config.py
- [[Cookie secure=False on HTTP requests]] - rationale - gateway/tests/test_security_fixes.py
- [[Dashboard cookie secure flag is dynamic based on request scheme]] - rationale - gateway/tests/test_security_fixes.py
- [[Dashboard should set httpOnly cookie and redirect to clean URL]] - rationale - gateway/tests/test_security_fixes.py
- [[Dashboard ws-token endpoint returns token only for cookie-authed sessions]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboard with invalid cookie returns 403]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboard with no auth returns 403]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboard with valid cookie serves HTML_1]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboardws-token with bad cookie returns 403]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboardws-token with valid cookie returns token]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboardws-token without cookie returns 403]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboardtoken=valid sets cookie and redirects to dashboard]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboardtoken=wrong returns 403]] - rationale - gateway/tests/test_security_fixes.py
- [[GET status should include security headers]] - rationale - gateway/tests/test_security_fixes.py
- [[GET status should return current version]] - rationale - gateway/tests/test_security_fixes.py
- [[JSON API responses should have Cache-Control no-store]] - rationale - gateway/tests/test_security_fixes.py
- [[SSH exec requiring approval sanitizes PII in command before storing]] - rationale - gateway/tests/test_security_fixes.py
- [[SSH execute builds command with StrictHostKeyChecking=yes]] - rationale - gateway/tests/test_security_fixes.py
- [[SSHConfig]] - code - gateway/ingest_api/ssh_config.py
- [[SSHHostConfig]] - code - gateway/ingest_api/ssh_config.py
- [[Source code uses StrictHostKeyChecking=yes]] - rationale - gateway/tests/test_security_fixes.py
- [[Test SSH disabled returns 503 (Finding 12)]] - rationale - gateway/tests/test_ssh_proxy.py
- [[TestApprovalQueuePIISanitization]] - code - gateway/tests/test_security_fixes.py
- [[TestDashboardCookieAuth]] - code - gateway/tests/test_security_fixes.py
- [[TestDashboardSecureCookie]] - code - gateway/tests/test_security_fixes.py
- [[TestDashboardWSToken]] - code - gateway/tests/test_security_fixes.py
- [[TestGlobalSecurityHeaders]] - code - gateway/tests/test_security_fixes.py
- [[TestSSHDisabled]] - code - gateway/tests/test_ssh_proxy.py
- [[TestSSHStrictHostKeyChecking]] - code - gateway/tests/test_security_fixes.py
- [[TestTelegramProxyClientDisconnect]] - code - gateway/tests/test_security_fixes.py
- [[TestVersionConsistency]] - code - gateway/tests/test_security_fixes.py
- [[Tests for SSH Proxy module]] - rationale - gateway/tests/test_ssh_proxy.py
- [[Tests for v0.2.0 peer review security fixes Covers - CRITICAL-1 SSH…]] - rationale - gateway/tests/test_security_fixes.py
- [[Top-level SSH proxy configuration]] - rationale - gateway/ingest_api/ssh_config.py
- [[Verify SSH proxy uses StrictHostKeyChecking=yes, not accept-new]] - rationale - gateway/tests/test_security_fixes.py
- [[Version strings should be consistent across the codebase.]] - rationale - gateway/tests/test_security_fixes.py
- [[When body() raises ClientDisconnect the handler returns 499 without crashing.]] - rationale - gateway/tests/test_security_fixes.py
- [[asyncio_74]] - code
- [[field_validator_4]] - code
- [[fixture_117]] - code
- [[mock_create_subprocess()]] - code - gateway/tests/test_security_fixes.py
- [[proxy()_1]] - code - gateway/tests/test_ssh_proxy.py
- [[proxy.py]] - code - gateway/ssh_proxy/proxy.py
- [[ssh_config()_1]] - code - gateway/tests/test_ssh_proxy.py
- [[ssh_config()_2]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[ssh_config.py_2]] - code - gateway/ingest_api/ssh_config.py
- [[test_security_fixes.py]] - code - gateway/tests/test_security_fixes.py
- [[test_ssh_proxy.py]] - code - gateway/tests/test_ssh_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SSHConfig
SORT file.name ASC
```

## Connections to other communities
- 20 edges to [[_COMMUNITY_GatewayConfig]]
- 16 edges to [[_COMMUNITY_SSHProxy]]
- 4 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_SSHResult]]
- 3 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 2 edges to [[_COMMUNITY_AsyncMock]]
- 2 edges to [[_COMMUNITY_app]]
- 2 edges to [[_COMMUNITY_telegram_api_proxy]]
- 1 edge to [[_COMMUNITY_TestManagementWSTokenScoping]]
- 1 edge to [[_COMMUNITY_load_config]]
- 1 edge to [[_COMMUNITY_TestWebSocketHandshakeAuth]]
- 1 edge to [[_COMMUNITY_pydantic]]
- 1 edge to [[_COMMUNITY_lifespan.py]]

## Top bridge nodes
- [[test_security_fixes.py]] - degree 21, connects to 7 communities
- [[proxy.py]] - degree 12, connects to 6 communities
- [[SSHConfig]] - degree 26, connects to 4 communities
- [[ssh_config.py_2]] - degree 8, connects to 3 communities
- [[test_ssh_proxy.py]] - degree 15, connects to 2 communities
