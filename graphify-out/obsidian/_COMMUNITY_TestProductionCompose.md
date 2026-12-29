---
type: community
members: 25
---

# TestProductionCompose

**Members:** 25 nodes

## Members
- [[.__init__()_41]] - code - gateway/proxy/mcp_inspector.py
- [[._redact_pii()]] - code - gateway/proxy/mcp_inspector.py
- [[._scan_text()]] - code - gateway/proxy/mcp_inspector.py
- [[._scan_value()]] - code - gateway/proxy/mcp_inspector.py
- [[._should_block()]] - code - gateway/proxy/mcp_inspector.py
- [[.inspect_tool_call()]] - code - gateway/proxy/mcp_inspector.py
- [[.inspect_tool_result()]] - code - gateway/proxy/mcp_inspector.py
- [[.test_network_request_flagged()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_sensitive_blocked_strict_with_injection()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_sensitive_not_blocked_default()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_shell_command_flagged()]] - code - gateway/tests/test_mcp_proxy.py
- [[A single finding from inspection.]] - rationale - gateway/proxy/mcp_inspector.py
- [[Any_27]] - code - gateway/proxy/mcp_inspector.py
- [[Decide whether to block based on findings and mode.]] - rationale - gateway/proxy/mcp_inspector.py
- [[In strict mode, sensitive ops with injection ARE blocked.]] - rationale - gateway/tests/test_mcp_proxy.py
- [[Inspect a tool result for PII and encoding issues.]] - rationale - gateway/proxy/mcp_inspector.py
- [[Inspect an outgoing tool call for security threats.]] - rationale - gateway/proxy/mcp_inspector.py
- [[InspectionFinding]] - code - gateway/proxy/mcp_inspector.py
- [[Inspects MCP tool calls and responses for security threats.]] - rationale - gateway/proxy/mcp_inspector.py
- [[MCPInspector]] - code - gateway/proxy/mcp_inspector.py
- [[Recursively redact HIGH-severity PII from a value.]] - rationale - gateway/proxy/mcp_inspector.py
- [[Recursively scan a value, appending findings in-place.]] - rationale - gateway/proxy/mcp_inspector.py
- [[Scan a single string for all threat types.]] - rationale - gateway/proxy/mcp_inspector.py
- [[Sensitive ops are flagged but not blocked in default mode.]] - rationale - gateway/tests/test_mcp_proxy.py
- [[TestSensitiveOps]] - code - gateway/tests/test_mcp_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestProductionCompose
SORT file.name ASC
```

## Connections to other communities
- 26 edges to [[_COMMUNITY_test_soc_bots.py]]
- 14 edges to [[_COMMUNITY_TestRunningImageResolution]]
- 11 edges to [[_COMMUNITY_DraftEntry]]
- 9 edges to [[_COMMUNITY_TeamsConfig]]
- 4 edges to [[_COMMUNITY_Path]]
- 3 edges to [[_COMMUNITY_WebhookReceiver]]
- 3 edges to [[_COMMUNITY_Community 1256]]
- 2 edges to [[_COMMUNITY_CredentialValidator]]
- 2 edges to [[_COMMUNITY_AgentShroud Gateway (holds 1Password service acc]]
- 1 edge to [[_COMMUNITY_Community 626]]
- 1 edge to [[_COMMUNITY_test_runtime_engines.py]]
- 1 edge to [[_COMMUNITY_SECTION 7 FILING CHECKLIST]]

## Top bridge nodes
- [[MCPInspector]] - degree 70, connects to 12 communities
- [[TestSensitiveOps]] - degree 18, connects to 7 communities
- [[.inspect_tool_call()]] - degree 7, connects to 1 community
- [[.inspect_tool_result()]] - degree 6, connects to 1 community
- [[InspectionFinding]] - degree 5, connects to 1 community