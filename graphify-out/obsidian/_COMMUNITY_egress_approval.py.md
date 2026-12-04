---
type: community
members: 11
---

# egress_approval.py

**Members:** 11 nodes

## Members
- [[dot-test_cleanup_expired_requests()]] - code - gateway/tests/test_egress_approval.py
- [[ApprovalResult]] - code - gateway/security/egress_approval.py
- [[EgressRequest]] - code - gateway/security/egress_approval.py
- [[Enum]] - code
- [[Represents a pending egress approval request.]] - rationale - gateway/security/egress_approval.py
- [[Result of an approval request.]] - rationale - gateway/security/egress_approval.py
- [[Risk assessment levels for egress requests.]] - rationale - gateway/security/egress_approval.py
- [[RiskLevel]] - code - gateway/security/egress_approval.py
- [[Test cleanup of expired pending requests.]] - rationale - gateway/tests/test_egress_approval.py
- [[egress_approval.py]] - code - gateway/security/egress_approval.py
- [[test_egress_approval.py]] - code - gateway/tests/test_egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/egress_approvalpy
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 5 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 4 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_EgressPolicy]]
- 2 edges to [[_COMMUNITY_TestEgressApprovalAPI]]
- 2 edges to [[_COMMUNITY_EgressScope]]
- 1 edge to [[_COMMUNITY_EgressFilterConfig]]
- 1 edge to [[_COMMUNITY_GatewayConfig]]

## Top bridge nodes
- [[test_egress_approval.py]] - degree 10, connects to 5 communities
- [[egress_approval.py]] - degree 11, connects to 4 communities
- [[ApprovalResult]] - degree 9, connects to 4 communities
- [[EgressRequest]] - degree 6, connects to 2 communities
- [[RiskLevel]] - degree 6, connects to 2 communities
