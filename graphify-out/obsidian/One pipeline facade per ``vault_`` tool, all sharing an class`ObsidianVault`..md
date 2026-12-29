---
source_file: "gateway/inbound_edge/facades.py"
type: "rationale"
community: "test_a2a_policy.py"
location: "L738"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_a2a_policypy
---

# One pipeline facade per ``vault_*`` tool, all sharing an :class:`ObsidianVault`.

## Connections
- [[VaultTool]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_a2a_policypy