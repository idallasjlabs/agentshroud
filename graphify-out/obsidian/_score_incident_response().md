---
source_file: "gateway/security/scanner_integration.py"
type: "code"
community: "ADR-006: Multi-Runtime Container Support"
location: "L1244"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ADR-006_Multi-Runtime_Container_Support
---

# _score_incident_response()

## Connections
- [[.test_one_when_no_tools()]] - `calls` [EXTRACTED]
- [[.test_three_when_both_running()]] - `calls` [EXTRACTED]
- [[.test_two_when_falco_running()]] - `calls` [EXTRACTED]
- [[Any_64]] - `references` [EXTRACTED]
- [[Path_20]] - `calls` [EXTRACTED]
- [[Score domain 12 Incident Response (0-5).      1=SOC exists, 2=Falco running, 3=]] - `rationale_for` [EXTRACTED]
- [[_app_state_has()]] - `calls` [EXTRACTED]
- [[compute_scorecard()]] - `calls` [EXTRACTED]
- [[scanner_integration.py]] - `contains` [EXTRACTED]
- [[test_scanner_integration.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/ADR-006_Multi-Runtime_Container_Support