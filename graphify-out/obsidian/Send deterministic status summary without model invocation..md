---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "._run_and_read()"
location: "L7758"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_run_and_read
---

# Send deterministic /status summary without model invocation.

## Connections
- [[._send_local_status_notice()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_run_and_read