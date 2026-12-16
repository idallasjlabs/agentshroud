---
type: community
members: 12
---

# EgressRule

**Members:** 12 nodes

## Members
- [[dot-_append_decision()]] - code - gateway/security/egress_approval.py
- [[dot-_check_existing_rule()]] - code - gateway/security/egress_approval.py
- [[dot-approve()]] - code - gateway/security/egress_approval.py
- [[dot-deny()]] - code - gateway/security/egress_approval.py
- [[dot-preload_permanent_rules()]] - code - gateway/security/egress_approval.py
- [[Append an entry to the capped decision audit log (CC-40).]] - rationale - gateway/security/egress_approval.py
- [[Approve a pending egress request. Args request_id ID of request to approve…]] - rationale - gateway/security/egress_approval.py
- [[Check if domain matches an existing rule.]] - rationale - gateway/security/egress_approval.py
- [[Deny a pending egress request. Args request_id ID of request to deny mode…]] - rationale - gateway/security/egress_approval.py
- [[EgressRule]] - code - gateway/security/egress_approval.py
- [[Pre-approve known service domains at startup without interactive prompts.…]] - rationale - gateway/security/egress_approval.py
- [[Represents an egress allowdeny rule.]] - rationale - gateway/security/egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EgressRule
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 4 edges to [[_COMMUNITY_ApprovalMode]]
- 2 edges to [[_COMMUNITY_EgressScope]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[dot-approve()]] - degree 7, connects to 3 communities
- [[dot-deny()]] - degree 7, connects to 3 communities
- [[EgressRule]] - degree 8, connects to 2 communities
- [[dot-_check_existing_rule()]] - degree 5, connects to 2 communities
- [[dot-_append_decision()]] - degree 4, connects to 1 community
