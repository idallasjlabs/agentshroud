---
type: community
members: 27
---

# _PipelineCaptor

**Members:** 27 nodes

## Members
- [[dot-__init__()_151]] - code - gateway/tests/test_forward_routing.py
- [[dot-_post()]] - code - gateway/tests/test_forward_routing.py
- [[dot-_run_forward()]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_inbound()_5]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_outbound()_6]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_agent_id_propagated_for_hermes()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_agent_id_propagated_for_openclaw()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_body_owner_id_with_matching_trusted_header_is_honored()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_body_owner_id_without_trusted_header_is_stripped()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_default_not_used_in_pipeline()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_forward_passes_user_id_in_metadata_to_process_inbound()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_non_owner_body_user_id_passes_through()]] - code - gateway/tests/test_forward_routing.py
- [[A non-owner user_id is not a spoof risk and must pass through unchanged (it…]] - rationale - gateway/tests/test_forward_routing.py
- [[Build a minimal mock app_state that returns a target with the given bot name.]] - rationale - gateway/tests/test_forward_routing.py
- [[Legitimate voice-gateway path owner ID in body + matching trusted header must…]] - rationale - gateway/tests/test_forward_routing.py
- [[Minimal pipeline mock that records which agent_id it was called with.]] - rationale - gateway/tests/test_forward_routing.py
- [[Owner ID claimed in the body with NO trusted header must not reach the pipeline…]] - rationale - gateway/tests/test_forward_routing.py
- [[Pipeline receives 'hermes' as agent_id when routed to hermes.]] - rationale - gateway/tests/test_forward_routing.py
- [[Pipeline receives 'openclaw' as agent_id when routed to openclaw.]] - rationale - gateway/tests/test_forward_routing.py
- [[Regression 'default' must never appear in agent_id when a named target is…]] - rationale - gateway/tests/test_forward_routing.py
- [[TestAgentIdPropagatedFromTarget]] - code - gateway/tests/test_forward_routing.py
- [[TestOwnerSpoofingViaForwardBody]] - code - gateway/tests/test_forward_routing.py
- [[Verify that the resolved target.name is used as agent_id in pipeline calls.]] - rationale - gateway/tests/test_forward_routing.py
- [[WS-E SCRUM-7374 a body-supplied user_id must NOT grant owner identity to the…]] - rationale - gateway/tests/test_forward_routing.py
- [[_PipelineCaptor]] - code - gateway/tests/test_forward_routing.py
- [[_make_mock_app_state()]] - code - gateway/tests/test_forward_routing.py
- [[process_inbound must receive metadata={'user_id' ...} from forward so that…]] - rationale - gateway/tests/test_forward_routing.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_PipelineCaptor
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_AgentTarget]]
- 4 edges to [[_COMMUNITY_test_forward_routing.py]]
- 3 edges to [[_COMMUNITY_app]]
- 2 edges to [[_COMMUNITY_TestConfigValidation]]
- 1 edge to [[_COMMUNITY_AsyncMock]]

## Top bridge nodes
- [[TestAgentIdPropagatedFromTarget]] - degree 9, connects to 3 communities
- [[_make_mock_app_state()]] - degree 9, connects to 3 communities
- [[dot-test_agent_id_propagated_for_openclaw()]] - degree 6, connects to 2 communities
- [[_PipelineCaptor]] - degree 14, connects to 1 community
- [[TestOwnerSpoofingViaForwardBody]] - degree 6, connects to 1 community
