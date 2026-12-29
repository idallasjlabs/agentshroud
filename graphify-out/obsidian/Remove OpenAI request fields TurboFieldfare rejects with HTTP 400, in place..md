---
source_file: "gateway/proxy/llm_proxy.py"
type: "rationale"
community: "OutboundInfoFilter"
location: "L626"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/OutboundInfoFilter
---

# Remove OpenAI request fields TurboFieldfare rejects with HTTP 400, in place.

## Connections
- [[._strip_fieldflare_unsupported_fields()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/OutboundInfoFilter