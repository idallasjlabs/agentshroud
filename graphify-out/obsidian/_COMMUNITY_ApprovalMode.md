---
type: community
members: 13
---

# ApprovalMode

**Members:** 13 nodes

## Members
- [[Approval modes for rules.]] - rationale - gateway/security/egress_approval.py
- [[ApprovalMode]] - code - gateway/security/egress_approval.py
- [[ApprovalResult]] - code - gateway/security/egress_approval.py
- [[EgressRequest]] - code - gateway/security/egress_approval.py
- [[Enum_9]] - code
- [[Represents a pending egress approval request.]] - rationale - gateway/security/egress_approval.py
- [[Result of an approval request.]] - rationale - gateway/security/egress_approval.py
- [[Risk assessment levels for egress requests.]] - rationale - gateway/security/egress_approval.py
- [[RiskLevel]] - code - gateway/security/egress_approval.py
- [[Test suite for egress approval API endpoints.]] - rationale - gateway/tests/test_egress_approval.py
- [[TestEgressApprovalAPI]] - code - gateway/tests/test_egress_approval.py
- [[egress_approval.py]] - code - gateway/security/egress_approval.py
- [[test_egress_approval.py]] - code - gateway/tests/test_egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ApprovalMode
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_asyncio_7]]
- 6 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 6 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 4 edges to [[_COMMUNITY_EgressRule]]
- 4 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_socrouter.py]]
- 2 edges to [[_COMMUNITY_EgressScope]]
- 2 edges to [[_COMMUNITY_EgressAction]]
- 2 edges to [[_COMMUNITY_fixture]]
- 1 edge to [[_COMMUNITY_telegram_proxy.py]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_EgressFilter]]
- 1 edge to [[_COMMUNITY_AgentTarget]]

## Top bridge nodes
- [[ApprovalMode]] - degree 21, connects to 9 communities
- [[egress_approval.py]] - degree 11, connects to 5 communities
- [[test_egress_approval.py]] - degree 10, connects to 4 communities
- [[TestEgressApprovalAPI]] - degree 13, connects to 3 communities
- [[ApprovalResult]] - degree 9, connects to 3 communities
