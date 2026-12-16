---
type: community
members: 79
---

# AgentTarget

**Members:** 79 nodes

## Members
- [[dot-__init__()_77]] - code - gateway/ingest_api/router.py
- [[dot-_build_forward_payload()]] - code - gateway/ingest_api/router.py
- [[dot-forward_to_agent()]] - code - gateway/ingest_api/router.py
- [[dot-forward_to_agent_stream()]] - code - gateway/ingest_api/router.py
- [[dot-health_check()_2]] - code - gateway/ingest_api/router.py
- [[dot-list_targets()]] - code - gateway/ingest_api/router.py
- [[dot-register_bots()]] - code - gateway/ingest_api/router.py
- [[dot-resolve_target()]] - code - gateway/ingest_api/router.py
- [[AgentTarget]] - code - gateway/ingest_api/models.py
- [[Any_24]] - code
- [[Build a fake httpx.Response whose .json() returns body.]] - rationale - gateway/tests/test_router_openai_translation.py
- [[Build the outbound payload for `target`, shared by the blocking and streaming…]] - rationale - gateway/ingest_api/router.py
- [[Check health of one or all agent targets Args target Specific target to…]] - rationale - gateway/ingest_api/router.py
- [[Determine which agent should receive this content Args request Forward…]] - rationale - gateway/ingest_api/router.py
- [[Downstream agent target]] - rationale - gateway/ingest_api/models.py
- [[Empty choices list raises ForwardError.]] - rationale - gateway/tests/test_router_openai_translation.py
- [[Exception_9]] - code
- [[Forward sanitized content to agent via HTTP POST Args target Agent target to…]] - rationale - gateway/ingest_api/router.py
- [[ForwardError]] - code - gateway/ingest_api/router.py
- [[Initialize router Args config Router configuration]] - rationale - gateway/ingest_api/router.py
- [[Live regression 2026-08-07 Hermes's own internal LLM failover (Anthropic…]] - rationale - gateway/tests/test_router_streaming.py
- [[Malformed OpenAI response (missing choices) raises ForwardError, not KeyError.]] - rationale - gateway/tests/test_router_openai_translation.py
- [[MultiAgentRouter]] - code - gateway/ingest_api/router.py
- [[Populate routing targets from the bots registry. Iterates all BotConfig entries…]] - rationale - gateway/ingest_api/router.py
- [[Raised when forwarding to agent fails]] - rationale - gateway/ingest_api/router.py
- [[Raised when no valid routing target found]] - rationale - gateway/ingest_api/router.py
- [[Return all configured agent targets Returns List of AgentTarget objects]] - rationale - gateway/ingest_api/router.py
- [[RouterError]] - code - gateway/ingest_api/router.py
- [[Routes content to appropriate agent containers Routing priority 1. Explicit…]] - rationale - gateway/ingest_api/router.py
- [[Stream sanitized content to an OpenAI-compatible agent, yielding text deltas as…]] - rationale - gateway/ingest_api/router.py
- [[Tests for MultiAgentRouter.forward_to_agent_stream — SSE relay to an OpenAI-…]] - rationale - gateway/tests/test_router_streaming.py
- [[Tests for §2.2 OpenAI-compatible target translation in MultiAgentRouter.…]] - rationale - gateway/tests/test_router_openai_translation.py
- [[The OpenAI payload must include a non-empty model field.]] - rationale - gateway/tests/test_router_openai_translation.py
- [[_aiter_lines()_3]] - code - gateway/tests/test_router_streaming.py
- [[_mock_response()]] - code - gateway/tests/test_router_openai_translation.py
- [[_mock_stream_response()]] - code - gateway/tests/test_router_streaming.py
- [[_sse_lines()]] - code - gateway/tests/test_router_streaming.py
- [[asyncio_34]] - code
- [[asyncio_35]] - code
- [[fixture_59]] - code
- [[fixture_60]] - code
- [[forward_to_agent extracts choices0.message.content and returns a string.]] - rationale - gateway/tests/test_router_openai_translation.py
- [[forward_to_agent passes response.json() through unchanged for chat targets.]] - rationale - gateway/tests/test_router_openai_translation.py
- [[forward_to_agent sends the generic {content, ledger_id, ...} body for chat…]] - rationale - gateway/tests/test_router_openai_translation.py
- [[forward_to_agent sends {model, messages} when chat_path ends…]] - rationale - gateway/tests/test_router_openai_translation.py
- [[ingest_apirouter.py]] - code - gateway/ingest_api/router.py
- [[mock_post()]] - code - gateway/tests/test_router_openai_translation.py
- [[mock_post()_1]] - code - gateway/tests/test_router_openai_translation.py
- [[mock_post()_2]] - code - gateway/tests/test_router_openai_translation.py
- [[mock_post()_3]] - code - gateway/tests/test_router_openai_translation.py
- [[mock_post()_4]] - code - gateway/tests/test_router_openai_translation.py
- [[mock_post()_5]] - code - gateway/tests/test_router_openai_translation.py
- [[mock_post()_6]] - code - gateway/tests/test_router_openai_translation.py
- [[mock_stream()_22]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_23]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_24]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_25]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_26]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_27]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_28]] - code - gateway/tests/test_router_streaming.py
- [[router()]] - code - gateway/tests/test_router_openai_translation.py
- [[router()_1]] - code - gateway/tests/test_router_streaming.py
- [[test_generic_target_returns_json_as_is()]] - code - gateway/tests/test_router_openai_translation.py
- [[test_generic_target_sends_content_body()]] - code - gateway/tests/test_router_openai_translation.py
- [[test_openai_empty_choices_raises_forward_error()]] - code - gateway/tests/test_router_openai_translation.py
- [[test_openai_malformed_response_raises_forward_error()]] - code - gateway/tests/test_router_openai_translation.py
- [[test_openai_payload_includes_model()]] - code - gateway/tests/test_router_openai_translation.py
- [[test_openai_target_returns_content_string()]] - code - gateway/tests/test_router_openai_translation.py
- [[test_openai_target_sends_messages_body()]] - code - gateway/tests/test_router_openai_translation.py
- [[test_router_openai_translation.py]] - code - gateway/tests/test_router_openai_translation.py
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
- 19 edges to [[_COMMUNITY_test_router.py]]
- 17 edges to [[_COMMUNITY_load_config]]
- 8 edges to [[_COMMUNITY_lifespan.py]]
- 8 edges to [[_COMMUNITY_test_forward_stream.py]]
- 6 edges to [[_COMMUNITY_forward.py]]
- 5 edges to [[_COMMUNITY__PipelineCaptor]]
- 5 edges to [[_COMMUNITY_ApprovalRequest]]
- 4 edges to [[_COMMUNITY_test_forward_routing.py]]
- 3 edges to [[_COMMUNITY_TestConfigValidation]]
- 3 edges to [[_COMMUNITY_EdgeStore]]
- 1 edge to [[_COMMUNITY_lifespan]]

## Top bridge nodes
- [[ingest_apirouter.py]] - degree 17, connects to 7 communities
- [[AgentTarget]] - degree 53, connects to 6 communities
- [[MultiAgentRouter]] - degree 33, connects to 5 communities
- [[test_router_streaming.py]] - degree 20, connects to 4 communities
- [[test_router_openai_translation.py]] - degree 18, connects to 4 communities
