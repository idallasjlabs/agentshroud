---
type: community
members: 25
---

# asyncio

**Members:** 25 nodes

## Members
- [[dot-test_add_egress_rule_endpoint()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_approve_endpoint_logic()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_denial_flow()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_deny_endpoint_logic()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_denylist_persistence()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_emergency_block_all_denies_requests()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_get_egress_rules_endpoint()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_pending_requests_endpoint()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_remove_egress_rule_endpoint()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_session_rules_not_persisted()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_timeout_behavior()]] - code - gateway/tests/test_egress_approval.py
- [[Emergency block-all should deny all new approval requests.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test DELETE manageegressrules{domain} endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test GET manageegresspending endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test GET manageegressrules endpoint.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test POST manageegressapprove{request_id} endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test POST manageegressdeny{request_id} endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test POST manageegressrules endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test denial flow with rule creation.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test request timeout behavior.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test suite for egress approval API endpoints.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test that denylist rules are persisted to disk.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test that session rules are not persisted to disk.]] - rationale - gateway/tests/test_egress_approval.py
- [[TestEgressApprovalAPI]] - code - gateway/tests/test_egress_approval.py
- [[asyncio_52]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/asyncio
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 5 edges to [[_COMMUNITY_ApprovalMode]]
- 2 edges to [[_COMMUNITY_fixture]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_app]]

## Top bridge nodes
- [[TestEgressApprovalAPI]] - degree 13, connects to 3 communities
- [[asyncio_52]] - degree 19, connects to 2 communities
- [[dot-test_get_egress_rules_endpoint()]] - degree 4, connects to 1 community
- [[dot-test_denial_flow()]] - degree 3, connects to 1 community
- [[dot-test_denylist_persistence()]] - degree 3, connects to 1 community
