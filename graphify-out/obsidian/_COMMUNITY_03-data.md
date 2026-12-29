---
type: community
members: 2
---

# 03-data.md

**Members:** 2 nodes

## Members
- [[sunday_apply_past_deploy()]] - code - scripts/lib/sunday-scan.sh
- [[sunday_cutoff_action()]] - code - scripts/lib/sunday-scan.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/03-datamd
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TestMultiTurnTracker]]

## Top bridge nodes
- [[sunday_apply_past_deploy()]] - degree 2, connects to 1 community
- [[sunday_cutoff_action()]] - degree 2, connects to 1 community