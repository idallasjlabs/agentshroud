---
type: community
members: 3
---

# alert_dispatcher.py

**Members:** 3 nodes

## Members
- [[.test_gates_pass_with_full_evidence()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_gates_zero_affected_domains()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[TestMandatoryGates]] - code - gateway/tests/test_scanner_integration_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/alert_dispatcherpy
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_SCLClient]]
- 1 edge to [[_COMMUNITY_is_overloaded()]]

## Top bridge nodes
- [[TestMandatoryGates]] - degree 3, connects to 1 community
- [[.test_gates_zero_affected_domains()]] - degree 2, connects to 1 community
- [[.test_gates_pass_with_full_evidence()]] - degree 2, connects to 1 community