---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "._run_and_read()"
location: "L7438"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_run_and_read
---

# Send deterministic /help command list without model invocation.

## Connections
- [[._send_local_help_notice()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_run_and_read