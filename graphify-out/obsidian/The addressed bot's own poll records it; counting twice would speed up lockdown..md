---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "MemoryIntegrityMonitor"
location: "L9103"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/MemoryIntegrityMonitor
---

# The addressed bot's own poll records it; counting twice would speed up lockdown.

## Connections
- [[.test_command_for_the_other_bot_is_dropped_without_a_strike()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/MemoryIntegrityMonitor