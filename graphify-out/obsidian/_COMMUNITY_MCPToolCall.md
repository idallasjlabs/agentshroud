---
type: community
members: 102
---

# MCPToolCall

**Members:** 102 nodes

## Members
- [[dot-__post_init__()_7]] - code - gateway/proxy/mcp_proxy.py
- [[dot-__post_init__()_8]] - code - gateway/proxy/mcp_proxy.py
- [[dot-_emit_privacy_event()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-_execute_tool_call()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-_sanitize_admin_private_data()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-check_approval_required()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-process_tool_call()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-process_tool_result()_1]] - code - gateway/proxy/mcp_proxy.py
- [[dot-set_event_bus()_2]] - code - gateway/proxy/mcp_proxy.py
- [[dot-shutdown()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-test_admin_private_data_not_redacted_for_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_admin_private_data_redacted_for_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_audit_entry_created()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_chain_includes_blocked()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_chain_valid_after_calls()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_clean_call_allowed()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_clean_result_passes()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_disabled_server_blocked()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_egress_allows_non_url_tool_call()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_egress_denied_blocks_url_tool_call()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_elevated_agent_can_execute()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_error_result_logged()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_execute_none_content_result_does_not_unbind()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_execute_with_content_still_inspects()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_gateway_contributor_paths_redacted_for_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_gateway_data_parameter_violation_blocks_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_injection_blocked()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_memory_markers_redacted_for_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_mixed_allowed_blocked_chain()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_passthrough_allows_everything()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_passthrough_process_tool_result()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_passthrough_still_audits()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_pii_redacted_in_params()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_pii_redacted_in_result()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_private_parameter_violation_blocks_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_private_redaction_emits_privacy_event()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_private_tool_violation_emits_event()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_processing_time_recorded()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_rate_limit_enforced()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_read_only_agent_can_read()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_read_only_agent_denied_execute()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_result_audit_logged()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_result_processing_time()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_session_store_parameter_violation_blocks_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_stats_blocked_counted()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_stats_tracking()]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_tool_call_generates_id_and_timestamp()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_tool_result_timestamp_default()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_unknown_server_default_allow()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[dot-test_workspace_contributor_parameter_violation_blocks_non_owner()]] - code - gateway/tests/test_mcp_proxy.py
- [[Actually execute the tool call against the MCP server.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Best-effort privacy event emission.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Check if a tool call requires approval and wait for it if needed.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Clean shutdown — close all connections.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Comprehensive tests for MCP Proxy Layer.]] - rationale - gateway/tests/test_mcp_proxy.py
- [[MCPProxy]] - code - gateway/proxy/mcp_proxy.py
- [[MCPToolCall]] - code - gateway/proxy/mcp_proxy.py
- [[MCPToolResult]] - code - gateway/proxy/mcp_proxy.py
- [[Main MCP proxy that intercepts tool calls and routes through security.…]] - rationale - gateway/proxy/mcp_proxy.py
- [[Mix of allowed, blocked, and result entries all in one chain.]] - rationale - gateway/tests/test_mcp_proxy.py
- [[Process a tool result coming back (for cases where execution happens…]] - rationale - gateway/proxy/mcp_proxy.py
- [[Process an MCP tool call through the security pipeline. Args tool_call The…]] - rationale - gateway/proxy/mcp_proxy.py
- [[Redact admin-private data from tool results for non-owner agents.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Regression result_inspection was possibly-unbound when the executed tool…]] - rationale - gateway/tests/test_mcp_proxy.py
- [[Represents an MCP tool result.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Represents an MCP tool_use request.]] - rationale - gateway/proxy/mcp_proxy.py
- [[TestAllowDenyList]] - code - gateway/tests/test_mcp_proxy.py
- [[TestChainIntegrityMultiple]] - code - gateway/tests/test_mcp_proxy.py
- [[TestDataclasses]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[TestExecuteResultInspectionBinding]] - code - gateway/tests/test_mcp_proxy.py
- [[TestHashChainIntegration]] - code - gateway/tests/test_mcp_proxy.py
- [[TestPassthrough]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[TestPassthroughMode]] - code - gateway/tests/test_mcp_proxy.py
- [[TestPrivacyPolicyEvents]] - code - gateway/tests/test_mcp_proxy.py
- [[TestProcessingTime]] - code - gateway/tests/test_mcp_proxy.py
- [[TestProxyInterception]] - code - gateway/tests/test_mcp_proxy.py
- [[TestProxyPermissions]] - code - gateway/tests/test_mcp_proxy.py
- [[TestProxyRateLimiting]] - code - gateway/tests/test_mcp_proxy.py
- [[TestProxyResultProcessing]] - code - gateway/tests/test_mcp_proxy.py
- [[TestProxyStats]] - code - gateway/tests/test_mcp_proxy.py
- [[Wire optional event bus for privacysecurity telemetry.]] - rationale - gateway/proxy/mcp_proxy.py
- [[__init__()_16]] - code - gateway/tests/test_mcp_proxy.py
- [[_fake_execute()]] - code - gateway/tests/test_mcp_proxy.py
- [[_fake_execute()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[_ok()_1]] - code - gateway/tests/test_mcp_policy.py
- [[_scrub()]] - code - gateway/proxy/mcp_proxy.py
- [[asyncio_71]] - code
- [[audit()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[check_async()_61]] - code - gateway/tests/test_mcp_proxy.py
- [[check_async()_62]] - code - gateway/tests/test_mcp_proxy.py
- [[emit()_2]] - code - gateway/tests/test_mcp_proxy.py
- [[emit()_3]] - code - gateway/tests/test_mcp_proxy.py
- [[emit()_4]] - code - gateway/tests/test_mcp_proxy.py
- [[emit()_5]] - code - gateway/tests/test_mcp_proxy.py
- [[emit()_6]] - code - gateway/tests/test_mcp_proxy.py
- [[emit()_7]] - code - gateway/tests/test_mcp_proxy.py
- [[fixture_107]] - code
- [[inspector()]] - code - gateway/tests/test_mcp_proxy.py
- [[passthrough_proxy()]] - code - gateway/tests/test_mcp_proxy.py
- [[proxy()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[strict_inspector()]] - code - gateway/tests/test_mcp_proxy.py
- [[test_mcp_proxy.py]] - code - gateway/tests/test_mcp_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MCPToolCall
SORT file.name ASC
```

## Connections to other communities
- 38 edges to [[_COMMUNITY_MCPPermissionManager]]
- 18 edges to [[_COMMUNITY_MCPInspector]]
- 13 edges to [[_COMMUNITY_MCPPolicyEngine]]
- 8 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 8 edges to [[_COMMUNITY_MCPAuditTrail]]
- 6 edges to [[_COMMUNITY_make_proxy]]
- 6 edges to [[_COMMUNITY_dot-_extract_egress_targets]]
- 5 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_TestAuditTrail]]
- 1 edge to [[_COMMUNITY_TestAuditQueries]]
- 1 edge to [[_COMMUNITY_lifespan]]

## Top bridge nodes
- [[MCPProxy]] - degree 44, connects to 9 communities
- [[MCPToolCall]] - degree 59, connects to 5 communities
- [[test_mcp_proxy.py]] - degree 47, connects to 5 communities
- [[MCPToolResult]] - degree 37, connects to 4 communities
- [[TestProxyInterception]] - degree 12, connects to 3 communities
