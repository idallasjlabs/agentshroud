---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "._run_and_read()"
location: "L7386"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_run_and_read
---

# Send deterministic gateway health status without model invocation.

## Connections
- [[._send_local_healthcheck_notice()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_run_and_read