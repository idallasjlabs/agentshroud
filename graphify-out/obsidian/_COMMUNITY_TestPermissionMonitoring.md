---
type: community
members: 5
---

# TestPermissionMonitoring

**Members:** 5 nodes

## Members
- [[dot-test_enforce_mode_blocks_trust_violation()]] - code - gateway/tests/test_subagent_monitor.py
- [[dot-test_monitor_mode_allows_all_tools()]] - code - gateway/tests/test_subagent_monitor.py
- [[dot-test_tool_usage_logged()]] - code - gateway/tests/test_subagent_monitor.py
- [[In monitor mode, even trust violations are allowed (just flagged).]] - rationale - gateway/tests/test_subagent_monitor.py
- [[TestPermissionMonitoring]] - code - gateway/tests/test_subagent_monitor.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestPermissionMonitoring
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_SubagentMonitor]]

## Top bridge nodes
- [[TestPermissionMonitoring]] - degree 5, connects to 1 community
