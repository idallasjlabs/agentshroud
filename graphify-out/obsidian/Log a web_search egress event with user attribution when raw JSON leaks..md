---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "TestCheckCommandExecution"
location: "L4045"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestCheckCommandExecution
---

# Log a web_search egress event with user attribution when raw JSON leaks.

## Connections
- [[._trigger_web_search_log()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestCheckCommandExecution