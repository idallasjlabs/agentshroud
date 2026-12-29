---
source_file: "gateway/security/scanner_integration.py"
type: "code"
community: "app_main.c"
location: "L777"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/app_mainc
---

# get_openscap_summary()

## Connections
- [[.test_clean_report()]] - `calls` [EXTRACTED]
- [[.test_critical_on_critical_findings()]] - `calls` [EXTRACTED]
- [[.test_not_run_when_no_report()_1]] - `calls` [EXTRACTED]
- [[.test_warning_on_failures()]] - `calls` [EXTRACTED]
- [[Any_64]] - `references` [EXTRACTED]
- [[Return latest OpenSCAP compliance summary from saved reports.]] - `rationale_for` [EXTRACTED]
- [[_load_latest_json()]] - `calls` [EXTRACTED]
- [[aggregate_results()]] - `calls` [EXTRACTED]
- [[compute_scorecard()]] - `calls` [EXTRACTED]
- [[scanner_integration.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/app_mainc