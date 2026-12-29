---
type: community
members: 16
---

# .scan()

**Members:** 16 nodes

## Members
- [[.test_clean_when_installed_but_no_report()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_not_run_when_no_report_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_prefix_filter()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_generate_summary_output()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_most_recent_file()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_none_for_empty_directory()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_none_for_missing_directory()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_none_on_invalid_json()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_none_when_all_files_empty()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_skips_empty_files_returns_next_valid()]] - code - gateway/tests/test_scanner_integration.py
- [[Load the most recent JSON report file from a directory.      Args         direc]] - rationale - gateway/security/scanner_integration.py
- [[Return latest Trivy scan summary from saved reports.      When Trivy is installe]] - rationale - gateway/security/scanner_integration.py
- [[TestGetTrivySummary]] - code - gateway/tests/test_scanner_integration.py
- [[TestLoadLatestJson]] - code - gateway/tests/test_scanner_integration.py
- [[_load_latest_json()]] - code - gateway/security/scanner_integration.py
- [[get_trivy_summary()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/scan
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_TestOpProxyEndpoint]]
- 4 edges to [[_COMMUNITY_app_main.c]]
- 2 edges to [[_COMMUNITY_ADR-006 Multi-Runtime Container Support]]
- 2 edges to [[_COMMUNITY_Mac App Discovery Skill]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_.agentsskillsi-incident-responseSKILL]]
- 1 edge to [[_COMMUNITY_Community 2069]]
- 1 edge to [[_COMMUNITY_ControlCenter]]
- 1 edge to [[_COMMUNITY_AgentShroud Enterprise Governance for Autonomou]]
- 1 edge to [[_COMMUNITY_AgentTarget]]

## Top bridge nodes
- [[get_trivy_summary()]] - degree 14, connects to 7 communities
- [[_load_latest_json()]] - degree 14, connects to 3 communities
- [[TestLoadLatestJson]] - degree 8, connects to 1 community
- [[TestGetTrivySummary]] - degree 4, connects to 1 community
- [[.test_not_run_when_no_report_dir()]] - degree 3, connects to 1 community