---
source_file: "gateway/tests/test_auto_remediate_cves.py"
type: "rationale"
community: "export-bot-conversations.py"
location: "L95"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/export-bot-conversationspy
---

# No upstream fix means no version bump can honestly clear it.

## Connections
- [[.test_advisory_without_a_fixed_in_is_not_claimed_remediable()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/export-bot-conversationspy