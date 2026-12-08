---
type: community
members: 75
---

# test_security_toolchain.py

**Members:** 75 nodes

## Members
- [[dot-test_all_clean()_1]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_categorize_empty()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_categorize_mixed()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_empty_summaries()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_error_status_gets_50()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_format_report_string()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_generate_report()_1]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_grade_a()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_grade_b()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_grade_c()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_grade_d()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_grade_f()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_history_persistence()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_is_agentshroud_rule_false()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_is_agentshroud_rule_true()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_mixed_severities()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_one_critical()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_container_info()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_critical_alert()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_empty_alert()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_valid_alert()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_partial_tools()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_perfect_score()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_read_alerts_missing_dir()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_score_floor()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_clean()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_clean()_1]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_top_rules()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_with_alerts()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_with_rootkit()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_trend_empty_db()]] - code - gateway/tests/test_security_toolchain.py
- [[Any_20]] - code
- [[Any_21]] - code
- [[Calculate score for a single tool (0-100). Args summary Tool summary dict…]] - rationale - gateway/security/health_report.py
- [[Calculate weighted overall security score. Args summaries Dict mapping tool…]] - rationale - gateway/security/health_report.py
- [[Categorize alerts by severity. Args alerts List of parsed alerts. Returns…]] - rationale - gateway/security/falco_monitor.py
- [[Check if a rule is AgentShroud-specific. Args rule_name Falco rule name.…]] - rationale - gateway/security/falco_monitor.py
- [[Connection_1]] - code
- [[Convert score to letter grade. Args score Numeric score (0-100). Returns…]] - rationale - gateway/security/health_report.py
- [[Extend AGENTSHROUD_RULES with bot-specific name prefixes. Called at gateway…]] - rationale - gateway/security/falco_monitor.py
- [[Format a health report as a human-readable string. Args report Full report…]] - rationale - gateway/security/health_report.py
- [[Generate a full health report. Args summaries Dict mapping tool name to…]] - rationale - gateway/security/health_report.py
- [[Generate a summary dict suitable for the health report. Args alerts List of…]] - rationale - gateway/security/falco_monitor.py
- [[Get score trend for the last N days. Args days Number of days to look back.…]] - rationale - gateway/security/health_report.py
- [[Initialize the SQLite database for history tracking. Args db_path Path to…]] - rationale - gateway/security/health_report.py
- [[Parse a single Falco alert. Args raw Raw Falco alert JSON. Returns Parsed…]] - rationale - gateway/security/falco_monitor.py
- [[Path_30]] - code
- [[Read Falco alerts from the alert directory. Args alert_dir Directory…]] - rationale - gateway/security/falco_monitor.py
- [[Save a health report to history. Args score Overall score. grade Letter…]] - rationale - gateway/security/health_report.py
- [[TestFalcoCategorize]] - code - gateway/tests/test_security_toolchain.py
- [[TestFalcoParser]] - code - gateway/tests/test_security_toolchain.py
- [[TestFalcoSummary_1]] - code - gateway/tests/test_security_toolchain.py
- [[TestHealthOverallScore]] - code - gateway/tests/test_security_toolchain.py
- [[TestHealthReport]] - code - gateway/tests/test_security_toolchain.py
- [[TestHealthScoring]] - code - gateway/tests/test_security_toolchain.py
- [[TestWazuhSummary_1]] - code - gateway/tests/test_security_toolchain.py
- [[Tests for the security toolchain modules. Covers Trivy, ClamAV, Falco, Wazuh,…]] - rationale - gateway/tests/test_security_toolchain.py
- [[calculate_overall_score()]] - code - gateway/security/health_report.py
- [[calculate_tool_score()]] - code - gateway/security/health_report.py
- [[categorize_alerts()]] - code - gateway/security/falco_monitor.py
- [[configure_rules()]] - code - gateway/security/falco_monitor.py
- [[datetime_2]] - code
- [[falco_monitor.py]] - code - gateway/security/falco_monitor.py
- [[format_report()]] - code - gateway/security/health_report.py
- [[generate_report()]] - code - gateway/security/health_report.py
- [[generate_summary()_1]] - code - gateway/security/falco_monitor.py
- [[get_trend()]] - code - gateway/security/health_report.py
- [[health_report.py]] - code - gateway/security/health_report.py
- [[init_db()]] - code - gateway/security/health_report.py
- [[is_agentshroud_rule()]] - code - gateway/security/falco_monitor.py
- [[parse_alert()]] - code - gateway/security/falco_monitor.py
- [[read_alerts()]] - code - gateway/security/falco_monitor.py
- [[save_to_history()]] - code - gateway/security/health_report.py
- [[score_to_grade()]] - code - gateway/security/health_report.py
- [[test_security_toolchain.py]] - code - gateway/tests/test_security_toolchain.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_security_toolchainpy
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_parse_trivy_output]]
- 7 edges to [[_COMMUNITY_get_wazuh_summary]]
- 5 edges to [[_COMMUNITY_FalcoAlertWatcher]]
- 4 edges to [[_COMMUNITY_test_security_audit.py]]
- 4 edges to [[_COMMUNITY_test_clamav_pipeline.py]]
- 3 edges to [[_COMMUNITY_parse_clamscan_output]]
- 3 edges to [[_COMMUNITY_run_trivy_scan]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_scanner_integration.py]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_TestStartupScannerKeying]]
- 1 edge to [[_COMMUNITY_lifespan]]
- 1 edge to [[_COMMUNITY_test_alert_dispatcher_retry.py]]

## Top bridge nodes
- [[test_security_toolchain.py]] - degree 49, connects to 8 communities
- [[falco_monitor.py]] - degree 13, connects to 4 communities
- [[read_alerts()]] - degree 11, connects to 3 communities
- [[health_report.py]] - degree 11, connects to 2 communities
- [[generate_summary()_1]] - degree 8, connects to 2 communities
