---
type: community
members: 12
---

# llm_proxy.py

**Members:** 12 nodes

## Members
- [[._append_decision()]] - code - gateway/security/egress_approval.py
- [[._check_existing_rule()]] - code - gateway/security/egress_approval.py
- [[.approve()]] - code - gateway/security/egress_approval.py
- [[.deny()]] - code - gateway/security/egress_approval.py
- [[.preload_permanent_rules()]] - code - gateway/security/egress_approval.py
- [[Append an entry to the capped decision audit log (CC-40).]] - rationale - gateway/security/egress_approval.py
- [[Approve a pending egress request.          Args             request_id ID of r]] - rationale - gateway/security/egress_approval.py
- [[Check if domain matches an existing rule.]] - rationale - gateway/security/egress_approval.py
- [[Deny a pending egress request.          Args             request_id ID of requ]] - rationale - gateway/security/egress_approval.py
- [[EgressRule]] - code - gateway/security/egress_approval.py
- [[Pre-approve known service domains at startup without interactive prompts.]] - rationale - gateway/security/egress_approval.py
- [[Represents an egress allowdeny rule.]] - rationale - gateway/security/egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/llm_proxypy
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_auto_remediate_cves.py]]
- 4 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_TestNetworkValidator]]
- 1 edge to [[_COMMUNITY_Community 693]]

## Top bridge nodes
- [[EgressRule]] - degree 8, connects to 3 communities
- [[.approve()]] - degree 7, connects to 2 communities
- [[.deny()]] - degree 7, connects to 2 communities
- [[._check_existing_rule()]] - degree 5, connects to 2 communities
- [[.preload_permanent_rules()]] - degree 4, connects to 1 community