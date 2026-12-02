---
source_file: "gateway/proxy/mcp_config.py"
type: "code"
community: "Community 21"
location: "L66"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_21
---

# MCPServerConfig

## Connections
- [[.__init__()_51]] - `references` [EXTRACTED]
- [[.__init__()_53]] - `references` [EXTRACTED]
- [[.from_dict()_6]] - `calls` [EXTRACTED]
- [[.get_or_create()]] - `references` [EXTRACTED]
- [[.infer_permission_level()]] - `references` [EXTRACTED]
- [[.test_disabled_server_blocked()]] - `calls` [EXTRACTED]
- [[.test_get_or_create_by_transport_and_caching()]] - `calls` [EXTRACTED]
- [[.test_missing_aiohttp_raises_runtime_error()]] - `calls` [EXTRACTED]
- [[.test_send_request_and_session_reuse()]] - `calls` [EXTRACTED]
- [[.test_start_send_and_stop()]] - `calls` [EXTRACTED]
- [[.test_start_without_env_passes_none()]] - `calls` [EXTRACTED]
- [[.test_stop_kills_on_wait_timeout()]] - `calls` [EXTRACTED]
- [[Configuration for an MCP server.]] - `rationale_for` [EXTRACTED]
- [[ConnectionPool]] - `uses` [INFERRED]
- [[HttpSseConnection]] - `uses` [INFERRED]
- [[MCPPermissionManager]] - `uses` [INFERRED]
- [[StdioConnection]] - `uses` [INFERRED]
- [[TestAllowDenyList]] - `uses` [INFERRED]
- [[TestConnectionPool]] - `uses` [INFERRED]
- [[TestHttpSseConnection]] - `uses` [INFERRED]
- [[TestStdioConnection]] - `uses` [INFERRED]
- [[config()_2]] - `uses` [INFERRED]
- [[config()_3]] - `uses` [INFERRED]
- [[make_config()]] - `calls` [EXTRACTED]
- [[mcp_config.py_2]] - `contains` [EXTRACTED]
- [[mcp_permissions.py_2]] - `imports` [EXTRACTED]
- [[mcp_proxy.py_2]] - `imports` [EXTRACTED]
- [[proxy__init__.py]] - `imports` [EXTRACTED]
- [[test_mcp_permissions.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy_coverage.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_21