---
source_file: "gateway/proxy/telegram_replay.py"
type: "rationale"
community: "test_scanner_integration.py"
location: "L83"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_scanner_integrationpy
---

# Persist inbound updates so they can be replayed after a crash.

## Connections
- [[.record_inbound()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_scanner_integrationpy