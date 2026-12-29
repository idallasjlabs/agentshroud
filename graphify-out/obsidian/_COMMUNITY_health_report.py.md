---
type: community
members: 5
---

# health_report.py

**Members:** 5 nodes

## Members
- [[.test_apply_writes_registry_and_gap()]] - code - gateway/tests/test_triage_cve_mitigations.py
- [[.test_dry_run_writes_nothing()_1]] - code - gateway/tests/test_triage_cve_mitigations.py
- [[.test_gap_report_reflects_full_registry_not_just_this_runs_delta()]] - code - gateway/tests/test_triage_cve_mitigations.py
- [[.test_unknown_agent_errors()]] - code - gateway/tests/test_triage_cve_mitigations.py
- [[TestMain_1]] - code - gateway/tests/test_triage_cve_mitigations.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/health_reportpy
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_openclawskillsi-crSKILL]]
- 3 edges to [[_COMMUNITY_Error Index]]
- 1 edge to [[_COMMUNITY_EgressAction]]

## Top bridge nodes
- [[TestMain_1]] - degree 6, connects to 2 communities
- [[.test_apply_writes_registry_and_gap()]] - degree 3, connects to 2 communities
- [[.test_gap_report_reflects_full_registry_not_just_this_runs_delta()]] - degree 3, connects to 2 communities
- [[.test_dry_run_writes_nothing()_1]] - degree 2, connects to 1 community
- [[.test_unknown_agent_errors()]] - degree 2, connects to 1 community