---
source_file: "gateway/security/scanner_integration.py"
type: "code"
community: "ADR-006: Multi-Runtime Container Support"
location: "L880"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ADR-006_Multi-Runtime_Container_Support
---

# aggregate_results()

## Connections
- [[.test_overall_clean_when_all_clean()]] - `calls` [EXTRACTED]
- [[.test_overall_critical_when_any_critical()]] - `calls` [EXTRACTED]
- [[.test_overall_not_configured_when_all_not_run()]] - `calls` [EXTRACTED]
- [[.test_overall_warning_when_high_only()]] - `calls` [EXTRACTED]
- [[.test_scanners_dict_has_all_tools()]] - `calls` [EXTRACTED]
- [[.test_timestamp_present()]] - `calls` [EXTRACTED]
- [[.test_totals_sum_across_scanners()]] - `calls` [EXTRACTED]
- [[Aggregate results from all security scanners into a unified dict.      Returns]] - `rationale_for` [EXTRACTED]
- [[Any_64]] - `references` [EXTRACTED]
- [[get_clamav_summary()]] - `calls` [EXTRACTED]
- [[get_falco_summary()]] - `calls` [EXTRACTED]
- [[get_fluent_bit_summary()]] - `calls` [EXTRACTED]
- [[get_openscap_summary()]] - `calls` [EXTRACTED]
- [[get_scanner_results()]] - `calls` [EXTRACTED]
- [[get_trivy_summary()]] - `calls` [EXTRACTED]
- [[get_wazuh_summary()]] - `calls` [EXTRACTED]
- [[router.py_1]] - `imports` [EXTRACTED]
- [[scanner_integration.py]] - `contains` [EXTRACTED]
- [[test_scanner_integration.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/ADR-006_Multi-Runtime_Container_Support