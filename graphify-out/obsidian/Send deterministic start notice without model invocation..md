---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "._run_and_read()"
location: "L7793"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_run_and_read
---

# Send deterministic /start notice without model invocation.

## Connections
- [[._send_local_start_notice()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_run_and_read