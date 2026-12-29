---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "TestCheckCommandExecution"
location: "L2965"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestCheckCommandExecution
---

# Thin wrapper: sets per-request bot identity in contextvars so local replies

## Connections
- [[.proxy_request()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestCheckCommandExecution