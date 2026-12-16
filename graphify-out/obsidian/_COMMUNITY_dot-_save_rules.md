---
type: community
members: 18
---

# ._save_rules

**Members:** 18 nodes

## Members
- [[dot-_append_decision()]] - code - gateway/security/egress_approval.py
- [[dot-_save_rules()]] - code - gateway/security/egress_approval.py
- [[dot-add_rule()]] - code - gateway/security/egress_approval.py
- [[dot-approve()]] - code - gateway/security/egress_approval.py
- [[dot-cleanup_expired()_3]] - code - gateway/security/egress_approval.py
- [[dot-deny()]] - code - gateway/security/egress_approval.py
- [[dot-remove_rule()]] - code - gateway/security/egress_approval.py
- [[dot-revoke_decision()]] - code - gateway/security/egress_approval.py
- [[Add or modify an egress rule. Args domain Target domain action allow or…]] - rationale - gateway/security/egress_approval.py
- [[Append an entry to the capped decision audit log (CC-40).]] - rationale - gateway/security/egress_approval.py
- [[Approve a pending egress request. Args request_id ID of request to approve…]] - rationale - gateway/security/egress_approval.py
- [[Deny a pending egress request. Args request_id ID of request to deny mode…]] - rationale - gateway/security/egress_approval.py
- [[EgressRule]] - code - gateway/security/egress_approval.py
- [[Remove an egress rule. Args domain Domain to remove rule for Returns True if…]] - rationale - gateway/security/egress_approval.py
- [[Remove expired session rules and timed-out requests.]] - rationale - gateway/security/egress_approval.py
- [[Represents an egress allowdeny rule.]] - rationale - gateway/security/egress_approval.py
- [[Revoke an active rule associated with a decision log entry (CC-40).]] - rationale - gateway/security/egress_approval.py
- [[Save rules to persistent storage.]] - rationale - gateway/security/egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_save_rules
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 4 edges to [[_COMMUNITY_ApprovalMode]]
- 2 edges to [[_COMMUNITY_socrouter.py]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_dot-_load_rules]]

## Top bridge nodes
- [[EgressRule]] - degree 8, connects to 3 communities
- [[dot-approve()]] - degree 7, connects to 3 communities
- [[dot-deny()]] - degree 7, connects to 3 communities
- [[dot-add_rule()]] - degree 6, connects to 3 communities
- [[dot-_save_rules()]] - degree 9, connects to 2 communities
