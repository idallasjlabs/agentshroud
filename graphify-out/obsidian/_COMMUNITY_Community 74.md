---
type: community
members: 64
---

# Community 74

**Members:** 64 nodes

## Members
- [[.__init__()_67]] - code - gateway/security/subagent_monitor.py
- [[._log_event()]] - code - gateway/security/subagent_monitor.py
- [[.check_tool_usage()]] - code - gateway/security/subagent_monitor.py
- [[.deregister()]] - code - gateway/security/subagent_monitor.py
- [[.get_active()]] - code - gateway/security/subagent_monitor.py
- [[.get_audit_log()_3]] - code - gateway/security/subagent_monitor.py
- [[.get_flagged_events()]] - code - gateway/security/subagent_monitor.py
- [[.kill_agent()]] - code - gateway/security/subagent_monitor.py
- [[.kill_all()]] - code - gateway/security/subagent_monitor.py
- [[.register_spawn()]] - code - gateway/security/subagent_monitor.py
- [[.test_audit_filterable_by_agent()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_audit_has_timestamps()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_default_mode_is_enforce()_5]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_deregister_frees_slot()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_deregister_logged()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_deregister_subagent()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_enforce_mode_blocks_over_limit()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_enforce_mode_blocks_trust_violation()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_generous_concurrent_default()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_kill_logs_event()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_kill_specific_agent()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_kill_switch_marks_all_for_termination()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_kill_switch_propagates_to_children()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_list_active_subagents()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_monitor_mode_allows_all_tools()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_monitor_mode_allows_over_limit()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_nested_subagent_inherits_chain()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_register_subagent()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_spawn_logged()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_subagent_cannot_exceed_parent()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_subagent_info_has_spawn_time()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_subagent_inherits_parent_trust()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_tool_usage_logged()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_tool_within_trust_allowed()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_trust_inheritance_default_on()]] - code - gateway/tests/test_subagent_monitor.py
- [[.test_trust_violation_flagged()]] - code - gateway/tests/test_subagent_monitor.py
- [[Default mode is enforce after v0.8.0 enforcement hardening._2]] - rationale - gateway/tests/test_subagent_monitor.py
- [[Enum_15]] - code
- [[If sub-agent tries tool above its trust, flag it.]] - rationale - gateway/tests/test_subagent_monitor.py
- [[In monitor mode, even trust violations are allowed (just flagged).]] - rationale - gateway/tests/test_subagent_monitor.py
- [[Monitor mode flags but allows.]] - rationale - gateway/tests/test_subagent_monitor.py
- [[SubagentEvent]] - code - gateway/security/subagent_monitor.py
- [[SubagentEventType]] - code - gateway/security/subagent_monitor.py
- [[SubagentInfo]] - code - gateway/security/subagent_monitor.py
- [[SubagentMonitor]] - code - gateway/security/subagent_monitor.py
- [[SubagentMonitorConfig]] - code - gateway/security/subagent_monitor.py
- [[TestAuditTrail_1]] - code - gateway/tests/test_subagent_monitor.py
- [[TestConcurrentLimits]] - code - gateway/tests/test_subagent_monitor.py
- [[TestKillSwitch_1]] - code - gateway/tests/test_subagent_monitor.py
- [[TestPermissionMonitoring]] - code - gateway/tests/test_subagent_monitor.py
- [[TestSubagentMonitorConfig]] - code - gateway/tests/test_subagent_monitor.py
- [[TestSubagentTracking]] - code - gateway/tests/test_subagent_monitor.py
- [[TestTrustInheritance]] - code - gateway/tests/test_subagent_monitor.py
- [[Tests for sub-agent oversight and monitoring.]] - rationale - gateway/tests/test_subagent_monitor.py
- [[ToolCheckResult]] - code - gateway/security/subagent_monitor.py
- [[default_config()_4]] - code - gateway/tests/test_subagent_monitor.py
- [[fixture_49]] - code
- [[monitor()_1]] - code - gateway/tests/test_subagent_monitor.py
- [[monitor_config()_2]] - code - gateway/tests/test_subagent_monitor.py
- [[str_10]] - code
- [[strict_config()_2]] - code - gateway/tests/test_subagent_monitor.py
- [[strict_monitor()]] - code - gateway/tests/test_subagent_monitor.py
- [[subagent_monitor.py_2]] - code - gateway/security/subagent_monitor.py
- [[test_subagent_monitor.py]] - code - gateway/tests/test_subagent_monitor.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_74
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_Community 25]]
- 3 edges to [[_COMMUNITY_Community 135]]
- 2 edges to [[_COMMUNITY_Community 71]]
- 2 edges to [[_COMMUNITY_Community 105]]
- 2 edges to [[_COMMUNITY_Community 147]]
- 1 edge to [[_COMMUNITY_Community 950]]
- 1 edge to [[_COMMUNITY_Community 485]]

## Top bridge nodes
- [[SubagentMonitor]] - degree 20, connects to 6 communities
- [[SubagentMonitorConfig]] - degree 12, connects to 3 communities
- [[subagent_monitor.py_2]] - degree 10, connects to 2 communities
- [[SubagentEvent]] - degree 6, connects to 2 communities
- [[SubagentEventType]] - degree 10, connects to 1 community