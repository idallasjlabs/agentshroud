---
type: community
members: 4
---

# output_canary.py

**Members:** 4 nodes

## Members
- [[Output Canary System for AgentShroud Gateway Detects prompt leakage by…]] - rationale - gateway/security/output_canary.py
- [[Tests for the Output Canary System.]] - rationale - gateway/tests/test_output_canary.py
- [[output_canary.py]] - code - gateway/security/output_canary.py
- [[test_output_canary.py]] - code - gateway/tests/test_output_canary.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/output_canarypy
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_OutputCanary]]
- 2 edges to [[_COMMUNITY_CanaryConfig]]
- 1 edge to [[_COMMUNITY_dot-_scan_for_canary]]
- 1 edge to [[_COMMUNITY_TestOutputCanary]]
- 1 edge to [[_COMMUNITY_middleware.py]]
- 1 edge to [[_COMMUNITY_test_all_modules_enforce.py]]

## Top bridge nodes
- [[output_canary.py]] - degree 7, connects to 5 communities
- [[test_output_canary.py]] - degree 5, connects to 3 communities
