---
source_file: "gateway/tests/test_security_hardening.py"
type: "rationale"
community: "chatbot/main.py"
location: "L909"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/chatbot/mainpy
---

# Unknown event types should not inject SQL.

## Connections
- [[.test_event_type_validation()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/chatbot/mainpy