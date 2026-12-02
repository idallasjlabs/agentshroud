---
source_file: "gateway/tests/test_soc_router_coverage.py"
type: "code"
community: "Community 9"
location: "L38"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_9
---

# FakeCaller

## Connections
- [[.__init__()_33]] - `method` [EXTRACTED]
- [[.is_group_admin()_1]] - `method` [EXTRACTED]
- [[.is_owner()_2]] - `method` [EXTRACTED]
- [[.require()_1]] - `method` [EXTRACTED]
- [[Role]] - `uses` [INFERRED]
- [[Stands in for SCLCaller RBAC require() is a no-op, owner is switchable.]] - `rationale_for` [EXTRACTED]
- [[holder()]] - `calls` [EXTRACTED]
- [[test_add_group_member_paths()]] - `calls` [EXTRACTED]
- [[test_set_user_role_non_owner_denied()]] - `calls` [EXTRACTED]
- [[test_set_user_role_owner_success()]] - `calls` [EXTRACTED]
- [[test_soc_router_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_9