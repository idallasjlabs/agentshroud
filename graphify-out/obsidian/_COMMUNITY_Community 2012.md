---
type: community
members: 4
---

# Community 2012

**Members:** 4 nodes

## Members
- [[Fallback activity entries when tracker data is unavailableempty.]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[_build_activity_entries_from_contributor_logs()]] - code - gateway/ingest_api/routes/dashboard.py
- [[test_build_activity_entries_from_contributor_logs()]] - code - gateway/tests/test_dashboard.py
- [[test_build_activity_entries_from_contributor_logs_accepts_non_bullet_and_zulu_time()]] - code - gateway/tests/test_dashboard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_2012
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_Community 298]]
- 2 edges to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 585]]
- 1 edge to [[_COMMUNITY_Community 848]]

## Top bridge nodes
- [[_build_activity_entries_from_contributor_logs()]] - degree 8, connects to 4 communities
- [[test_build_activity_entries_from_contributor_logs()]] - degree 2, connects to 1 community
- [[test_build_activity_entries_from_contributor_logs_accepts_non_bullet_and_zulu_time()]] - degree 2, connects to 1 community