---
source_file: "gateway/tests/test_shared_memory_write_acl.py"
type: "rationale"
community: "test_shared_memory_write_acl.py"
location: "L107"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_shared_memory_write_aclpy
---

# A member of group B cannot write into group A's memory.

## Connections
- [[dot-test_cross_group_member_write_is_blocked()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_shared_memory_write_aclpy
