---
type: community
members: 5
---

# Community 1754

**Members:** 5 nodes

## Members
- [[.test_five_scanned_and_fresh()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_four_scanned_workspace_stale()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_one_with_infections()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_three_running_clean_no_files_count()]] - code - gateway/tests/test_scorecard_scoring.py
- [[TestScoreMalwareDefense]] - code - gateway/tests/test_scorecard_scoring.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1754
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_Community 880]]
- 1 edge to [[_COMMUNITY_Community 1174]]
- 1 edge to [[_COMMUNITY_Community 1243]]

## Top bridge nodes
- [[TestScoreMalwareDefense]] - degree 6, connects to 2 communities
- [[.test_five_scanned_and_fresh()]] - degree 2, connects to 1 community
- [[.test_four_scanned_workspace_stale()]] - degree 2, connects to 1 community