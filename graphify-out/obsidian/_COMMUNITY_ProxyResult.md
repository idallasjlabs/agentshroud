---
type: community
members: 34
---

# ProxyResult

**Members:** 34 nodes

## Members
- [[dot-_emit_privacy_event()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-_sanitize_admin_private_data()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-check_approval_required()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-process_tool_call()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-process_tool_result()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-test_body_agent_id_used_without_header()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_clean_result_accepted()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_header_user_id_overrides_body_agent_id()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_invalid_header_identity_rejected()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_owner_body_identity_rejected_without_header()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_result_missing_server_name_rejected()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_result_requires_auth()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_result_returns_processing_time()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_result_with_null_content()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[dot-test_result_with_pii_is_audited_not_blocked()]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[A result containing PII is audited and redacted — never blocked (results are…]] - rationale - gateway/tests/test_mcp_result_endpoint.py
- [[A result with no threats should be accepted and audited (200).]] - rationale - gateway/tests/test_mcp_result_endpoint.py
- [[Best-effort privacy event emission.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Body-only owner identity must be rejected to prevent impersonation.]] - rationale - gateway/tests/test_mcp_result_endpoint.py
- [[Check if a tool call requires approval and wait for it if needed.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Null content is handled gracefully.]] - rationale - gateway/tests/test_mcp_result_endpoint.py
- [[Process a tool result coming back (for cases where execution happens…]] - rationale - gateway/proxy/mcp_proxy.py
- [[Process an MCP tool call through the security pipeline. Args tool_call The…]] - rationale - gateway/proxy/mcp_proxy.py
- [[ProxyResult]] - code - gateway/proxy/mcp_proxy.py
- [[Redact admin-private data from tool results for non-owner agents.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Request missing required server_name is rejected with 422.]] - rationale - gateway/tests/test_mcp_result_endpoint.py
- [[Response includes processing_time_ms.]] - rationale - gateway/tests/test_mcp_result_endpoint.py
- [[Result of proxying an MCP tool call.]] - rationale - gateway/proxy/mcp_proxy.py
- [[TestMCPResultEndpoint]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[Unauthenticated request is rejected.]] - rationale - gateway/tests/test_mcp_result_endpoint.py
- [[_capture()_3]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[_capture()_4]] - code - gateway/tests/test_mcp_result_endpoint.py
- [[_scrub()]] - code - gateway/proxy/mcp_proxy.py
- [[asyncio_8]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ProxyResult
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_test_mcp_proxy.py]]
- 3 edges to [[_COMMUNITY_TestMCPProxyEndpoint]]
- 3 edges to [[_COMMUNITY_MCPToolCall]]
- 2 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 2 edges to [[_COMMUNITY_dot-_extract_egress_targets]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_make_event]]

## Top bridge nodes
- [[ProxyResult]] - degree 13, connects to 4 communities
- [[dot-process_tool_call()]] - degree 9, connects to 3 communities
- [[dot-process_tool_result()]] - degree 6, connects to 2 communities
- [[dot-_sanitize_admin_private_data()]] - degree 6, connects to 2 communities
- [[dot-_emit_privacy_event()]] - degree 5, connects to 2 communities
