---
type: community
members: 18
---

# aggregate_results

**Members:** 18 nodes

## Members
- [[dot-_patch_all_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_clean_when_installed_but_no_report()_1]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_infected_report()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_not_run_when_no_report()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_overall_critical_when_any_critical()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_overall_not_configured_when_all_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_overall_warning_when_high_only()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_scanners_dict_has_all_tools()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_timestamp_present()_1]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_totals_sum_across_scanners()]] - code - gateway/tests/test_scanner_integration.py
- [[Aggregate results from all security scanners into a unified dict. Returns Dict…]] - rationale - gateway/security/scanner_integration.py
- [[Return True if clamd Unix socket tmpclamd.ctl is connectable.]] - rationale - gateway/security/scanner_integration.py
- [[Return latest ClamAV scan summary from saved reports. When ClamAV is installed…]] - rationale - gateway/security/scanner_integration.py
- [[TestAggregateResults_1]] - code - gateway/tests/test_scanner_integration.py
- [[TestGetClamavSummary]] - code - gateway/tests/test_scanner_integration.py
- [[_is_clamd_running()]] - code - gateway/security/scanner_integration.py
- [[aggregate_results()]] - code - gateway/security/scanner_integration.py
- [[get_clamav_summary()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/aggregate_results
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_test_scanner_integration.py]]
- 5 edges to [[_COMMUNITY_scanner_integration.py]]
- 3 edges to [[_COMMUNITY_get_wazuh_summary]]
- 2 edges to [[_COMMUNITY__load_latest_json]]
- 2 edges to [[_COMMUNITY_socrouter.py]]
- 1 edge to [[_COMMUNITY_get_trivy_summary]]

## Top bridge nodes
- [[aggregate_results()]] - degree 19, connects to 6 communities
- [[get_clamav_summary()]] - degree 12, connects to 4 communities
- [[dot-_patch_all_not_run()]] - degree 10, connects to 1 community
- [[TestAggregateResults_1]] - degree 9, connects to 1 community
- [[TestGetClamavSummary]] - degree 4, connects to 1 community
