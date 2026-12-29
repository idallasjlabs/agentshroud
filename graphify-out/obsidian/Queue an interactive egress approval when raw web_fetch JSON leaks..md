---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "TestCheckCommandExecution"
location: "L4073"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestCheckCommandExecution
---

# Queue an interactive egress approval when raw web_fetch JSON leaks.

## Connections
- [[._trigger_web_fetch_approval()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestCheckCommandExecution