---
type: community
members: 7
---

# Graphify query-first-then-keep-current workflow

**Members:** 7 nodes

## Members
- [[_runlog_clean()]] - code - scripts/lib/runlog.sh
- [[_runlog_ts()]] - code - scripts/lib/runlog.sh
- [[_runlog_write()]] - code - scripts/lib/runlog.sh
- [[runlog.sh]] - code - scripts/lib/runlog.sh
- [[runlog.sh script]] - code - scripts/lib/runlog.sh
- [[runlog_result()]] - code - scripts/lib/runlog.sh
- [[runlog_start()]] - code - scripts/lib/runlog.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Graphify_query-first-then-keep-current_workflow
SORT file.name ASC
```
