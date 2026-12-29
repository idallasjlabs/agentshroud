---
type: community
members: 6
---

# TestScoreContainerHardening

**Members:** 6 nodes

## Members
- [[.test_four_clean_but_stale()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_one_when_not_run()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_one_with_criticals()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_three_with_mediums_only()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_two_with_highs_no_criticals()]] - code - gateway/tests/test_scorecard_scoring.py
- [[TestScoreVulnerabilityManagement_1]] - code - gateway/tests/test_scorecard_scoring.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestScoreContainerHardening
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_mcp_config.py]]
- 1 edge to [[_COMMUNITY_test_claude_via_openai_path.py]]
- 1 edge to [[_COMMUNITY_web_proxy.py]]

## Top bridge nodes
- [[TestScoreVulnerabilityManagement_1]] - degree 7, connects to 2 communities
- [[.test_four_clean_but_stale()]] - degree 2, connects to 1 community