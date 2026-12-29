---
type: community
members: 38
---

# DraftEntry

**Members:** 38 nodes

## Members
- [[.__init__()_46]] - code - gateway/proxy/mcp_proxy.py
- [[._emit_privacy_event()]] - code - gateway/proxy/mcp_proxy.py
- [[._extract_egress_targets()]] - code - gateway/proxy/mcp_proxy.py
- [[._sanitize_admin_private_data()]] - code - gateway/proxy/mcp_proxy.py
- [[.check_approval_required()]] - code - gateway/proxy/mcp_proxy.py
- [[.from_dict()]] - code - gateway/proxy/mcp_config.py
- [[.get_stats()_5]] - code - gateway/proxy/mcp_proxy.py
- [[.has_findings()]] - code - gateway/proxy/mcp_inspector.py
- [[.highest_threat()]] - code - gateway/proxy/mcp_inspector.py
- [[.infer_permission_level()]] - code - gateway/proxy/mcp_permissions.py
- [[.process_tool_call()]] - code - gateway/proxy/mcp_proxy.py
- [[.process_tool_result()_1]] - code - gateway/proxy/mcp_proxy.py
- [[Any_26]] - code - gateway/proxy/mcp_config.py
- [[Any_28]] - code - gateway/proxy/mcp_proxy.py
- [[Best-effort privacy event emission.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Check if a tool call requires approval and wait for it if needed.]] - rationale - gateway/proxy/mcp_proxy.py
- [[EnhancedApprovalQueue_2]] - code - gateway/proxy/mcp_proxy.py
- [[Extract outbound URL-like targets from nested MCP tool parameters.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Get proxy statistics.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Infer the permission level needed for a tool based on its name.          Checks]] - rationale - gateway/proxy/mcp_permissions.py
- [[InspectionResult]] - code - gateway/proxy/mcp_inspector.py
- [[MCPAuditTrail_1]] - code - gateway/proxy/mcp_proxy.py
- [[MCPInspector_1]] - code - gateway/proxy/mcp_proxy.py
- [[MCPPermissionManager_1]] - code - gateway/proxy/mcp_proxy.py
- [[MCPProxyConfig]] - code - gateway/proxy/mcp_config.py
- [[MCPProxyConfig_2]] - code - gateway/proxy/mcp_proxy.py
- [[MCPServerConfig_1]] - code - gateway/proxy/mcp_permissions.py
- [[MCPTransport]] - code - gateway/proxy/mcp_config.py
- [[Parse config from a dictionary (e.g. loaded from YAML).]] - rationale - gateway/proxy/mcp_config.py
- [[PermissionLevel_1]] - code - gateway/proxy/mcp_permissions.py
- [[Process a tool result coming back (for cases where execution happens externally)]] - rationale - gateway/proxy/mcp_proxy.py
- [[Process an MCP tool call through the security pipeline.          Args]] - rationale - gateway/proxy/mcp_proxy.py
- [[ProxyResult]] - code - gateway/proxy/mcp_proxy.py
- [[Redact admin-private data from tool results for non-owner agents.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Result of inspecting a tool call or response.]] - rationale - gateway/proxy/mcp_inspector.py
- [[Result of proxying an MCP tool call.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Return the highest threat level from all findings.]] - rationale - gateway/proxy/mcp_inspector.py
- [[Top-level MCP proxy configuration.]] - rationale - gateway/proxy/mcp_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/DraftEntry
SORT file.name ASC
```

## Connections to other communities
- 46 edges to [[_COMMUNITY_test_soc_bots.py]]
- 42 edges to [[_COMMUNITY_TestRunningImageResolution]]
- 20 edges to [[_COMMUNITY_WebhookReceiver]]
- 17 edges to [[_COMMUNITY_TeamsConfig]]
- 16 edges to [[_COMMUNITY_Path]]
- 11 edges to [[_COMMUNITY_TestProductionCompose]]
- 9 edges to [[_COMMUNITY_CredentialValidator]]
- 9 edges to [[_COMMUNITY_Community 1256]]
- 4 edges to [[_COMMUNITY_AgentShroud Gateway (holds 1Password service acc]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 2 edges to [[_COMMUNITY_Community 626]]
- 2 edges to [[_COMMUNITY_test_runtime_engines.py]]
- 2 edges to [[_COMMUNITY_SECTION 7 FILING CHECKLIST]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 1 edge to [[_COMMUNITY_Community 1662]]
- 1 edge to [[_COMMUNITY__t()]]
- 1 edge to [[_COMMUNITY_test_a2a_policy.py]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_TestMCPProxyEndpoint]]
- 1 edge to [[_COMMUNITY_Container Errors]]

## Top bridge nodes
- [[MCPProxyConfig]] - degree 80, connects to 13 communities
- [[MCPTransport]] - degree 59, connects to 13 communities
- [[ProxyResult]] - degree 15, connects to 7 communities
- [[InspectionResult]] - degree 20, connects to 5 communities
- [[Any_28]] - degree 13, connects to 5 communities