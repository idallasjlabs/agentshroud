---
type: community
members: 2
---

# purge_low_value_events()

**Members:** 2 nodes

## Members
- [[restart.sh]] - code - docker/scripts/restart.sh
- [[restart.sh script]] - code - docker/scripts/restart.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/purge_low_value_events
SORT file.name ASC
```
