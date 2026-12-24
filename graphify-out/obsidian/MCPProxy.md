---
source_file: "gateway/proxy/mcp_proxy.py"
type: "code"
community: "test_mcp_proxy.py"
location: "L224"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_mcp_proxypy
---

# MCPProxy

## Connections
- [[dot-__init__()_217]] - `method` [EXTRACTED]
- [[dot-_emit_privacy_event()]] - `method` [EXTRACTED]
- [[dot-_execute_tool_call()]] - `method` [EXTRACTED]
- [[dot-_extract_egress_targets()]] - `method` [EXTRACTED]
- [[dot-_sanitize_admin_private_data()]] - `method` [EXTRACTED]
- [[dot-check_approval_required()]] - `method` [EXTRACTED]
- [[dot-get_stats()_18]] - `method` [EXTRACTED]
- [[dot-mcp_proxy_with_approval()]] - `calls` [EXTRACTED]
- [[dot-process_tool_call()]] - `method` [EXTRACTED]
- [[dot-process_tool_result()_1]] - `method` [EXTRACTED]
- [[dot-set_event_bus()_2]] - `method` [EXTRACTED]
- [[dot-shutdown()]] - `method` [EXTRACTED]
- [[dot-test_disabled_server_blocked()]] - `calls` [EXTRACTED]
- [[dot-test_egress_allows_non_url_tool_call()]] - `calls` [EXTRACTED]
- [[dot-test_egress_denied_blocks_url_tool_call()]] - `calls` [EXTRACTED]
- [[AppState]] - `uses` [INFERRED]
- [[EnhancedApprovalQueue]] - `uses` [INFERRED]
- [[InspectionResult]] - `uses` [INFERRED]
- [[MCPAuditTrail]] - `uses` [INFERRED]
- [[MCPInspector]] - `uses` [INFERRED]
- [[MCPPermissionManager]] - `uses` [INFERRED]
- [[MCPProxyConfig]] - `uses` [INFERRED]
- [[Main MCP proxy that intercepts tool calls and routes through security.…]] - `rationale_for` [EXTRACTED]
- [[TestAllowDenyList]] - `uses` [INFERRED]
- [[TestExtractEgressTargets]] - `uses` [INFERRED]
- [[TestMCPProxyIntegration]] - `uses` [INFERRED]
- [[TestPassthrough]] - `uses` [INFERRED]
- [[TestProxyInterception]] - `uses` [INFERRED]
- [[_run()_6]] - `calls` [EXTRACTED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[make_proxy()_1]] - `calls` [EXTRACTED]
- [[mcp_proxy.py_2]] - `contains` [EXTRACTED]
- [[passthrough_proxy()_1]] - `uses` [INFERRED]
- [[proxy()_3]] - `uses` [INFERRED]
- [[proxy__init__.py]] - `imports` [EXTRACTED]
- [[state.py]] - `imports` [EXTRACTED]
- [[test_enhanced_approval.py]] - `imports` [EXTRACTED]
- [[test_mcp_policy.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy_allows_policy_permitted_call()]] - `calls` [EXTRACTED]
- [[test_mcp_proxy_blocks_policy_denied_call()]] - `calls` [EXTRACTED]
- [[test_mcp_proxy_coverage.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy_real_queue_high_risk_never_executes_without_approval()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_mcp_proxypy
