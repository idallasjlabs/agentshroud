---
source_file: "gateway/security/rbac_config.py"
type: "rationale"
community: "_make_cve()"
location: "L390"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_make_cve
---

# Ensure the persistence store's parent directory exists. Returns False on failure

## Connections
- [[_ensure_collab_dir()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_make_cve