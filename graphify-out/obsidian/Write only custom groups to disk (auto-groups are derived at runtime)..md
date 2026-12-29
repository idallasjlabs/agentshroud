---
source_file: "gateway/security/rbac_config.py"
type: "rationale"
community: "_make_cve()"
location: "L332"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_make_cve
---

# Write only custom groups to disk (auto-groups are derived at runtime).

## Connections
- [[_persist_groups()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_make_cve