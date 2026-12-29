---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "TestCheckCommandExecution"
location: "L1181"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestCheckCommandExecution
---

# Best-effort check to avoid treating local file names as egress domains.

## Connections
- [[._looks_like_filename_reference()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestCheckCommandExecution