---
type: community
members: 136
---

# MCPPermissionManager

**Members:** 136 nodes

## Members
- [[dot-__ge__()]] - code - gateway/proxy/mcp_config.py
- [[dot-__gt__()]] - code - gateway/proxy/mcp_config.py
- [[dot-__init__()_84]] - code - gateway/proxy/mcp_permissions.py
- [[dot-__init__()_85]] - code - gateway/proxy/mcp_proxy.py
- [[dot-__init__()_86]] - code - gateway/proxy/mcp_proxy.py
- [[dot-__init__()_87]] - code - gateway/proxy/mcp_proxy.py
- [[dot-__init__()_88]] - code - gateway/proxy/mcp_proxy.py
- [[dot-__init__()_89]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-__le__()]] - code - gateway/proxy/mcp_config.py
- [[dot-__lt__()]] - code - gateway/proxy/mcp_config.py
- [[dot-_load_privacy_policy()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-_recompile_private_data_patterns()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-_record_private_access_attempt()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-check_agent_server_access()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-check_all()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-check_rate_limit()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-check_tool_parameters()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-check_tool_permission()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-from_dict()_4]] - code - gateway/proxy/mcp_config.py
- [[dot-get_or_create()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-get_privacy_policy_status()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-get_private_access_events()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-get_private_access_summary()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-get_private_data_patterns()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-get_private_redaction_events()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-get_private_redaction_summary()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-get_trust_level()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-infer_permission_level()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-is_running()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-kill()_1]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-level_value()]] - code - gateway/proxy/mcp_config.py
- [[dot-record_private_data_redaction()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-remove()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-set_trust_level()]] - code - gateway/proxy/mcp_permissions.py
- [[dot-stop()_3]] - code - gateway/proxy/mcp_proxy.py
- [[dot-stop()_4]] - code - gateway/proxy/mcp_proxy.py
- [[dot-stop_all()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-terminate()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_admin_ge_read()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_execute_lt_admin()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_from_dict_basic()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_from_dict_defaults()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_from_dict_http_transport()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_get_or_create_by_transport_and_caching()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_level_values()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_missing_aiohttp_raises_runtime_error()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_read_le_read()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_read_lt_write()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_send_request_and_session_reuse()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_start_send_and_stop()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_start_without_env_passes_none()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_stop_all_clears_pool()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_stop_kills_on_wait_timeout()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_trust_0_read_only()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_trust_1_write()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_trust_2_execute()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_trust_3_admin()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-test_write_lt_execute()]] - code - gateway/tests/test_mcp_permissions.py
- [[dot-wait()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[AgentShroud Proxy — security pipeline for all OpenClaw traffic.]] - rationale - gateway/proxy/__init__.py
- [[Aggregate recent private-data redaction events.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Aggregate recent private-tool violations for SOC reporting.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Any_31]] - code
- [[Audit signal for blocked admin-private tool access attempts.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Audit signal when admin-private data is redacted from tool results.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Block non-owner tool calls that reference admin-private data pathscontent.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Check and update rate limits for a tool call. Returns allowed=True and…]] - rationale - gateway/proxy/mcp_permissions.py
- [[Check if an agent can access a server at all.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Check if an agent can call a specific tool. Default-allow only blocks if trust…]] - rationale - gateway/proxy/mcp_permissions.py
- [[Compile private data patterns once for efficient repeated use.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Configuration for a specific MCP tool.]] - rationale - gateway/proxy/mcp_config.py
- [[Configuration for an MCP server.]] - rationale - gateway/proxy/mcp_config.py
- [[ConnectionPool]] - code - gateway/proxy/mcp_proxy.py
- [[Coverage tests for gatewayproxymcp_proxy.py. Targets the branches not…]] - rationale - gateway/tests/test_mcp_proxy_coverage.py
- [[Enum_19]] - code
- [[FakeProcess]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[Get existing connection or create a new one.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Get trust level, defaulting to 1 (write) for unknown agents.]] - rationale - gateway/proxy/mcp_permissions.py
- [[HttpSseConnection]] - code - gateway/proxy/mcp_proxy.py
- [[Infer the permission level needed for a tool based on its name. Checks explicit…]] - rationale - gateway/proxy/mcp_permissions.py
- [[Load optional admin-private tool patterns from policy file.]] - rationale - gateway/proxy/mcp_permissions.py
- [[MCPPermissionManager]] - code - gateway/proxy/mcp_permissions.py
- [[MCPProxyConfig]] - code - gateway/proxy/mcp_config.py
- [[MCPServerConfig]] - code - gateway/proxy/mcp_config.py
- [[MCPToolConfig]] - code - gateway/proxy/mcp_config.py
- [[MCPTransport]] - code - gateway/proxy/mcp_config.py
- [[Manages a stdio connection to an MCP server process.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Manages an HTTPSSE connection to an MCP server.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Manages permissions for MCP tool calls. Default-allow philosophy tools work…]] - rationale - gateway/proxy/mcp_permissions.py
- [[Parse config from a dictionary (e.g. loaded from YAML).]] - rationale - gateway/proxy/mcp_config.py
- [[PermissionCheck]] - code - gateway/proxy/mcp_permissions.py
- [[PermissionLevel]] - code - gateway/proxy/mcp_config.py
- [[Pool of connections to MCP servers.]] - rationale - gateway/proxy/mcp_proxy.py
- [[PrivateAccessAttempt]] - code - gateway/proxy/mcp_permissions.py
- [[PrivateRedactionEvent]] - code - gateway/proxy/mcp_permissions.py
- [[ProxyResult]] - code - gateway/proxy/mcp_proxy.py
- [[RateLimitEntry]] - code - gateway/proxy/mcp_permissions.py
- [[Record admin-private data redaction event for compliance audit.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Record blocked private-tool access attempts for SOCaudit views.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Result of a permission check.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Result of proxying an MCP tool call.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Return configured admin-private data redaction patterns.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Return privacy policy file load status for dashboardaudit APIs.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Return recent blocked private-tool attempts for auditing.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Return recent private-data redaction events.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Run all permission checks in order. Returns first failure or final success.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Set trust level for an agent.]] - rationale - gateway/proxy/mcp_permissions.py
- [[Stand-in for asyncio.subprocess.Process — no real child process.]] - rationale - gateway/tests/test_mcp_proxy_coverage.py
- [[StdioConnection]] - code - gateway/proxy/mcp_proxy.py
- [[Stop the MCP server process.]] - rationale - gateway/proxy/mcp_proxy.py
- [[TestConfigParsing]] - code - gateway/tests/test_mcp_proxy.py
- [[TestConnectionPool]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[TestHttpSseConnection]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[TestPermissionLevel]] - code - gateway/tests/test_mcp_permissions.py
- [[TestStdioConnection]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[TestTrustMapping]] - code - gateway/tests/test_mcp_permissions.py
- [[Tests for MCP permission system.]] - rationale - gateway/tests/test_mcp_permissions.py
- [[Top-level MCP proxy configuration.]] - rationale - gateway/proxy/mcp_config.py
- [[Track rate limit state for a tool+agent combo.]] - rationale - gateway/proxy/mcp_permissions.py
- [[_walk()]] - code - gateway/proxy/mcp_permissions.py
- [[config()_2]] - code - gateway/tests/test_mcp_permissions.py
- [[config()_3]] - code - gateway/tests/test_mcp_proxy.py
- [[fake_exec()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[fake_exec()_1]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[fake_exec()_2]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[fixture_59]] - code
- [[make_config()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[mcp_audit.py]] - code - gateway/proxy/mcp_audit.py
- [[mcp_config.py_2]] - code - gateway/proxy/mcp_config.py
- [[mcp_permissions.py]] - code - gateway/proxy/mcp_permissions.py
- [[mcp_proxy.py]] - code - gateway/proxy/mcp_proxy.py
- [[mgr()_2]] - code - gateway/tests/test_mcp_permissions.py
- [[proxy__init__.py]] - code - gateway/proxy/__init__.py
- [[str_7]] - code
- [[test_mcp_permissions.py]] - code - gateway/tests/test_mcp_permissions.py
- [[test_mcp_proxy_coverage.py]] - code - gateway/tests/test_mcp_proxy_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MCPPermissionManager
SORT file.name ASC
```

## Connections to other communities
- 38 edges to [[_COMMUNITY_MCPToolCall]]
- 14 edges to [[_COMMUNITY_make_proxy]]
- 12 edges to [[_COMMUNITY_MCPInspector]]
- 7 edges to [[_COMMUNITY_MCPAuditTrail]]
- 6 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_lifespan]]
- 4 edges to [[_COMMUNITY_TestToolPermission]]
- 4 edges to [[_COMMUNITY_RBACConfig]]
- 4 edges to [[_COMMUNITY_dot-_extract_egress_targets]]
- 3 edges to [[_COMMUNITY_TestMCPProxyEndpoint]]
- 3 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 3 edges to [[_COMMUNITY_TestMCPResultEndpoint]]
- 2 edges to [[_COMMUNITY_TestInferPermission]]
- 2 edges to [[_COMMUNITY_dot-_fake_aiohttp]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_TestServerAccess]]
- 1 edge to [[_COMMUNITY_TestCheckAll]]
- 1 edge to [[_COMMUNITY_TestTrustLevels]]
- 1 edge to [[_COMMUNITY_TestRateLimiting]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]

## Top bridge nodes
- [[mcp_proxy.py]] - degree 30, connects to 8 communities
- [[test_mcp_permissions.py]] - degree 18, connects to 6 communities
- [[test_mcp_proxy_coverage.py]] - degree 38, connects to 5 communities
- [[ProxyResult]] - degree 13, connects to 5 communities
- [[MCPPermissionManager]] - degree 41, connects to 4 communities
