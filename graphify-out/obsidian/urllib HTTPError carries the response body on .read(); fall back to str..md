---
source_file: "gateway/proxy/telegram_egress_notify.py"
type: "rationale"
community: "AgentShroud (system, C4 context)"
location: "L39"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/AgentShroud_system_C4_context
---

# urllib HTTPError carries the response body on .read(); fall back to str.

## Connections
- [[_err_text()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/AgentShroud_system_C4_context