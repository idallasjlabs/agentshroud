---
source_file: "gateway/security/scanner_integration.py"
type: "code"
community: "ADR-006: Multi-Runtime Container Support"
location: "L1034"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ADR-006_Multi-Runtime_Container_Support
---

# _score_runtime_protection()

## Connections
- [[.test_initial_when_not_run()_1]] - `calls` [EXTRACTED]
- [[.test_managed_when_has_criticals()]] - `calls` [EXTRACTED]
- [[.test_optimizing_when_clean_zero_findings()]] - `calls` [EXTRACTED]
- [[Any_64]] - `references` [EXTRACTED]
- [[Score domain 5 Runtime Protection (0-5).      1=module exists, 2=running with c]] - `rationale_for` [EXTRACTED]
- [[compute_scorecard()]] - `calls` [EXTRACTED]
- [[scanner_integration.py]] - `contains` [EXTRACTED]
- [[test_scanner_integration.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/ADR-006_Multi-Runtime_Container_Support