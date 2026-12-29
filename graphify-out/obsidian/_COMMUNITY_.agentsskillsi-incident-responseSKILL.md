---
type: community
members: 8
---

# .agents/skills/i-incident-response/SKILL.md

**Members:** 8 nodes

## Members
- [[.test_clean_when_installed_but_no_report()_1]] - code - gateway/tests/test_scanner_integration.py
- [[.test_infected_report()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_not_run_when_no_report()]] - code - gateway/tests/test_scanner_integration.py
- [[Return True if clamd Unix socket tmpclamd.ctl is connectable.]] - rationale - gateway/security/scanner_integration.py
- [[Return latest ClamAV scan summary from saved reports.      When ClamAV is instal]] - rationale - gateway/security/scanner_integration.py
- [[TestGetClamavSummary]] - code - gateway/tests/test_scanner_integration.py
- [[_is_clamd_running()]] - code - gateway/security/scanner_integration.py
- [[get_clamav_summary()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/agents/skills/i-incident-response/SKILLmd
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_TestOpProxyEndpoint]]
- 2 edges to [[_COMMUNITY_app_main.c]]
- 2 edges to [[_COMMUNITY_Mac App Discovery Skill]]
- 1 edge to [[_COMMUNITY_.scan()]]
- 1 edge to [[_COMMUNITY_Community 2069]]
- 1 edge to [[_COMMUNITY_ControlCenter]]
- 1 edge to [[_COMMUNITY_ADR-006 Multi-Runtime Container Support]]

## Top bridge nodes
- [[get_clamav_summary()]] - degree 12, connects to 5 communities
- [[TestGetClamavSummary]] - degree 4, connects to 1 community
- [[_is_clamd_running()]] - degree 3, connects to 1 community
- [[.test_not_run_when_no_report()]] - degree 3, connects to 1 community
- [[.test_clean_when_installed_but_no_report()_1]] - degree 3, connects to 1 community