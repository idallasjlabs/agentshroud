---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "rationale"
community: "test_security_audit.py"
location: "L274"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_security_auditpy
---

# Sessions shouldn't leak data under concurrent access.

## Connections
- [[dot-test_context_guard_session_isolation_under_load()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_security_auditpy
