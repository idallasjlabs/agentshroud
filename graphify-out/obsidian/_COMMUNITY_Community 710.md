---
type: community
members: 4
---

# Community 710

**Members:** 4 nodes

## Members
- [[Fallback activity summary when tracker data is unavailableempty.]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[_build_activity_summary_from_contributor_logs()]] - code - gateway/ingest_api/routes/dashboard.py
- [[test_build_activity_summary_from_contributor_logs()]] - code - gateway/tests/test_dashboard.py
- [[test_build_activity_summary_from_contributor_logs_accepts_non_bullet_lines()]] - code - gateway/tests/test_dashboard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_710
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_EgressFilterConfig]]
- 2 edges to [[_COMMUNITY_test_e2e.py]]

## Top bridge nodes
- [[_build_activity_summary_from_contributor_logs()]] - degree 7, connects to 2 communities
- [[test_build_activity_summary_from_contributor_logs()]] - degree 2, connects to 1 community
- [[test_build_activity_summary_from_contributor_logs_accepts_non_bullet_lines()]] - degree 2, connects to 1 community