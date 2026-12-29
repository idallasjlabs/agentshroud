---
type: community
members: 4
---

# approval_queue/__init__.py

**Members:** 4 nodes

## Members
- [[.test_not_running()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_running_with_fresh_log()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_running_without_logs()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[TestFluentBitSummary]] - code - gateway/tests/test_scanner_integration_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/approval_queue/__init__py
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_is_overloaded()]]
- 1 edge to [[_COMMUNITY_SCLClient]]

## Top bridge nodes
- [[TestFluentBitSummary]] - degree 4, connects to 1 community
- [[.test_running_with_fresh_log()]] - degree 2, connects to 1 community