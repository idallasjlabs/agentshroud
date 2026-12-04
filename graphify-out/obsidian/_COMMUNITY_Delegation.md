---
type: community
members: 7
---

# Delegation

**Members:** 7 nodes

## Members
- [[dot-from_dict()_2]] - code - gateway/security/delegation.py
- [[dot-is_active()]] - code - gateway/security/delegation.py
- [[dot-test_delegation_to_dict_and_back()]] - code - gateway/tests/test_delegation.py
- [[dot-to_dict()_3]] - code - gateway/security/delegation.py
- [[A single time-bounded privilege delegation record.]] - rationale - gateway/security/delegation.py
- [[Delegation]] - code - gateway/security/delegation.py
- [[TestSerialization]] - code - gateway/tests/test_delegation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Delegation
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_DelegationManager]]
- 2 edges to [[_COMMUNITY_dot-_cleanup_expired]]
- 2 edges to [[_COMMUNITY_test_delegation.py]]
- 1 edge to [[_COMMUNITY_delegation.py]]
- 1 edge to [[_COMMUNITY_socrouter.py]]

## Top bridge nodes
- [[Delegation]] - degree 10, connects to 4 communities
- [[TestSerialization]] - degree 4, connects to 2 communities
- [[dot-from_dict()_2]] - degree 3, connects to 1 community
