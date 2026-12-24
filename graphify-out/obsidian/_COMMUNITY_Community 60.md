---
type: community
members: 73
---

# Community 60

**Members:** 73 nodes

## Members
- [[NOTE `timeout or host.max_session_seconds` treats 0 as falsy (same]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[.expand_key_path()]] - code - gateway/ingest_api/ssh_config.py
- [[.expand_known_hosts()]] - code - gateway/ingest_api/ssh_config.py
- [[.test_cookie_not_secure_on_http()]] - code - gateway/tests/test_security_fixes.py
- [[.test_json_api_has_cache_control()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ssh_approval_sanitizes_command_pii()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ssh_command_uses_strict_checking()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ssh_disabled_config()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_status_has_security_headers()]] - code - gateway/tests/test_security_fixes.py
- [[.test_status_returns_current_version()]] - code - gateway/tests/test_security_fixes.py
- [[.test_strict_host_key_checking_in_source()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_rejects_bad_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_rejects_no_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_approvals_rejects_bad_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_approvals_rejects_master_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_approvals_rejects_no_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_token_with_bad_cookie_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_token_with_valid_cookie()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_token_without_cookie_returns_403()]] - code - gateway/tests/test_security_fixes.py
- [[All API responses should include basic security headers.]] - rationale - gateway/tests/test_security_fixes.py
- [[Approval queue details must be PII-sanitized before storage]] - rationale - gateway/tests/test_security_fixes.py
- [[ClientDisconnect mid-body-read must not crash the gateway process.]] - rationale - gateway/tests/test_security_fixes.py
- [[Configuration for a single SSH host]] - rationale - gateway/ingest_api/ssh_config.py
- [[Cookie secure=False on HTTP requests]] - rationale - gateway/tests/test_security_fixes.py
- [[Dashboard cookie secure flag is dynamic based on request scheme]] - rationale - gateway/tests/test_security_fixes.py
- [[Dashboard ws-token endpoint returns token only for cookie-authed sessions]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboardws-token with bad cookie returns 403]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboardws-token with valid cookie returns token]] - rationale - gateway/tests/test_security_fixes.py
- [[GET dashboardws-token without cookie returns 403]] - rationale - gateway/tests/test_security_fixes.py
- [[GET status should include security headers]] - rationale - gateway/tests/test_security_fixes.py
- [[GET status should return current version]] - rationale - gateway/tests/test_security_fixes.py
- [[Gap coverage prove the 'content is DATA, not a shell string' design     goal ac]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[JSON API responses should have Cache-Control no-store]] - rationale - gateway/tests/test_security_fixes.py
- [[SSH exec requiring approval sanitizes PII in command before storing]] - rationale - gateway/tests/test_security_fixes.py
- [[SSH execute builds command with StrictHostKeyChecking=yes]] - rationale - gateway/tests/test_security_fixes.py
- [[SSHConfig]] - code - gateway/ingest_api/ssh_config.py
- [[SSHConfig_2]] - code - gateway/tests/test_ssh_proxy.py
- [[SSHHostConfig]] - code - gateway/ingest_api/ssh_config.py
- [[Set up app state and provide TestClient._1]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Source code uses StrictHostKeyChecking=yes]] - rationale - gateway/tests/test_security_fixes.py
- [[Sync TestClient for WebSocket tests_1]] - rationale - gateway/tests/test_security_fixes.py
- [[Test SSH disabled returns 503 (Finding 12)]] - rationale - gateway/tests/test_ssh_proxy.py
- [[TestApprovalQueuePIISanitization]] - code - gateway/tests/test_security_fixes.py
- [[TestDashboardSecureCookie]] - code - gateway/tests/test_security_fixes.py
- [[TestDashboardWSToken]] - code - gateway/tests/test_security_fixes.py
- [[TestGlobalSecurityHeaders]] - code - gateway/tests/test_security_fixes.py
- [[TestSSHDisabled]] - code - gateway/tests/test_ssh_proxy.py
- [[TestSSHStrictHostKeyChecking]] - code - gateway/tests/test_security_fixes.py
- [[TestSSHWriteFileShellMetacharacterContentRoundTrip]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[TestTelegramProxyClientDisconnect]] - code - gateway/tests/test_security_fixes.py
- [[TestVersionConsistency]] - code - gateway/tests/test_security_fixes.py
- [[TestWebSocketHandshakeAuth]] - code - gateway/tests/test_security_fixes.py
- [[Top-level SSH proxy configuration]] - rationale - gateway/ingest_api/ssh_config.py
- [[Verify SSH proxy uses StrictHostKeyChecking=yes, not accept-new]] - rationale - gateway/tests/test_security_fixes.py
- [[Version strings should be consistent across the codebase.]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsactivity closes immediately without token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsactivity closes with bad token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsapprovals closes immediately without token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsapprovals closes with bad token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsapprovals rejects the master auth token -- R3-L4 removed the         mast]] - rationale - gateway/tests/test_security_fixes.py
- [[WebSocket endpoints must validate token during handshake, not first message]] - rationale - gateway/tests/test_security_fixes.py
- [[auth_headers()_4]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[client()_13]] - code - gateway/tests/test_security_fixes.py
- [[client()_18]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[proxy()_2]] - code - gateway/tests/test_ssh_proxy.py
- [[ssh_config()]] - code - gateway/tests/test_ssh_endpoints.py
- [[ssh_config()_1]] - code - gateway/tests/test_ssh_proxy.py
- [[ssh_config()_2]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[ssh_config.py]] - code - gateway/ingest_api/ssh_config.py
- [[sync_client()_1]] - code - gateway/tests/test_security_fixes.py
- [[test_security_fixes.py]] - code - gateway/tests/test_security_fixes.py
- [[test_ssh_proxy.py]] - code - gateway/tests/test_ssh_proxy.py
- [[test_ssh_write_file_endpoint.py]] - code - gateway/tests/test_ssh_write_file_endpoint.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_60
SORT file.name ASC
```

## Connections to other communities
- 38 edges to [[_COMMUNITY_Community 38]]
- 28 edges to [[_COMMUNITY_Community 19]]
- 15 edges to [[_COMMUNITY_Community 141]]
- 9 edges to [[_COMMUNITY_Community 549]]
- 8 edges to [[_COMMUNITY_Community 1239]]
- 6 edges to [[_COMMUNITY_Community 298]]
- 3 edges to [[_COMMUNITY_Community 208]]
- 3 edges to [[_COMMUNITY_Community 2]]
- 3 edges to [[_COMMUNITY_Community 2017]]
- 2 edges to [[_COMMUNITY_Community 489]]
- 2 edges to [[_COMMUNITY_Community 1]]
- 2 edges to [[_COMMUNITY_Community 26]]
- 2 edges to [[_COMMUNITY_Community 301]]
- 2 edges to [[_COMMUNITY_Community 1242]]
- 1 edge to [[_COMMUNITY_Community 585]]
- 1 edge to [[_COMMUNITY_Community 220]]

## Top bridge nodes
- [[SSHConfig]] - degree 60, connects to 14 communities
- [[SSHHostConfig]] - degree 43, connects to 7 communities
- [[test_ssh_write_file_endpoint.py]] - degree 24, connects to 5 communities
- [[TestSSHWriteFileShellMetacharacterContentRoundTrip]] - degree 16, connects to 5 communities
- [[test_security_fixes.py]] - degree 17, connects to 4 communities