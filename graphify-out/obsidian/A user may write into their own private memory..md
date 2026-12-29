---
source_file: "gateway/tests/test_shared_memory_write_acl.py"
type: "rationale"
community: "DifferentialPIIDetector"
location: "L178"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/DifferentialPIIDetector
---

# A user may write into their own private memory.

## Connections
- [[.test_self_write_succeeds()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/DifferentialPIIDetector