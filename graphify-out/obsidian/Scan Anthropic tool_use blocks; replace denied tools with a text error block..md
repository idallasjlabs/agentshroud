---
source_file: "gateway/proxy/llm_proxy.py"
type: "rationale"
community: "OutboundInfoFilter"
location: "L2017"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/OutboundInfoFilter
---

# Scan Anthropic tool_use blocks; replace denied tools with a text error block.

## Connections
- [[._enforce_tool_acl()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/OutboundInfoFilter