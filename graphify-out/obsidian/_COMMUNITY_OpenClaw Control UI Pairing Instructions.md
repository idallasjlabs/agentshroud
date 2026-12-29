---
type: community
members: 2
---

# OpenClaw Control UI Pairing Instructions

**Members:** 2 nodes

## Members
- [[Synthetic ids are unique and numbered 1..N in list order for each agent.]] - rationale - gateway/tests/test_agent_cve_registry.py
- [[test_ash_ids_are_unique_and_stable_order()]] - code - gateway/tests/test_agent_cve_registry.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/OpenClaw_Control_UI_Pairing_Instructions
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_ToolResultSanitizer]]

## Top bridge nodes
- [[test_ash_ids_are_unique_and_stable_order()]] - degree 2, connects to 1 community