---
type: community
members: 16
---

# ApprovalMode

**Members:** 16 nodes

## Members
- [[dot-_assess_risk()]] - code - gateway/security/egress_approval.py
- [[dot-request_approval()]] - code - gateway/security/egress_approval.py
- [[dot-test_cleanup_expired_requests()]] - code - gateway/tests/test_egress_approval.py
- [[Approval modes for rules.]] - rationale - gateway/security/egress_approval.py
- [[ApprovalMode]] - code - gateway/security/egress_approval.py
- [[ApprovalResult]] - code - gateway/security/egress_approval.py
- [[EgressRequest]] - code - gateway/security/egress_approval.py
- [[Enum]] - code
- [[Represents a pending egress approval request.]] - rationale - gateway/security/egress_approval.py
- [[Request approval for egress to a domainport. Args domain Target domain port…]] - rationale - gateway/security/egress_approval.py
- [[Result of an approval request.]] - rationale - gateway/security/egress_approval.py
- [[Risk assessment levels for egress requests.]] - rationale - gateway/security/egress_approval.py
- [[RiskLevel]] - code - gateway/security/egress_approval.py
- [[Test cleanup of expired pending requests.]] - rationale - gateway/tests/test_egress_approval.py
- [[egress_approval.py]] - code - gateway/security/egress_approval.py
- [[test_egress_approval.py]] - code - gateway/tests/test_egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ApprovalMode
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_ingest_apimain.py]]
- 6 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 5 edges to [[_COMMUNITY_asyncio_2]]
- 5 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 4 edges to [[_COMMUNITY_EgressRule]]
- 3 edges to [[_COMMUNITY_EgressScope]]
- 3 edges to [[_COMMUNITY_socrouter.py]]
- 1 edge to [[_COMMUNITY_telegram_proxy.py]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY__make_filter]]
- 1 edge to [[_COMMUNITY_TestInteractiveApproval]]
- 1 edge to [[_COMMUNITY_EgressFilter]]
- 1 edge to [[_COMMUNITY_AgentTarget]]

## Top bridge nodes
- [[ApprovalMode]] - degree 21, connects to 10 communities
- [[egress_approval.py]] - degree 11, connects to 5 communities
- [[test_egress_approval.py]] - degree 10, connects to 4 communities
- [[ApprovalResult]] - degree 9, connects to 4 communities
- [[dot-request_approval()]] - degree 7, connects to 3 communities
