---
type: community
members: 31
---

# test_forward_routing.py

**Members:** 31 nodes

## Members
- [[dot-__init__()_130]] - code - gateway/tests/test_forward_routing.py
- [[dot-_post_forward()]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_inbound()_3]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_inbound()_4]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_outbound()_4]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_outbound()_5]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_blocked_outbound_replaced_with_policy_notice()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_empty_user_id_does_not_elevate_trust()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_no_user_id_does_not_elevate_trust()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_non_owner_user_id_does_not_elevate_trust()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_owner_id_without_trusted_header_does_not_elevate_trust()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_owner_user_id_elevates_trust_to_full()]] - code - gateway/tests/test_forward_routing.py
- [[A collaborator's user_id must NOT trigger the owner elevation.]] - rationale - gateway/tests/test_forward_routing.py
- [[An empty string user_id must not match the owner.]] - rationale - gateway/tests/test_forward_routing.py
- [[Inbound passes; outbound returns blocked=True with the original text intact.]] - rationale - gateway/tests/test_forward_routing.py
- [[Minimal app_state for owner-trust tests.]] - rationale - gateway/tests/test_forward_routing.py
- [[Pipeline mock that records the user_trust_level passed to process_outbound.…]] - rationale - gateway/tests/test_forward_routing.py
- [[Regression forward returned out_result.sanitized_message without checking…]] - rationale - gateway/tests/test_forward_routing.py
- [[Requests with no user_id must not be elevated to FULL.]] - rationale - gateway/tests/test_forward_routing.py
- [[SCRUM-46 verify forward.py elevates trust to FULL for the owner's user_id. The…]] - rationale - gateway/tests/test_forward_routing.py
- [[TestOutboundBlockedNotDelivered]] - code - gateway/tests/test_forward_routing.py
- [[TestOwnerTrustElevation]] - code - gateway/tests/test_forward_routing.py
- [[Tests proving that agent_id=target.name (not default) flows into the security…]] - rationale - gateway/tests/test_forward_routing.py
- [[WS-E SCRUM-7374 a spoofed owner user_id in the body WITHOUT the trusted…]] - rationale - gateway/tests/test_forward_routing.py
- [[When request.user_id matches _owner_user_id (with the trusted header),…]] - rationale - gateway/tests/test_forward_routing.py
- [[_BlockedOutboundPipeline]] - code - gateway/tests/test_forward_routing.py
- [[_TrustCaptor]] - code - gateway/tests/test_forward_routing.py
- [[_make_trust_app_state()]] - code - gateway/tests/test_forward_routing.py
- [[_passthrough_block_credentials()]] - code - gateway/tests/test_forward_routing.py
- [[test_example_openclaw_hostname_matches_compose_container_hostname()]] - code - gateway/tests/test_forward_routing.py
- [[test_forward_routing.py]] - code - gateway/tests/test_forward_routing.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_forward_routingpy
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_AgentTarget]]
- 4 edges to [[_COMMUNITY__PipelineCaptor]]
- 2 edges to [[_COMMUNITY_AsyncMock]]
- 2 edges to [[_COMMUNITY_app]]
- 1 edge to [[_COMMUNITY_TestConfigValidation]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_forward.py]]

## Top bridge nodes
- [[test_forward_routing.py]] - degree 15, connects to 5 communities
- [[dot-test_blocked_outbound_replaced_with_policy_notice()]] - degree 6, connects to 3 communities
- [[_make_trust_app_state()]] - degree 6, connects to 2 communities
- [[dot-_post_forward()]] - degree 8, connects to 1 community
- [[TestOutboundBlockedNotDelivered]] - degree 4, connects to 1 community
