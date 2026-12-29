---
source_file: "gateway/proxy/mcp_permissions.py"
type: "rationale"
community: "WebhookReceiver"
location: "L626"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/WebhookReceiver
---

# Run all permission checks in order. Returns first failure or final success.

## Connections
- [[.check_all()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/WebhookReceiver