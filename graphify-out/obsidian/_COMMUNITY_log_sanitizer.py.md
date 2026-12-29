---
type: community
members: 2
---

# log_sanitizer.py

**Members:** 2 nodes

## Members
- [[Query GitHub releases API. Returns {tag_name ..., html_url ...} or {error]] - rationale - gateway/soc/router.py
- [[_fetch_latest_release()]] - code - gateway/soc/router.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/log_sanitizerpy
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_AgentTarget]]

## Top bridge nodes
- [[_fetch_latest_release()]] - degree 2, connects to 1 community