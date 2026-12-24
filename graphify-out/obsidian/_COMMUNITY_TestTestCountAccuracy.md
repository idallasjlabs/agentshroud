---
type: community
members: 4
---

# TestTestCountAccuracy

**Members:** 4 nodes

## Members
- [[dot-test_actual_test_count_meets_minimum()]] - code - gateway/tests/test_docs_accuracy.py
- [[TestTestCountAccuracy]] - code - gateway/tests/test_docs_accuracy.py
- [[Verify test count claims in READMEdocs are reasonable.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[We should have at least 350 tests (README says 351+).]] - rationale - gateway/tests/test_docs_accuracy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestTestCountAccuracy
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_docs_accuracy.py]]

## Top bridge nodes
- [[TestTestCountAccuracy]] - degree 3, connects to 1 community
