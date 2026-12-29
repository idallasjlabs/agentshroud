---
source_file: "gateway/security/rbac_config.py"
type: "rationale"
community: "_make_cve()"
location: "L375"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_make_cve
---

# Read the full collaborator persistence store (all keys) from disk.

## Connections
- [[_load_collab_store()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_make_cve