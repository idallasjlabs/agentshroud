---
type: community
members: 8
---

# Community 1400

**Members:** 8 nodes

## Members
- [[.test_clean_when_installed_not_running()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_not_run_when_no_alert_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_summary_for_empty_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[Return True if a non-zombie falco process is running inside this container.]] - rationale - gateway/security/scanner_integration.py
- [[Return latest Falco alert summary from the local alert directory. CC-20 If…]] - rationale - gateway/security/scanner_integration.py
- [[TestGetFalcoSummary]] - code - gateway/tests/test_scanner_integration.py
- [[_is_falco_running()]] - code - gateway/security/scanner_integration.py
- [[get_falco_summary()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1400
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_Community 66]]
- 2 edges to [[_COMMUNITY_Community 233]]
- 2 edges to [[_COMMUNITY_Community 515]]
- 1 edge to [[_COMMUNITY_Community 189]]
- 1 edge to [[_COMMUNITY_Community 580]]

## Top bridge nodes
- [[get_falco_summary()]] - degree 12, connects to 5 communities
- [[TestGetFalcoSummary]] - degree 4, connects to 1 community
- [[_is_falco_running()]] - degree 3, connects to 1 community