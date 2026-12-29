---
type: community
members: 2
---

# TestMinimalConfig

**Members:** 2 nodes

## Members
- [[hermes-cron-dedup.sh]] - code - docker/scripts/hermes-cron-dedup.sh
- [[hermes-cron-dedup.sh script]] - code - docker/scripts/hermes-cron-dedup.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestMinimalConfig
SORT file.name ASC
```
