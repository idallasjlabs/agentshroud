---
type: community
members: 3
---

# _open_tasks

**Members:** 3 nodes

## Members
- [[Unchecked ``-  `` lines that sit outside ``%% … %%`` comment blocks.]] - rationale - gateway/inbound_edge/facades.py
- [[_open_tasks()]] - code - gateway/inbound_edge/facades.py
- [[test_open_tasks_skips_comment_blocks()]] - code - gateway/tests/test_edge_obsidian_vault.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_open_tasks
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_ObsidianVault]]
- 2 edges to [[_COMMUNITY_test_edge_obsidian_vault.py]]

## Top bridge nodes
- [[_open_tasks()]] - degree 5, connects to 2 communities
- [[test_open_tasks_skips_comment_blocks()]] - degree 2, connects to 1 community
