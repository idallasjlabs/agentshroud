---
type: community
members: 25
---

# asyncio

**Members:** 25 nodes

## Members
- [[dot-test_add_egress_rule_endpoint()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_approval_flow_once()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_approval_flow_session()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_approve_endpoint_logic()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_cleanup_expired_requests()_1]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_deny_endpoint_logic()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_denylist_persistence()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_emergency_block_all_denies_requests()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_get_egress_rules_endpoint()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_pending_requests_endpoint()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_rule_management()]] - code - gateway/tests/test_egress_approval.py
- [[dot-test_timeout_behavior()]] - code - gateway/tests/test_egress_approval.py
- [[Emergency block-all should deny all new approval requests.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test GET manageegresspending endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test GET manageegressrules endpoint.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test POST manageegressapprove{request_id} endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test POST manageegressdeny{request_id} endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test POST manageegressrules endpoint logic.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test adding and removing rules.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test approval flow with one-time approval.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test approval flow with session rule creation.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test cleanup of expired pending requests.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test request timeout behavior.]] - rationale - gateway/tests/test_egress_approval.py
- [[Test that denylist rules are persisted to disk.]] - rationale - gateway/tests/test_egress_approval.py
- [[asyncio_51]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/asyncio
SORT file.name ASC
```

## Connections to other communities
- 12 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 8 edges to [[_COMMUNITY_ApprovalMode]]
- 1 edge to [[_COMMUNITY_app]]

## Top bridge nodes
- [[asyncio_51]] - degree 19, connects to 2 communities
- [[dot-test_get_egress_rules_endpoint()]] - degree 4, connects to 2 communities
- [[dot-test_cleanup_expired_requests()_1]] - degree 4, connects to 2 communities
- [[dot-test_add_egress_rule_endpoint()]] - degree 3, connects to 1 community
- [[dot-test_approve_endpoint_logic()]] - degree 3, connects to 1 community
