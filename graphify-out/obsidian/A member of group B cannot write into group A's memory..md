---
source_file: "gateway/tests/test_shared_memory_write_acl.py"
type: "rationale"
community: "Enum"
location: "L107"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/Enum
---

# A member of group B cannot write into group A's memory.

## Connections
- [[.test_cross_group_member_write_is_blocked()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/Enum