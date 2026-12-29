---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "._run_and_read()"
location: "L7162"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_run_and_read
---

# Notify an unknown/unapproved user they have exceeded the access request rate lim

## Connections
- [[._send_stranger_rate_limit_notice()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_run_and_read