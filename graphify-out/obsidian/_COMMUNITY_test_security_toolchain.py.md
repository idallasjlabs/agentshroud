---
type: community
members: 72
---

# test_security_toolchain.py

**Members:** 72 nodes

## Members
- [[dot-_handle_critical()]] - code - gateway/security/falco_monitor.py
- [[dot-_process_new_alerts()]] - code - gateway/security/falco_monitor.py
- [[dot-test_categorize_empty()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_categorize_mixed()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_custom_prefix()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_default_prefix()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_is_agentshroud_rule_false()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_is_agentshroud_rule_true()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_log_dir_created_if_missing()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_affected_packages()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_container_info()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_counts_by_severity()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_critical_alert()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_empty_alert()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_empty_output()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_has_timestamp()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_no_results_key()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_scanner_name()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_top_cves_limited()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_top_cves_ordered_by_severity()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_total_vulnerabilities()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_unknown_severity()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_valid_alert()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_read_alerts_missing_dir()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_report_content_persisted()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_clean()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_clean()_1]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_clean()_2]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_critical()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_error()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_top_cves_ids()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_top_rules()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_warning_high_only()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_with_alerts()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_with_rootkit()]] - code - gateway/tests/test_security_toolchain.py
- [[Any_40]] - code
- [[Any_41]] - code
- [[Categorize alerts by severity. Args alerts List of parsed alerts. Returns…]] - rationale - gateway/security/falco_monitor.py
- [[Check if a rule is AgentShroud-specific. Args rule_name Falco rule name.…]] - rationale - gateway/security/falco_monitor.py
- [[Custom report_prefix is used verbatim.]] - rationale - gateway/tests/test_security_toolchain.py
- [[Default report_prefix produces a 'trivy-' filename.]] - rationale - gateway/tests/test_security_toolchain.py
- [[Extend AGENTSHROUD_RULES with bot-specific name prefixes. Called at gateway…]] - rationale - gateway/security/falco_monitor.py
- [[Generate a summary dict suitable for the health report. Args alerts List of…]] - rationale - gateway/security/falco_monitor.py
- [[Generate a summary dict suitable for the health report. Args report Parsed…]] - rationale - gateway/security/trivy_report.py
- [[Parse a single Falco alert. Args raw Raw Falco alert JSON. Returns Parsed…]] - rationale - gateway/security/falco_monitor.py
- [[Parse raw Trivy JSON output into a structured summary. Args raw Raw JSON…]] - rationale - gateway/security/trivy_report.py
- [[Path_34]] - code
- [[Read Falco alerts from the alert directory. Args alert_dir Directory…]] - rationale - gateway/security/falco_monitor.py
- [[Save a Trivy report to the log directory. Args report Parsed report dict.…]] - rationale - gateway/security/trivy_report.py
- [[Saved file is valid JSON containing the report keys.]] - rationale - gateway/tests/test_security_toolchain.py
- [[TestFalcoCategorize]] - code - gateway/tests/test_security_toolchain.py
- [[TestFalcoParser]] - code - gateway/tests/test_security_toolchain.py
- [[TestFalcoSummary_1]] - code - gateway/tests/test_security_toolchain.py
- [[TestTrivyParser]] - code - gateway/tests/test_security_toolchain.py
- [[TestTrivySaveReport]] - code - gateway/tests/test_security_toolchain.py
- [[TestTrivySummary_1]] - code - gateway/tests/test_security_toolchain.py
- [[TestWazuhSummary_1]] - code - gateway/tests/test_security_toolchain.py
- [[Tests for the security toolchain modules. Covers Trivy, ClamAV, Falco, Wazuh,…]] - rationale - gateway/tests/test_security_toolchain.py
- [[categorize_alerts()]] - code - gateway/security/falco_monitor.py
- [[configure_rules()]] - code - gateway/security/falco_monitor.py
- [[datetime_2]] - code
- [[falco_monitor.py]] - code - gateway/security/falco_monitor.py
- [[generate_summary()]] - code - gateway/security/falco_monitor.py
- [[generate_summary()_1]] - code - gateway/security/trivy_report.py
- [[is_agentshroud_rule()]] - code - gateway/security/falco_monitor.py
- [[parse_alert()]] - code - gateway/security/falco_monitor.py
- [[parse_trivy_output()]] - code - gateway/security/trivy_report.py
- [[read_alerts()]] - code - gateway/security/falco_monitor.py
- [[save_report creates the log directory if it does not exist.]] - rationale - gateway/tests/test_security_toolchain.py
- [[save_report()]] - code - gateway/security/trivy_report.py
- [[test_security_toolchain.py]] - code - gateway/tests/test_security_toolchain.py
- [[trivy_report.py]] - code - gateway/security/trivy_report.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_security_toolchainpy
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_generate_report]]
- 7 edges to [[_COMMUNITY_get_wazuh_summary]]
- 7 edges to [[_COMMUNITY_run_trivy_scan]]
- 6 edges to [[_COMMUNITY_FalcoAlertWatcher]]
- 5 edges to [[_COMMUNITY_parse_clamscan_output]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_scanner_integration.py]]
- 3 edges to [[_COMMUNITY_daily_cve_report.py]]
- 2 edges to [[_COMMUNITY_asyncio_6]]
- 2 edges to [[_COMMUNITY_test_security_audit.py]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_AlertDispatcher]]
- 1 edge to [[_COMMUNITY_TestStartupScannerKeying]]
- 1 edge to [[_COMMUNITY_TestAlertDispatcher]]
- 1 edge to [[_COMMUNITY__make_report]]
- 1 edge to [[_COMMUNITY_lifespan]]
- 1 edge to [[_COMMUNITY_PipelineAction]]
- 1 edge to [[_COMMUNITY_test_daily_cve_report.py]]
- 1 edge to [[_COMMUNITY_test_alert_dispatcher_retry.py]]

## Top bridge nodes
- [[test_security_toolchain.py]] - degree 49, connects to 9 communities
- [[trivy_report.py]] - degree 9, connects to 5 communities
- [[falco_monitor.py]] - degree 13, connects to 4 communities
- [[generate_summary()_1]] - degree 8, connects to 4 communities
- [[read_alerts()]] - degree 11, connects to 3 communities
