---
type: community
members: 7
---

# TestScoreLoggingMonitoring

**Members:** 7 nodes

## Members
- [[.test_append_on_unlocatable_list_exits_nonzero()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_edit_that_does_not_add_n_entries_is_rejected()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_feed_fetch_failure_is_not_reported_as_zero_new()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_main_exits_nonzero_when_an_agent_fails()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_nvd_layout_failure_exits_nonzero()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[An unreachable feed must fail the run, not print '0 new' and exit 0.]] - rationale - gateway/tests/test_sync_cve_registry_ghsa.py
- [[TestFailsLoudly]] - code - gateway/tests/test_sync_cve_registry_ghsa.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestScoreLoggingMonitoring
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_check-vendor-compat.sh]]
- 1 edge to [[_COMMUNITY_Available MCP Servers]]
- 1 edge to [[_COMMUNITY_Seccomp Profiles]]

## Top bridge nodes
- [[.test_append_on_unlocatable_list_exits_nonzero()]] - degree 3, connects to 2 communities
- [[TestFailsLoudly]] - degree 6, connects to 1 community
- [[.test_feed_fetch_failure_is_not_reported_as_zero_new()]] - degree 3, connects to 1 community
- [[.test_edit_that_does_not_add_n_entries_is_rejected()]] - degree 2, connects to 1 community
- [[.test_nvd_layout_failure_exits_nonzero()]] - degree 2, connects to 1 community