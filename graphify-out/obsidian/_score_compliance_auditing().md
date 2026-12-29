---
source_file: "gateway/security/scanner_integration.py"
type: "code"
community: "ADR-006: Multi-Runtime Container Support"
location: "L1179"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ADR-006_Multi-Runtime_Container_Support
---

# _score_compliance_auditing()

## Connections
- [[.test_defined_when_all_passing_no_report_on_disk()]] - `calls` [EXTRACTED]
- [[.test_defined_when_oscap_binary_present()]] - `calls` [EXTRACTED]
- [[.test_managed_when_has_failures()]] - `calls` [EXTRACTED]
- [[.test_zero_when_not_run()]] - `calls` [EXTRACTED]
- [[Any_64]] - `references` [EXTRACTED]
- [[Score domain 10 Compliance Auditing (0-5).      0=not run, 2=has failures, 3=ze]] - `rationale_for` [EXTRACTED]
- [[_is_fresh()]] - `calls` [EXTRACTED]
- [[compute_scorecard()]] - `calls` [EXTRACTED]
- [[scanner_integration.py]] - `contains` [EXTRACTED]
- [[test_scanner_integration.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/ADR-006_Multi-Runtime_Container_Support