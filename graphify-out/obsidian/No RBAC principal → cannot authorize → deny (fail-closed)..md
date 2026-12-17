---
source_file: "gateway/tests/test_shared_memory_write_acl.py"
type: "rationale"
community: "Community 11"
location: "L213"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/Community_11
---

# No RBAC principal → cannot authorize → deny (fail-closed).

## Connections
- [[.test_missing_rbac_is_denied()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/Community_11