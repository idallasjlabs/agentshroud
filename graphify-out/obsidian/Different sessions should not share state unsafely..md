---
source_file: "gateway/tests/test_security_audit.py"
type: "rationale"
community: "api.py"
location: "L344"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/apipy
---

# Different sessions should not share state unsafely.

## Connections
- [[.test_session_isolation()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/apipy