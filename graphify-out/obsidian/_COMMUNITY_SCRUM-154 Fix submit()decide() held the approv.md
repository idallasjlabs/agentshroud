---
type: community
members: 4
---

# SCRUM-154 Fix: submit()/decide() held the approv

**Members:** 4 nodes

## Members
- [[.test_empty_files_skipped()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_invalid_then_valid()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_missing_dir_returns_none()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[TestLoadLatestJson_1]] - code - gateway/tests/test_scanner_integration_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SCRUM-154_Fix_submit/decide_held_the_approv
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_SCLClient]]
- 1 edge to [[_COMMUNITY_is_overloaded()]]

## Top bridge nodes
- [[TestLoadLatestJson_1]] - degree 4, connects to 1 community
- [[.test_empty_files_skipped()]] - degree 2, connects to 1 community
- [[.test_invalid_then_valid()]] - degree 2, connects to 1 community