---
source_file: "gateway/proxy/telegram_replay.py"
type: "rationale"
community: "test_scanner_integration.py"
location: "L103"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_scanner_integrationpy
---

# Mark all updates with update_id < offset as delivered (normal getUpdates ack).

## Connections
- [[.mark_delivered()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_scanner_integrationpy