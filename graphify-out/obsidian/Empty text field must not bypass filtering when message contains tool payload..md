---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "GroupRoleResolver"
location: "L1129"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/GroupRoleResolver
---

# Empty text field must not bypass filtering when message contains tool payload.

## Connections
- [[.test_collaborator_empty_text_with_message_payload_is_normalized_json()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/GroupRoleResolver