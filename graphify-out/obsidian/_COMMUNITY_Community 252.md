---
type: community
members: 39
---

# Community 252

**Members:** 39 nodes

## Members
- [[.__init__()_115]] - code - gateway/security/module_stats.py
- [[.can_use_tool()]] - code - gateway/security/tool_acl.py
- [[.can_use_tool_from_origin()]] - code - gateway/security/tool_acl.py
- [[.can_use_tool_in_group_context()]] - code - gateway/security/tool_acl.py
- [[.record()_2]] - code - gateway/security/module_stats.py
- [[.reset()_1]] - code - gateway/security/module_stats.py
- [[.setup_method()_13]] - code - gateway/tests/test_module_stats.py
- [[.setup_method()_14]] - code - gateway/tests/test_module_stats.py
- [[.snapshot()]] - code - gateway/security/module_stats.py
- [[.test_allowed_egress_counts_as_allowed()]] - code - gateway/tests/test_module_stats.py
- [[.test_denied_egress_counts_as_blocked()]] - code - gateway/tests/test_module_stats.py
- [[.test_record_decision_helper()]] - code - gateway/tests/test_module_stats.py
- [[.test_record_decision_never_raises()]] - code - gateway/tests/test_module_stats.py
- [[.test_tool_acl_can_use_tool_records()]] - code - gateway/tests/test_module_stats.py
- [[Authorize a tool call, refusing owner elevation over an unverified origin.]] - rationale - gateway/security/tool_acl.py
- [[Check whether user_id may invoke tool_name when acting inside a group workspace.]] - rationale - gateway/security/tool_acl.py
- [[Decision]] - code - gateway/security/module_stats.py
- [[Ergonomic recorder for enforcement points — never raises.      ``sanitized=True`]] - rationale - gateway/security/module_stats.py
- [[ModuleStatsCollector]] - code - gateway/security/module_stats.py
- [[Public entry — records the decision for the SOC heat-map (SCRUM-80),         the_1]] - rationale - gateway/security/tool_acl.py
- [[Record one enforcement decision for ``module``.          Never raises an unknow]] - rationale - gateway/security/module_stats.py
- [[Return a per-module stats snapshot with totals and block rate.]] - rationale - gateway/security/module_stats.py
- [[SCRUM-80 F1 regression — a DENIED egress attempt must count as blocked.      The]] - rationale - gateway/tests/test_module_stats.py
- [[SCRUM-80 — the record helper + wrapped enforcement points feed real data.]] - rationale - gateway/tests/test_module_stats.py
- [[TestEgressWiringEndToEnd]] - code - gateway/tests/test_module_stats.py
- [[TestEnforcementWiring]] - code - gateway/tests/test_module_stats.py
- [[Thread-safe per-module allowblocksanitize counters.]] - rationale - gateway/security/module_stats.py
- [[get_collector()]] - code - gateway/security/module_stats.py
- [[module_stats.py]] - code - gateway/security/module_stats.py
- [[record_decision()]] - code - gateway/security/module_stats.py
- [[test_block_rate_computed()]] - code - gateway/tests/test_module_stats.py
- [[test_empty_module_zero_rate_not_division_error()]] - code - gateway/tests/test_module_stats.py
- [[test_module_stats.py]] - code - gateway/tests/test_module_stats.py
- [[test_record_and_snapshot()]] - code - gateway/tests/test_module_stats.py
- [[test_record_ignores_invalid_decision_safely()]] - code - gateway/tests/test_module_stats.py
- [[test_reset()]] - code - gateway/tests/test_module_stats.py
- [[test_sanitize_decision()]] - code - gateway/tests/test_module_stats.py
- [[test_thread_safe_under_concurrency()]] - code - gateway/tests/test_module_stats.py
- [[test_unknown_module_created_on_demand()]] - code - gateway/tests/test_module_stats.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_252
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_Community 5]]
- 7 edges to [[_COMMUNITY_Community 6]]
- 3 edges to [[_COMMUNITY_Community 7]]
- 2 edges to [[_COMMUNITY_Community 1608]]
- 2 edges to [[_COMMUNITY_Community 28]]
- 2 edges to [[_COMMUNITY_Community 8]]
- 1 edge to [[_COMMUNITY_Community 45]]
- 1 edge to [[_COMMUNITY_Community 300]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 1252]]

## Top bridge nodes
- [[record_decision()]] - degree 17, connects to 6 communities
- [[test_module_stats.py]] - degree 17, connects to 2 communities
- [[TestEnforcementWiring]] - degree 11, connects to 2 communities
- [[TestEgressWiringEndToEnd]] - degree 10, connects to 2 communities
- [[.can_use_tool()]] - degree 6, connects to 2 communities