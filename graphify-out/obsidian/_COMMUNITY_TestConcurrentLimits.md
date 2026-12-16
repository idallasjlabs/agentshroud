---
type: community
members: 10
---

# TestConcurrentLimits

**Members:** 10 nodes

## Members
- [[dot-test_deregister_frees_slot()]] - code - gateway/tests/test_subagent_monitor.py
- [[dot-test_deregister_subagent()]] - code - gateway/tests/test_subagent_monitor.py
- [[dot-test_enforce_mode_blocks_over_limit()]] - code - gateway/tests/test_subagent_monitor.py
- [[dot-test_list_active_subagents()]] - code - gateway/tests/test_subagent_monitor.py
- [[dot-test_monitor_mode_allows_over_limit()]] - code - gateway/tests/test_subagent_monitor.py
- [[dot-test_register_subagent()]] - code - gateway/tests/test_subagent_monitor.py
- [[dot-test_subagent_info_has_spawn_time()]] - code - gateway/tests/test_subagent_monitor.py
- [[Monitor mode flags but allows.]] - rationale - gateway/tests/test_subagent_monitor.py
- [[TestConcurrentLimits]] - code - gateway/tests/test_subagent_monitor.py
- [[TestSubagentTracking]] - code - gateway/tests/test_subagent_monitor.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestConcurrentLimits
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_SubagentMonitor]]

## Top bridge nodes
- [[TestConcurrentLimits]] - degree 5, connects to 1 community
- [[TestSubagentTracking]] - degree 5, connects to 1 community
