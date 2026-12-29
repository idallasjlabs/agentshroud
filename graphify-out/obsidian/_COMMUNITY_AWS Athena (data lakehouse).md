---
type: community
members: 4
---

# AWS Athena (data lakehouse)

**Members:** 4 nodes

## Members
- [[.test_five_all_pillars()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_one_baseline()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_two_with_wazuh()]] - code - gateway/tests/test_scorecard_scoring.py
- [[TestScoreLoggingMonitoring_1]] - code - gateway/tests/test_scorecard_scoring.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AWS_Athena_data_lakehouse
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_mcp_config.py]]

## Top bridge nodes
- [[TestScoreLoggingMonitoring_1]] - degree 4, connects to 1 community