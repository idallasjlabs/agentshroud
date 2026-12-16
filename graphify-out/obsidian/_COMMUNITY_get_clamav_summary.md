---
type: community
members: 8
---

# get_clamav_summary

**Members:** 8 nodes

## Members
- [[dot-test_clean_when_installed_but_no_report()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_infected_report()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_not_run_when_no_report()]] - code - gateway/tests/test_scanner_integration.py
- [[Return True if clamd Unix socket tmpclamd.ctl is connectable.]] - rationale - gateway/security/scanner_integration.py
- [[Return latest ClamAV scan summary from saved reports. When ClamAV is installed…]] - rationale - gateway/security/scanner_integration.py
- [[TestGetClamavSummary]] - code - gateway/tests/test_scanner_integration.py
- [[_is_clamd_running()]] - code - gateway/security/scanner_integration.py
- [[get_clamav_summary()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/get_clamav_summary
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_scanner_integration.py]]
- 2 edges to [[_COMMUNITY_test_scanner_integration.py]]
- 2 edges to [[_COMMUNITY_Any]]
- 1 edge to [[_COMMUNITY_get_trivy_summary]]
- 1 edge to [[_COMMUNITY_get_wazuh_summary]]

## Top bridge nodes
- [[get_clamav_summary()]] - degree 12, connects to 5 communities
- [[TestGetClamavSummary]] - degree 4, connects to 1 community
- [[_is_clamd_running()]] - degree 3, connects to 1 community
