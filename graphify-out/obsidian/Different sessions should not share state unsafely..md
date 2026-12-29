---
source_file: "gateway/tests/test_security_audit.py"
type: "rationale"
community: "TestNewPatternsV080"
location: "L344"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestNewPatternsV080
---

# Different sessions should not share state unsafely.

## Connections
- [[.test_session_isolation()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestNewPatternsV080