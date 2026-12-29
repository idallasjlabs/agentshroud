---
source_file: "gateway/tests/test_security_audit.py"
type: "rationale"
community: "api.py"
location: "L401"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/apipy
---

# Reject JWTs with alg=none (classic attack).

## Connections
- [[.test_reject_none_algorithm()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/apipy