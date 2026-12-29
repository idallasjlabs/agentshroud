---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "rationale"
community: "api.py"
location: "L120"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/apipy
---

# Null bytes shouldn't bypass prompt guard.

## Connections
- [[.test_null_byte_in_prompt()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/apipy