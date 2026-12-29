---
type: community
members: 8
---

# EgressApprovalQueue

**Members:** 8 nodes

## Members
- [[.test_agentshroud_name_not_redacted()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_mcp_tool_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_workspace_internal_path_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[AgentShroud brand name must pass through unredacted (Fix C).]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test suite for the outbound information filter.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that sensitive MCP tool names are filtered.]] - rationale - gateway/tests/test_outbound_filter.py
- [[TestOutboundInfoFilter]] - code - gateway/tests/test_outbound_filter.py
- [[Workspace runtime paths should be redacted.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EgressApprovalQueue
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 2 edges to [[_COMMUNITY_security.py]]
- 1 edge to [[_COMMUNITY_Community 2196]]
- 1 edge to [[_COMMUNITY_1.4 Implementation Plan]]
- 1 edge to [[_COMMUNITY_Mode A — Single task]]
- 1 edge to [[_COMMUNITY_Skill MCP Auth Reset (MCPM-AUTH-RESET)]]
- 1 edge to [[_COMMUNITY_Community 786]]
- 1 edge to [[_COMMUNITY_🛡️ AgentShroud Release Plan]]
- 1 edge to [[_COMMUNITY_Community 803]]
- 1 edge to [[_COMMUNITY_Community 798]]
- 1 edge to [[_COMMUNITY__build_image_targets()]]
- 1 edge to [[_COMMUNITY_Community 2165]]
- 1 edge to [[_COMMUNITY_Community 800]]
- 1 edge to [[_COMMUNITY_Community 2197]]
- 1 edge to [[_COMMUNITY_DeniedRequest]]
- 1 edge to [[_COMMUNITY_Daedalus — Concept Illustrator]]
- 1 edge to [[_COMMUNITY_Backup & Restore Runbook — AgentShroud]]
- 1 edge to [[_COMMUNITY_Test-Driven Development README]]
- 1 edge to [[_COMMUNITY_Community 799]]
- 1 edge to [[_COMMUNITY_Features]]
- 1 edge to [[_COMMUNITY_Community 807]]
- 1 edge to [[_COMMUNITY_ledger.py]]
- 1 edge to [[_COMMUNITY_Community 792]]
- 1 edge to [[_COMMUNITY_TestHandleEvent]]
- 1 edge to [[_COMMUNITY_Community 806]]
- 1 edge to [[_COMMUNITY_Community 2166]]
- 1 edge to [[_COMMUNITY_Community 787]]
- 1 edge to [[_COMMUNITY_Community 2047]]

## Top bridge nodes
- [[TestOutboundInfoFilter]] - degree 35, connects to 28 communities