---
source_file: "gateway/security/egress_filter.py"
type: "rationale"
community: "ToolACLEnforcer"
location: "L579"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ToolACLEnforcer
---

# Send pending egress notifications via Telegram. Called from request handler.

## Connections
- [[.flush_notifications()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ToolACLEnforcer