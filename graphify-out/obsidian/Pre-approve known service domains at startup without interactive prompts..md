---
source_file: "gateway/security/egress_approval.py"
type: "rationale"
community: "test_security_audit.py"
location: "L205"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_security_auditpy
---

# Pre-approve known service domains at startup without interactive prompts.

## Connections
- [[.preload_permanent_rules()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_security_auditpy