---
source_file: "gateway/security/rbac_config.py"
type: "rationale"
community: "_make_cve()"
location: "L424"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_make_cve
---

# Append a collaborator UID to the persistent store (idempotent, file-locked).

## Connections
- [[persist_approved_collaborator()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_make_cve