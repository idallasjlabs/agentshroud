---
type: community
members: 8
---

# agentshroud-gateway

**Members:** 8 nodes

## Members
- [[.test_append_targets_correct_agent_list()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_dry_run_writes_nothing()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_entry_to_py_handles_none_cvss()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_entry_to_py_roundtrips()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_string_literals_match_black_quote_preference()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[CI runs black on gateway; an appended registry block must already be clean.]] - rationale - gateway/tests/test_sync_cve_registry_ghsa.py
- [[TestSerialization_2]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[_exec_registry()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/agentshroud-gateway
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_TestScoreLoggingMonitoring]]
- 4 edges to [[_COMMUNITY_Seccomp Profiles]]
- 2 edges to [[_COMMUNITY_Available MCP Servers]]
- 1 edge to [[_COMMUNITY_macOS System Administrator (MAC)]]

## Top bridge nodes
- [[_exec_registry()]] - degree 4, connects to 3 communities
- [[.test_append_targets_correct_agent_list()]] - degree 4, connects to 2 communities
- [[.test_entry_to_py_roundtrips()]] - degree 3, connects to 2 communities
- [[.test_entry_to_py_handles_none_cvss()]] - degree 3, connects to 2 communities
- [[.test_dry_run_writes_nothing()]] - degree 3, connects to 2 communities