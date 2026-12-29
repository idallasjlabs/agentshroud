---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "session-prompt-setup.sh"
location: "L5442"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/session-prompt-setupsh
---

# When update_id is missing, different message_id values should not dedupe togethe

## Connections
- [[.test_self_diagnostic_dedupe_handles_missing_update_id_different_messages()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/session-prompt-setupsh