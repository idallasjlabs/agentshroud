---
source_file: "gateway/tests/test_egress_approval.py"
type: "rationale"
community: "test_security_audit.py"
location: "L352"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_security_auditpy
---

# Second call within 1 hour for the same (agent_id, domain) is suppressed.

## Connections
- [[.test_log_external_decision_throttle_same_agent_domain()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_security_auditpy