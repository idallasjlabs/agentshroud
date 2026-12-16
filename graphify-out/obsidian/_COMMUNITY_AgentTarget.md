---
type: community
members: 56
---

# AgentTarget

**Members:** 56 nodes

## Members
- [[dot-_build_forward_payload()]] - code - gateway/ingest_api/router.py
- [[dot-forward_to_agent()]] - code - gateway/ingest_api/router.py
- [[dot-forward_to_agent_stream()]] - code - gateway/ingest_api/router.py
- [[dot-health_check()_2]] - code - gateway/ingest_api/router.py
- [[dot-list_targets()]] - code - gateway/ingest_api/router.py
- [[AgentTarget]] - code - gateway/ingest_api/models.py
- [[AgentTarget accepts custom chat_path and health_path.]] - rationale - gateway/tests/test_router.py
- [[AgentTarget defaults chat_path and health_path correctly.]] - rationale - gateway/tests/test_router.py
- [[Any_29]] - code
- [[Build the outbound payload for `target`, shared by the blocking and streaming…]] - rationale - gateway/ingest_api/router.py
- [[Check health of one or all agent targets Args target Specific target to…]] - rationale - gateway/ingest_api/router.py
- [[Downstream agent target]] - rationale - gateway/ingest_api/models.py
- [[Forward sanitized content to agent via HTTP POST Args target Agent target to…]] - rationale - gateway/ingest_api/router.py
- [[ForwardError]] - code - gateway/ingest_api/router.py
- [[Live regression 2026-08-07 Hermes's own internal LLM failover (Anthropic…]] - rationale - gateway/tests/test_router_streaming.py
- [[Raised when forwarding to agent fails]] - rationale - gateway/ingest_api/router.py
- [[Return all configured agent targets Returns List of AgentTarget objects]] - rationale - gateway/ingest_api/router.py
- [[Stream sanitized content to an OpenAI-compatible agent, yielding text deltas as…]] - rationale - gateway/ingest_api/router.py
- [[Test forwarding handles HTTP error responses]] - rationale - gateway/tests/test_router.py
- [[Test forwarding handles timeout exception]] - rationale - gateway/tests/test_router.py
- [[Test forwarding handles unexpected exceptions]] - rationale - gateway/tests/test_router.py
- [[Tests for MultiAgentRouter.forward_to_agent_stream — SSE relay to an OpenAI-…]] - rationale - gateway/tests/test_router_streaming.py
- [[_aiter_lines()_1]] - code - gateway/tests/test_router_streaming.py
- [[_mock_stream_response()]] - code - gateway/tests/test_router_streaming.py
- [[_sse_lines()]] - code - gateway/tests/test_router_streaming.py
- [[asyncio_34]] - code
- [[forward_to_agent builds URL from target.chat_path.]] - rationale - gateway/tests/test_router.py
- [[json()_1]] - code - gateway/tests/test_router.py
- [[mock_post()]] - code - gateway/tests/test_router.py
- [[mock_post()_1]] - code - gateway/tests/test_router.py
- [[mock_post()_2]] - code - gateway/tests/test_router.py
- [[mock_post()_3]] - code - gateway/tests/test_router.py
- [[mock_stream()_5]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_6]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_7]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_8]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_9]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_10]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_11]] - code - gateway/tests/test_router_streaming.py
- [[raise_for_status()]] - code - gateway/tests/test_router.py
- [[raise_for_status()_1]] - code - gateway/tests/test_router.py
- [[test_agent_target_custom_paths()]] - code - gateway/tests/test_router.py
- [[test_agent_target_default_paths()]] - code - gateway/tests/test_router.py
- [[test_forward_to_agent_http_error()]] - code - gateway/tests/test_router.py
- [[test_forward_to_agent_timeout()]] - code - gateway/tests/test_router.py
- [[test_forward_to_agent_unexpected_error()]] - code - gateway/tests/test_router.py
- [[test_forward_uses_chat_path()]] - code - gateway/tests/test_router.py
- [[test_router_streaming.py]] - code - gateway/tests/test_router_streaming.py
- [[test_stream_ignores_lines_without_data_prefix()]] - code - gateway/tests/test_router_streaming.py
- [[test_stream_payload_sets_stream_true()]] - code - gateway/tests/test_router_streaming.py
- [[test_stream_raises_forward_error_on_connect_failure()]] - code - gateway/tests/test_router_streaming.py
- [[test_stream_raises_forward_error_on_http_status_error()]] - code - gateway/tests/test_router_streaming.py
- [[test_stream_raises_forward_error_on_malformed_json()]] - code - gateway/tests/test_router_streaming.py
- [[test_stream_rejects_non_openai_compat_target()]] - code - gateway/tests/test_router_streaming.py
- [[test_stream_skips_chunk_missing_choices_key_and_continues()]] - code - gateway/tests/test_router_streaming.py
- [[test_stream_yields_content_deltas_in_order()]] - code - gateway/tests/test_router_streaming.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentTarget
SORT file.name ASC
```

## Connections to other communities
- 33 edges to [[_COMMUNITY_ingest_apimain.py]]
- 9 edges to [[_COMMUNITY__mock_response]]
- 8 edges to [[_COMMUNITY_test_forward_stream.py]]
- 5 edges to [[_COMMUNITY__PipelineCaptor]]
- 5 edges to [[_COMMUNITY_forward.py]]
- 4 edges to [[_COMMUNITY_test_forward_routing.py]]
- 2 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]

## Top bridge nodes
- [[AgentTarget]] - degree 53, connects to 8 communities
- [[ForwardError]] - degree 24, connects to 4 communities
- [[test_router_streaming.py]] - degree 20, connects to 2 communities
- [[test_forward_to_agent_http_error()]] - degree 8, connects to 1 community
- [[test_forward_uses_chat_path()]] - degree 8, connects to 1 community
