---
source_file: "gateway/security/trivy_report.py"
type: "code"
community: "test_security_toolchain.py"
location: "L107"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_security_toolchainpy
---

# parse_trivy_output()

## Connections
- [[dot-test_custom_prefix()]] - `calls` [EXTRACTED]
- [[dot-test_default_prefix()]] - `calls` [EXTRACTED]
- [[dot-test_log_dir_created_if_missing()]] - `calls` [EXTRACTED]
- [[dot-test_parse_affected_packages()]] - `calls` [EXTRACTED]
- [[dot-test_parse_counts_by_severity()]] - `calls` [EXTRACTED]
- [[dot-test_parse_empty_output()]] - `calls` [EXTRACTED]
- [[dot-test_parse_has_timestamp()]] - `calls` [EXTRACTED]
- [[dot-test_parse_no_results_key()]] - `calls` [EXTRACTED]
- [[dot-test_parse_scanner_name()]] - `calls` [EXTRACTED]
- [[dot-test_parse_top_cves_limited()]] - `calls` [EXTRACTED]
- [[dot-test_parse_top_cves_ordered_by_severity()]] - `calls` [EXTRACTED]
- [[dot-test_parse_total_vulnerabilities()]] - `calls` [EXTRACTED]
- [[dot-test_parse_unknown_severity()]] - `calls` [EXTRACTED]
- [[dot-test_report_content_persisted()]] - `calls` [EXTRACTED]
- [[dot-test_summary_clean()_1]] - `calls` [EXTRACTED]
- [[dot-test_summary_critical()]] - `calls` [EXTRACTED]
- [[dot-test_summary_top_cves_ids()]] - `calls` [EXTRACTED]
- [[dot-test_summary_warning_high_only()]] - `calls` [EXTRACTED]
- [[Any_40]] - `references` [EXTRACTED]
- [[Parse raw Trivy JSON output into a structured summary. Args raw Raw JSON…]] - `rationale_for` [EXTRACTED]
- [[run_trivy_scan()_2]] - `calls` [EXTRACTED]
- [[test_security_toolchain.py]] - `imports` [EXTRACTED]
- [[trivy_report.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_security_toolchainpy
