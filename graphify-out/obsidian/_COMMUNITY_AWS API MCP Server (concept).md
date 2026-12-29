---
type: community
members: 4
---

# AWS API MCP Server (concept)

**Members:** 4 nodes

## Members
- [[.test_five_openscap_all_passing()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_four_with_openscap_running_but_failures()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_three_baseline_no_openscap()]] - code - gateway/tests/test_scorecard_scoring.py
- [[TestScoreContainerHardening_1]] - code - gateway/tests/test_scorecard_scoring.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AWS_API_MCP_Server_concept
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_mcp_config.py]]

## Top bridge nodes
- [[TestScoreContainerHardening_1]] - degree 4, connects to 1 community