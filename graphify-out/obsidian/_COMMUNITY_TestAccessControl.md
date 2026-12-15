---
type: community
members: 9
---

# TestAccessControl

**Members:** 9 nodes

## Members
- [[dot-test_duration_over_max_rejected()]] - code - gateway/tests/test_delegation.py
- [[dot-test_duration_zero_rejected()]] - code - gateway/tests/test_delegation.py
- [[dot-test_non_owner_cannot_delegate()]] - code - gateway/tests/test_delegation.py
- [[dot-test_non_owner_cannot_revoke()]] - code - gateway/tests/test_delegation.py
- [[dot-test_owner_cannot_self_delegate()]] - code - gateway/tests/test_delegation.py
- [[DelegationError]] - code - gateway/security/delegation.py
- [[Raised when a delegation operation is invalid.]] - rationale - gateway/security/delegation.py
- [[TestAccessControl_1]] - code - gateway/tests/test_delegation.py
- [[ValueError]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestAccessControl
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_DelegationPrivilege]]
- 2 edges to [[_COMMUNITY_DelegationManager]]
- 2 edges to [[_COMMUNITY_test_delegation.py]]

## Top bridge nodes
- [[DelegationError]] - degree 7, connects to 3 communities
- [[TestAccessControl_1]] - degree 8, connects to 2 communities
