---
type: community
members: 6
---

# TestTrivySummary

**Members:** 6 nodes

## Members
- [[.test_five_scanned_and_fresh()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_four_scanned_workspace_stale()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_one_when_not_run()_2]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_one_with_infections()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_three_running_clean_no_files_count()]] - code - gateway/tests/test_scorecard_scoring.py
- [[TestScoreMalwareDefense_1]] - code - gateway/tests/test_scorecard_scoring.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestTrivySummary
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_web_proxy.py]]
- 1 edge to [[_COMMUNITY_mcp_config.py]]
- 1 edge to [[_COMMUNITY_test_claude_via_openai_path.py]]

## Top bridge nodes
- [[TestScoreMalwareDefense_1]] - degree 6, connects to 1 community
- [[.test_one_when_not_run()_2]] - degree 2, connects to 1 community
- [[.test_four_scanned_workspace_stale()]] - degree 2, connects to 1 community
- [[.test_five_scanned_and_fresh()]] - degree 2, connects to 1 community