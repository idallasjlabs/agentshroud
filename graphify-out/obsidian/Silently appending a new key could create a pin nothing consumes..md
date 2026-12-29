---
source_file: "gateway/tests/test_auto_remediate_cves.py"
type: "rationale"
community: "export-bot-conversations.py"
location: "L181"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/export-bot-conversationspy
---

# Silently appending a new key could create a pin nothing consumes.

## Connections
- [[.test_write_pin_refuses_an_absent_key()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/export-bot-conversationspy