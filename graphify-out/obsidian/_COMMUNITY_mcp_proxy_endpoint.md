---
type: community
members: 21
---

# mcp_proxy_endpoint

**Members:** 21 nodes

## Members
- [[1Password credential proxy (P2 credential isolation). Reads a secret from…]] - rationale - gateway/ingest_api/main.py
- [[BaseModel_9]] - code
- [[MCP tool call interception endpoint. Receives an MCP tool call, runs it through…]] - rationale - gateway/ingest_api/main.py
- [[MCP tool result outbound audit endpoint. Receives a tool result from the bot's…]] - rationale - gateway/ingest_api/main.py
- [[MCPProxyRequest]] - code - gateway/ingest_api/main.py
- [[MCPResultRequest]] - code - gateway/ingest_api/main.py
- [[OpProxyRequest]] - code - gateway/ingest_api/main.py
- [[Request body for POST credentialsop-proxy.]] - rationale - gateway/ingest_api/main.py
- [[Request body for POST mcpproxy — intercept a single MCP tool call.]] - rationale - gateway/ingest_api/main.py
- [[Request body for POST mcpresult — submit a tool result for outbound audit.]] - rationale - gateway/ingest_api/main.py
- [[Resolve trusted effective identity and prevent owner spoofing via body.]] - rationale - gateway/ingest_api/main.py
- [[Return True if the recipient is in the allowlist.]] - rationale - gateway/ingest_api/main.py
- [[Validate and normalize agentuser identity used for policy checks.]] - rationale - gateway/ingest_api/main.py
- [[_do_op_read()]] - code - gateway/ingest_api/main.py
- [[_is_imessage_recipient_allowed()]] - code - gateway/ingest_api/main.py
- [[_normalize_agent_identity()]] - code - gateway/ingest_api/main.py
- [[_refresh_session()]] - code - gateway/ingest_api/main.py
- [[_resolve_effective_agent_id()]] - code - gateway/ingest_api/main.py
- [[mcp_proxy_endpoint()]] - code - gateway/ingest_api/main.py
- [[mcp_result_endpoint()]] - code - gateway/ingest_api/main.py
- [[op_proxy()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/mcp_proxy_endpoint
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_MCPToolCall]]
- 2 edges to [[_COMMUNITY_Request]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY__is_op_reference_allowed]]

## Top bridge nodes
- [[mcp_proxy_endpoint()]] - degree 10, connects to 4 communities
- [[mcp_result_endpoint()]] - degree 8, connects to 3 communities
- [[op_proxy()]] - degree 8, connects to 2 communities
- [[_resolve_effective_agent_id()]] - degree 6, connects to 2 communities
- [[MCPProxyRequest]] - degree 4, connects to 1 community
