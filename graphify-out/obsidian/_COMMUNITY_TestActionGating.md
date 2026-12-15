---
type: community
members: 5
---

# TestActionGating

**Members:** 5 nodes

## Members
- [[dot-test_basic_can_read()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_unregistered_denied()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_untrusted_limited()]] - code - gateway/tests/test_trust_manager.py
- [[Test that actions are gated by trust level.]] - rationale - gateway/tests/test_trust_manager.py
- [[TestActionGating]] - code - gateway/tests/test_trust_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestActionGating
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_TrustLevel]]

## Top bridge nodes
- [[TestActionGating]] - degree 6, connects to 2 communities
