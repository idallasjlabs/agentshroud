---
type: community
members: 4
---

# RemediationPlan dataclass

**Members:** 4 nodes

## Members
- [[.test_clean_when_installed_without_report()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_not_run_without_binary_or_report()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_timestamp_falls_back_to_file_mtime()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[TestTrivySummary]] - code - gateway/tests/test_scanner_integration_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/RemediationPlan_dataclass
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_is_overloaded()]]
- 1 edge to [[_COMMUNITY_SCLClient]]

## Top bridge nodes
- [[TestTrivySummary]] - degree 4, connects to 1 community
- [[.test_timestamp_falls_back_to_file_mtime()]] - degree 2, connects to 1 community