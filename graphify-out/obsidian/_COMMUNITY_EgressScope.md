---
type: community
members: 12
---

# EgressScope

**Members:** 12 nodes

## Members
- [[dot-__init__()_220]] - code - gateway/security/egress_approval.py
- [[dot-_load_rules()]] - code - gateway/security/egress_approval.py
- [[dot-add_rule()]] - code - gateway/security/egress_approval.py
- [[dot-from_dict()_11]] - code - gateway/security/egress_approval.py
- [[dot-matches()]] - code - gateway/security/egress_approval.py
- [[dot-to_dict()_13]] - code - gateway/security/egress_approval.py
- [[Add or modify an egress rule. Args domain Target domain action allow or…]] - rationale - gateway/security/egress_approval.py
- [[Defines who an egress rule applies to. kind values all — applies to every…]] - rationale - gateway/security/egress_approval.py
- [[EgressScope]] - code - gateway/security/egress_approval.py
- [[Initialize the approval queue. Args rules_file Path to persistent rules…]] - rationale - gateway/security/egress_approval.py
- [[Load rules from persistent storage.]] - rationale - gateway/security/egress_approval.py
- [[Return True if this scope applies to the given user context.]] - rationale - gateway/security/egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EgressScope
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 3 edges to [[_COMMUNITY_ApprovalMode]]
- 3 edges to [[_COMMUNITY_socrouter.py]]
- 2 edges to [[_COMMUNITY_EgressRule]]

## Top bridge nodes
- [[EgressScope]] - degree 10, connects to 3 communities
- [[dot-add_rule()]] - degree 6, connects to 3 communities
- [[dot-_load_rules()]] - degree 6, connects to 3 communities
- [[dot-__init__()_220]] - degree 3, connects to 1 community
- [[dot-from_dict()_11]] - degree 3, connects to 1 community
