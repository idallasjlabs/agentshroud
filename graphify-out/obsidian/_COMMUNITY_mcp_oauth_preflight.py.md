---
type: community
members: 60
---

# mcp_oauth_preflight.py

**Members:** 60 nodes

## Members
- [[.test_client_disconnect_returns_499()]] - code - gateway/tests/test_security_fixes.py
- [[.test_cookie_not_secure_on_http()]] - code - gateway/tests/test_security_fixes.py
- [[.test_dashboard_bad_cookie_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[.test_dashboard_bad_token_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[.test_dashboard_cookie_auth_serves_html()]] - code - gateway/tests/test_security_fixes.py
- [[.test_dashboard_no_auth_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[.test_dashboard_token_sets_cookie_and_redirects()]] - code - gateway/tests/test_security_fixes.py
- [[.test_json_api_has_cache_control()]] - code - gateway/tests/test_security_fixes.py
- [[.test_status_has_security_headers()]] - code - gateway/tests/test_security_fixes.py
- [[.test_status_returns_current_version()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_rejects_bad_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_rejects_empty_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_rejects_master_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_rejects_no_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_approvals_rejects_bad_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_approvals_rejects_master_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_approvals_rejects_no_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_token_with_bad_cookie_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_token_with_valid_cookie()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_token_without_cookie_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[All API responses should include basic security headers.]] - rationale - gateway/tests/test_security_fixes.py
- [[ClientDisconnect mid-body-read must not crash the gateway process.]] - rationale - gateway/tests/test_security_fixes.py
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
- [[Management WebSocket endpoints should use scoped tokens, not master auth.]] - rationale - gateway/tests/test_security_fixes.py
- [[Sync TestClient for WebSocket tests_1]] - rationale - gateway/tests/test_security_fixes.py
- [[TestDashboardCookieAuth]] - code - gateway/tests/test_security_fixes.py
- [[TestDashboardSecureCookie]] - code - gateway/tests/test_security_fixes.py
- [[TestDashboardWSToken]] - code - gateway/tests/test_security_fixes.py
- [[TestGlobalSecurityHeaders]] - code - gateway/tests/test_security_fixes.py
- [[TestManagementWSTokenScoping]] - code - gateway/tests/test_security_fixes.py
- [[TestTelegramProxyClientDisconnect]] - code - gateway/tests/test_security_fixes.py
- [[TestVersionConsistency]] - code - gateway/tests/test_security_fixes.py
- [[TestWebSocketHandshakeAuth]] - code - gateway/tests/test_security_fixes.py
- [[Version strings should be consistent across the codebase.]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsactivity closes immediately without token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsactivity closes with bad token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsactivity should reject empty token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsactivity should reject master auth token (R3-L4)]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsapprovals closes immediately without token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsapprovals closes with bad token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsapprovals rejects the master auth token -- R3-L4 removed the         mast]] - rationale - gateway/tests/test_security_fixes.py
- [[WebSocket endpoints must validate token during handshake, not first message]] - rationale - gateway/tests/test_security_fixes.py
- [[When body() raises ClientDisconnect the handler returns 499 without crashing.]] - rationale - gateway/tests/test_security_fixes.py
- [[client()_13]] - code - gateway/tests/test_security_fixes.py
- [[sync_client()_1]] - code - gateway/tests/test_security_fixes.py
- [[test_security_fixes.py]] - code - gateway/tests/test_security_fixes.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/mcp_oauth_preflightpy
SORT file.name ASC
```

## Connections to other communities
- 18 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 8 edges to [[_COMMUNITY_test_redteam_probes.py]]
- 4 edges to [[_COMMUNITY_One Shroud Over Every Wire (founding mantra)]]
- 1 edge to [[_COMMUNITY_TestOpenAPIContract]]
- 1 edge to [[_COMMUNITY_.agentsskillsi-crSKILL]]

## Top bridge nodes
- [[TestWebSocketHandshakeAuth]] - degree 12, connects to 3 communities
- [[TestManagementWSTokenScoping]] - degree 9, connects to 3 communities
- [[TestDashboardCookieAuth]] - degree 10, connects to 2 communities
- [[TestDashboardWSToken]] - degree 8, connects to 2 communities
- [[TestGlobalSecurityHeaders]] - degree 7, connects to 2 communities