---
type: community
members: 17
---

# Community 1095

**Members:** 17 nodes

## Members
- [[AuthRequired_2]] - code - gateway/ingest_api/routes/dashboard.py
- [[JSON stats for dashboard]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Load contributor logs from multiple directories with de-dup by filename.]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Path_4]] - code - gateway/ingest_api/routes/dashboard.py
- [[Request_4]] - code - gateway/ingest_api/routes/dashboard.py
- [[Resolve contributor log directories (ordered, de-duplicated).]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Return a short-lived WS-only auth token for cookie-authenticated sessions.]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Return collaborator data from the shared bot workspace volume.      Reads COLLAB]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Serve the dashboard HTML (requires auth via query param or cookie)      On first]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[_load_contributor_logs()]] - code - gateway/ingest_api/routes/dashboard.py
- [[_parse_collaborator_log_dirs()]] - code - gateway/ingest_api/routes/dashboard.py
- [[dashboard_stats()]] - code - gateway/ingest_api/routes/dashboard.py
- [[dashboard_ws_token()]] - code - gateway/ingest_api/routes/dashboard.py
- [[get_collaborators()]] - code - gateway/ingest_api/routes/dashboard.py
- [[serve_dashboard()]] - code - gateway/ingest_api/routes/dashboard.py
- [[test_load_contributor_logs_reads_multiple_dirs_and_dedupes()]] - code - gateway/tests/test_dashboard.py
- [[test_parse_collaborator_log_dirs_dedupes_and_preserves_order()]] - code - gateway/tests/test_dashboard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1095
SORT file.name ASC
```

## Connections to other communities
- 12 edges to [[_COMMUNITY_Community 1]]
- 5 edges to [[_COMMUNITY_Community 848]]
- 1 edge to [[_COMMUNITY_Community 830]]
- 1 edge to [[_COMMUNITY_Community 2043]]

## Top bridge nodes
- [[get_collaborators()]] - degree 9, connects to 3 communities
- [[_parse_collaborator_log_dirs()]] - degree 8, connects to 2 communities
- [[_load_contributor_logs()]] - degree 8, connects to 2 communities
- [[dashboard_ws_token()]] - degree 4, connects to 2 communities
- [[Request_4]] - degree 5, connects to 1 community