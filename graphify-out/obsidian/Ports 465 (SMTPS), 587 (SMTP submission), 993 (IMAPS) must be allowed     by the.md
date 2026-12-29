---
source_file: "gateway/tests/test_egress_filter.py"
type: "rationale"
community: "ToolACLEnforcer"
location: "L583"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ToolACLEnforcer
---

# Ports 465 (SMTPS), 587 (SMTP submission), 993 (IMAPS) must be allowed     by the

## Connections
- [[TestSMTPIMAPPorts]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ToolACLEnforcer