---
type: community
members: 4
---

# Atlassian MCP Server (Jira + Confluence, concept

**Members:** 4 nodes

## Members
- [[.test_clamd_running_true_with_connectable_socket()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_fluent_bit_running_false_without_pidfile()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_fluent_bit_running_true_with_live_pid()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[TestSocketAndPidProbes]] - code - gateway/tests/test_scanner_integration_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Atlassian_MCP_Server_Jira__Confluence_concept
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_is_overloaded()]]
- 1 edge to [[_COMMUNITY_SCLClient]]

## Top bridge nodes
- [[TestSocketAndPidProbes]] - degree 4, connects to 1 community
- [[.test_fluent_bit_running_true_with_live_pid()]] - degree 2, connects to 1 community