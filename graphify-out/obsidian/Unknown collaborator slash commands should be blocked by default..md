---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "is_quota_exhausted()"
location: "L1662"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/is_quota_exhausted
---

# Unknown collaborator slash commands should be blocked by default.

## Connections
- [[.test_unapproved_collaborator_slash_command_is_quarantined()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/is_quota_exhausted