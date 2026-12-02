---
source_file: "gateway/security/consent_framework.py"
type: "code"
community: "Community 575"
location: "L40"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/Community_575
---

# ConsentDecision

## Connections
- [[.test_decision_approved()]] - `calls` [INFERRED]
- [[.test_decision_denied()]] - `calls` [INFERRED]
- [[.test_decision_has_timestamp()]] - `calls` [INFERRED]
- [[.validate_config()]] - `calls` [EXTRACTED]
- [[.validate_configs()]] - `references` [EXTRACTED]
- [[TestAuth_1]] - `uses` [INFERRED]
- [[TestConsentDecision]] - `uses` [INFERRED]
- [[TestPrivilegeEscalation]] - `uses` [INFERRED]
- [[consent_framework.py]] - `contains` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/Community_575