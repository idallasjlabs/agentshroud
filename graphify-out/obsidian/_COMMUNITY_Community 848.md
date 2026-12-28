---
type: community
members: 11
---

# Community 848

**Members:** 11 nodes

## Members
- [[Load contributor logs from multiple directories with de-dup by filename.]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Path_4]] - code - gateway/ingest_api/routes/dashboard.py
- [[Resolve contributor log directories (ordered, de-duplicated).]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Return collaborator data from the shared bot workspace volume.      Reads COLLAB]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Serve the dashboard HTML (requires auth via query param or cookie)      On first]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[_load_contributor_logs()]] - code - gateway/ingest_api/routes/dashboard.py
- [[_parse_collaborator_log_dirs()]] - code - gateway/ingest_api/routes/dashboard.py
- [[get_collaborators()]] - code - gateway/ingest_api/routes/dashboard.py
- [[serve_dashboard()]] - code - gateway/ingest_api/routes/dashboard.py
- [[test_load_contributor_logs_reads_multiple_dirs_and_dedupes()]] - code - gateway/tests/test_dashboard.py
- [[test_parse_collaborator_log_dirs_dedupes_and_preserves_order()]] - code - gateway/tests/test_dashboard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_848
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_Community 298]]
- 4 edges to [[_COMMUNITY_Community 1]]
- 4 edges to [[_COMMUNITY_Community 585]]
- 3 edges to [[_COMMUNITY_Community 1310]]
- 1 edge to [[_COMMUNITY_Community 2012]]

## Top bridge nodes
- [[get_collaborators()]] - degree 9, connects to 4 communities
- [[_parse_collaborator_log_dirs()]] - degree 8, connects to 3 communities
- [[_load_contributor_logs()]] - degree 8, connects to 3 communities
- [[serve_dashboard()]] - degree 4, connects to 2 communities
- [[test_parse_collaborator_log_dirs_dedupes_and_preserves_order()]] - degree 2, connects to 1 community