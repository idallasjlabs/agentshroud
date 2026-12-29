---
source_file: "gateway/proxy/llm_proxy.py"
type: "rationale"
community: "OutboundInfoFilter"
location: "L806"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/OutboundInfoFilter
---

# Send a single Telegram notice per cooldown window when failover activates.

## Connections
- [[._emit_failover_notice()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/OutboundInfoFilter