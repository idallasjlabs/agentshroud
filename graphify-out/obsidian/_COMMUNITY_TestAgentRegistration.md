---
type: community
members: 6
---

# TestAgentRegistration

**Members:** 6 nodes

## Members
- [[dot-test_get_trust_registered()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_get_trust_unregistered()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_register_idempotent()_1]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_register_new_agent()]] - code - gateway/tests/test_trust_manager.py
- [[Test agent registration and initial trust.]] - rationale - gateway/tests/test_trust_manager.py
- [[TestAgentRegistration]] - code - gateway/tests/test_trust_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestAgentRegistration
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_TrustLevel]]

## Top bridge nodes
- [[TestAgentRegistration]] - degree 7, connects to 2 communities
