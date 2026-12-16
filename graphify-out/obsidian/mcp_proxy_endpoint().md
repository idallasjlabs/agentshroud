---
source_file: "gateway/ingest_api/main.py"
type: "code"
community: "AuthRequired"
location: "L710"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AuthRequired
---

# mcp_proxy_endpoint()

## Connections
- [[ApprovalRequest]] - `uses` [INFERRED]
- [[AuthRequired]] - `references` [EXTRACTED]
- [[MCP tool call interception endpoint. Receives an MCP tool call, runs it through…]] - `rationale_for` [EXTRACTED]
- [[MCPProxyRequest]] - `references` [EXTRACTED]
- [[MCPToolCall]] - `uses` [INFERRED]
- [[Request_4]] - `references` [EXTRACTED]
- [[_is_imessage_recipient_allowed()]] - `calls` [EXTRACTED]
- [[_resolve_effective_agent_id()]] - `calls` [EXTRACTED]
- [[ingest_apimain.py]] - `contains` [EXTRACTED]
- [[post]] - `references` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AuthRequired
