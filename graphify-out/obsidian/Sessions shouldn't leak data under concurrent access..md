---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "rationale"
community: "lifespan.py"
location: "L274"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/lifespanpy
---

# Sessions shouldn't leak data under concurrent access.

## Connections
- [[dot-test_context_guard_session_isolation_under_load()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/lifespanpy
