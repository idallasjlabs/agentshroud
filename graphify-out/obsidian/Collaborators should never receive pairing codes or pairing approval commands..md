---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "GroupRoleResolver"
location: "L1253"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/GroupRoleResolver
---

# Collaborators should never receive pairing codes or pairing approval commands.

## Connections
- [[.test_collaborator_pairing_code_leakage_is_redacted_json()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/GroupRoleResolver