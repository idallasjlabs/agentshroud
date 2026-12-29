---
source_file: "gateway/security/rbac_config.py"
type: "rationale"
community: "_make_cve()"
location: "L213"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_make_cve
---

# Derive and reset auto-groups from current RBAC user list, then load custom group

## Connections
- [[.init_auto_groups()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_make_cve