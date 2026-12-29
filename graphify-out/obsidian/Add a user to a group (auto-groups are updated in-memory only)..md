---
source_file: "gateway/security/rbac_config.py"
type: "rationale"
community: "_make_cve()"
location: "L279"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_make_cve
---

# Add a user to a group (auto-groups are updated in-memory only).

## Connections
- [[.add_member()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_make_cve