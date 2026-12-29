---
source_file: "gateway/proxy/llm_proxy.py"
type: "rationale"
community: "OutboundInfoFilter"
location: "L385"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/OutboundInfoFilter
---

# Return True if the response indicates a local-model OOM or backend_unavailable.

## Connections
- [[._is_local_oom()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/OutboundInfoFilter