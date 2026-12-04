---
type: community
members: 5
---

# ._load_rules

**Members:** 5 nodes

## Members
- [[dot-__init__()_9]] - code - gateway/security/egress_approval.py
- [[dot-_load_rules()]] - code - gateway/security/egress_approval.py
- [[dot-from_dict()]] - code - gateway/security/egress_approval.py
- [[Initialize the approval queue. Args rules_file Path to persistent rules…]] - rationale - gateway/security/egress_approval.py
- [[Load rules from persistent storage.]] - rationale - gateway/security/egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_load_rules
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 2 edges to [[_COMMUNITY_EgressScope]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_socrouter.py]]

## Top bridge nodes
- [[dot-_load_rules()]] - degree 6, connects to 3 communities
- [[dot-from_dict()]] - degree 3, connects to 2 communities
- [[dot-__init__()_9]] - degree 3, connects to 1 community
