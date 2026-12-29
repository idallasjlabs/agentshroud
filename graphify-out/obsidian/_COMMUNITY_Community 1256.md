---
type: community
members: 30
---

# Community 1256

**Members:** 30 nodes

## Members
- [[.__post_init__()_1]] - code - gateway/proxy/mcp_proxy.py
- [[._emit_privacy_event()]] - code - gateway/proxy/mcp_proxy.py
- [[._execute_tool_call()]] - code - gateway/proxy/mcp_proxy.py
- [[._extract_egress_targets()]] - code - gateway/proxy/mcp_proxy.py
- [[._sanitize_admin_private_data()]] - code - gateway/proxy/mcp_proxy.py
- [[.check_approval_required()]] - code - gateway/proxy/mcp_proxy.py
- [[.process_tool_call()]] - code - gateway/proxy/mcp_proxy.py
- [[.process_tool_result()_1]] - code - gateway/proxy/mcp_proxy.py
- [[.send_request()_1]] - code - gateway/proxy/mcp_proxy.py
- [[.test_admin_private_data_not_redacted_for_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_admin_private_data_redacted_for_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_clean_result_passes()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_error_result_logged()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_gateway_contributor_paths_redacted_for_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_memory_markers_redacted_for_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_pii_redacted_in_result()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_private_redaction_emits_privacy_event()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_result_audit_logged()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_tool_result_timestamp_default()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[Actually execute the tool call against the MCP server.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Best-effort privacy event emission.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Check if a tool call requires approval and wait for it if needed.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Extract outbound URL-like targets from nested MCP tool parameters.]] - rationale - gateway/proxy/mcp_proxy.py
- [[MCPToolResult]] - code - gateway/proxy/mcp_proxy.py
- [[Process a tool result coming back (for cases where execution happens externally)]] - rationale - gateway/proxy/mcp_proxy.py
- [[Process an MCP tool call through the security pipeline.          Args]] - rationale - gateway/proxy/mcp_proxy.py
- [[Redact admin-private data from tool results for non-owner agents.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Represents an MCP tool result.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Send an HTTP request to the MCP server.]] - rationale - gateway/proxy/mcp_proxy.py
- [[TestProxyResultProcessing]] - code - gateway/tests/test_mcp_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1256
SORT file.name ASC
```

## Connections to other communities
- 34 edges to [[_COMMUNITY_TestRunningImageResolution]]
- 31 edges to [[_COMMUNITY_test_soc_bots.py]]
- 7 edges to [[_COMMUNITY_TeamsConfig]]
- 5 edges to [[_COMMUNITY__wrap_response()]]
- 3 edges to [[_COMMUNITY_CredentialValidator]]
- 3 edges to [[_COMMUNITY_TestProductionCompose]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY__t()]]
- 1 edge to [[_COMMUNITY_test_a2a_policy.py]]
- 1 edge to [[_COMMUNITY_Path]]
- 1 edge to [[_COMMUNITY_WebhookReceiver]]
- 1 edge to [[_COMMUNITY_AgentShroud Gateway (holds 1Password service acc]]
- 1 edge to [[_COMMUNITY_test_runtime_engines.py]]
- 1 edge to [[_COMMUNITY_SECTION 7 FILING CHECKLIST]]
- 1 edge to [[_COMMUNITY_AgentShroud Red Team Adversarial Tester]]

## Top bridge nodes
- [[MCPToolResult]] - degree 74, connects to 12 communities
- [[TestProxyResultProcessing]] - degree 23, connects to 5 communities
- [[._sanitize_admin_private_data()]] - degree 6, connects to 3 communities
- [[._extract_egress_targets()]] - degree 5, connects to 3 communities
- [[.process_tool_call()]] - degree 9, connects to 2 communities