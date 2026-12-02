---
source_file: "gateway/proxy/mcp_proxy.py"
type: "code"
community: "Community 21"
location: "L224"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_21
---

# MCPProxy

## Connections
- [[.__init__()_52]] - `method` [EXTRACTED]
- [[._emit_privacy_event()]] - `method` [EXTRACTED]
- [[._execute_tool_call()]] - `method` [EXTRACTED]
- [[._extract_egress_targets()]] - `method` [EXTRACTED]
- [[._sanitize_admin_private_data()]] - `method` [EXTRACTED]
- [[.check_approval_required()]] - `method` [EXTRACTED]
- [[.get_stats()_19]] - `method` [EXTRACTED]
- [[.mcp_proxy_with_approval()]] - `calls` [EXTRACTED]
- [[.process_tool_call()]] - `method` [EXTRACTED]
- [[.process_tool_result()_1]] - `method` [EXTRACTED]
- [[.set_event_bus()]] - `method` [EXTRACTED]
- [[.shutdown()]] - `method` [EXTRACTED]
- [[.test_disabled_server_blocked()]] - `calls` [EXTRACTED]
- [[.test_egress_allows_non_url_tool_call()]] - `calls` [EXTRACTED]
- [[.test_egress_denied_blocks_url_tool_call()]] - `calls` [EXTRACTED]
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
- [[_run()_8]] - `calls` [EXTRACTED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[make_proxy()]] - `calls` [EXTRACTED]
- [[mcp_proxy.py_2]] - `contains` [EXTRACTED]
- [[passthrough_proxy()]] - `uses` [INFERRED]
- [[proxy()]] - `uses` [INFERRED]
- [[proxy__init__.py]] - `imports` [EXTRACTED]
- [[state.py]] - `imports` [EXTRACTED]
- [[test_enhanced_approval.py]] - `imports` [EXTRACTED]
- [[test_mcp_policy.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy_allows_policy_permitted_call()]] - `calls` [EXTRACTED]
- [[test_mcp_proxy_blocks_policy_denied_call()]] - `calls` [EXTRACTED]
- [[test_mcp_proxy_coverage.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy_real_queue_high_risk_never_executes_without_approval()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_21