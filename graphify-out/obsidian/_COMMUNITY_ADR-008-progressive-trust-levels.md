---
type: community
members: 2
---

# ADR-008-progressive-trust-levels.md

**Members:** 2 nodes

## Members
- [[check-soak-status.sh]] - code - scripts/check-soak-status.sh
- [[check-soak-status.sh script]] - code - scripts/check-soak-status.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ADR-008-progressive-trust-levelsmd
SORT file.name ASC
```
