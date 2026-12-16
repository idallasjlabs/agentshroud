---
type: community
members: 74
---

# test_anthropic_openai_translator.py

**Members:** 74 nodes

## Members
- [[A 429 that escaped the retry loop must trigger local failover.]] - rationale - gateway/tests/test_rate_limit_failover.py
- [[Anthropic v1messages response → OpenAI v1chatcompletions envelope.]] - rationale - gateway/proxy/anthropic_openai_translator.py
- [[Anthropic Messages API ↔ Ollama OpenAI-compat translator. Pure functions — no…]] - rationale - gateway/proxy/anthropic_openai_translator.py
- [[Claude-model-via-OpenAI-path translation. Hermes v0.16.0 routes Claude calls…]] - rationale - gateway/tests/test_claude_via_openai_path.py
- [[Convert an Anthropic message content field to OpenAI format.]] - rationale - gateway/proxy/anthropic_openai_translator.py
- [[Failover reply with choices (e.g. rate-limit stub) must not return…]] - rationale - gateway/tests/test_anthropic_openai_translator.py
- [[Failover reply with empty-string content must not return content.]] - rationale - gateway/tests/test_anthropic_openai_translator.py
- [[Failover reply with null content and no tool_calls must not return content.]] - rationale - gateway/tests/test_anthropic_openai_translator.py
- [[Failover to a qwen-family model must disable thinking mode Qwen3's think…]] - rationale - gateway/tests/test_anthropic_openai_translator.py
- [[Feed raw SSE bytes into the translator and collect Anthropic events.]] - rationale - gateway/tests/test_anthropic_openai_translator.py
- [[Flatten Anthropic system prompt (string or content-block list) to plain text.]] - rationale - gateway/proxy/anthropic_openai_translator.py
- [[LLM API Reverse Proxy — intercepts all OpenClaw ↔ (AnthropicOpenAIGoogle)…]] - rationale - gateway/proxy/llm_proxy.py
- [[OpenAI-compat SSE stream → Anthropic SSE stream translator. Consumes an async…]] - rationale - gateway/proxy/anthropic_openai_sse_translator.py
- [[Post-retry rate-limit failover. Observed 2026-06-131415 Anthropic returned…]] - rationale - gateway/tests/test_rate_limit_failover.py
- [[Return (True, anthropic_rate_limitopenai_rate_limit...) for a persistent…]] - rationale - gateway/proxy/llm_quota_detector.py
- [[Tests for gatewayproxyanthropic_openai_translator.py and…]] - rationale - gateway/tests/test_anthropic_openai_translator.py
- [[The combined path v1chatcompletions with model=claude- must end up POSTing…]] - rationale - gateway/tests/test_claude_via_openai_path.py
- [[Tool-call-only SSE stream must produce tool_use at index 0 (no text gap).]] - rationale - gateway/tests/test_anthropic_openai_translator.py
- [[Translate an Anthropic Messages request body to OpenAI chat completions format.…]] - rationale - gateway/proxy/anthropic_openai_translator.py
- [[Translate an Ollama OpenAI-compat response to Anthropic Messages API format.…]] - rationale - gateway/proxy/anthropic_openai_translator.py
- [[Translate an OpenAI v1chatcompletions request body to Anthropic…]] - rationale - gateway/proxy/anthropic_openai_translator.py
- [[Translate an OpenAI-compat SSE byte stream to Anthropic SSE byte events. Yields…]] - rationale - gateway/proxy/anthropic_openai_sse_translator.py
- [[_anthropic_content_to_openai()]] - code - gateway/proxy/anthropic_openai_translator.py
- [[_anthropic_system_to_openai()]] - code - gateway/proxy/anthropic_openai_translator.py
- [[_collect_sse()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[_random_msg_id()]] - code - gateway/proxy/anthropic_openai_sse_translator.py
- [[_random_msg_id()_1]] - code - gateway/proxy/anthropic_openai_translator.py
- [[_sse()]] - code - gateway/proxy/anthropic_openai_sse_translator.py
- [[anthropic_openai_sse_translator.py]] - code - gateway/proxy/anthropic_openai_sse_translator.py
- [[anthropic_openai_translator.py]] - code - gateway/proxy/anthropic_openai_translator.py
- [[anthropic_to_openai_request()]] - code - gateway/proxy/anthropic_openai_translator.py
- [[anthropic_to_openai_response()]] - code - gateway/proxy/anthropic_openai_translator.py
- [[asyncio_82]] - code
- [[asyncio_83]] - code
- [[fake_open()_2]] - code - gateway/tests/test_claude_via_openai_path.py
- [[is_rate_limited_post_retry()]] - code - gateway/proxy/llm_quota_detector.py
- [[llm_proxy.py_2]] - code - gateway/proxy/llm_proxy.py
- [[mock_forward()_5]] - code - gateway/tests/test_claude_via_openai_path.py
- [[mock_forward()_6]] - code - gateway/tests/test_rate_limit_failover.py
- [[openai_to_anthropic_request()]] - code - gateway/proxy/anthropic_openai_translator.py
- [[openai_to_anthropic_response()]] - code - gateway/proxy/anthropic_openai_translator.py
- [[source()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_anthropic_openai_translator.py]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_anthropic_to_openai_response_envelope()]] - code - gateway/tests/test_claude_via_openai_path.py
- [[test_claude_via_openai_path.py]] - code - gateway/tests/test_claude_via_openai_path.py
- [[test_detector_empty_body_still_fires_as_generic_cloud()]] - code - gateway/tests/test_rate_limit_failover.py
- [[test_detector_fires_on_plain_429()]] - code - gateway/tests/test_rate_limit_failover.py
- [[test_detector_skips_non_429()]] - code - gateway/tests/test_rate_limit_failover.py
- [[test_openai_to_anthropic_request_strips_system_role()]] - code - gateway/tests/test_claude_via_openai_path.py
- [[test_proxy_failover_on_post_retry_429()]] - code - gateway/tests/test_rate_limit_failover.py
- [[test_proxy_rewrites_claude_via_openai_path()]] - code - gateway/tests/test_claude_via_openai_path.py
- [[test_rate_limit_failover.py]] - code - gateway/tests/test_rate_limit_failover.py
- [[test_sse_translator_basic_text_stream()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_sse_translator_empty_stream_emits_full_sequence()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_sse_translator_model_preserved_in_message_start()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_sse_translator_stop_reason_propagated()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_sse_translator_tool_call_only_starts_at_index_0()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_anthropic_tool_definitions()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_basic_text_message()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_empty_choices_yields_nonempty_content()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_empty_string_content_yields_nonempty_content()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_max_tokens_finish_reason()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_no_system_prompt()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_non_qwen_target_unchanged()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_null_content_no_tool_calls_yields_nonempty_content()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_openai_to_anthropic_basic()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_preserves_original_model()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_qwen_target_injects_no_think()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_qwen_target_no_system_still_gets_no_think()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_system_block_list()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_tool_calls_to_tool_use()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_tool_result_becomes_tool_role_message()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[test_translator_tool_use_blocks()]] - code - gateway/tests/test_anthropic_openai_translator.py
- [[translate_openai_sse_to_anthropic()]] - code - gateway/proxy/anthropic_openai_sse_translator.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_anthropic_openai_translatorpy
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_LLMProxy]]
- 6 edges to [[_COMMUNITY_test_gemini_openai_translator.py]]
- 5 edges to [[_COMMUNITY_is_overloaded]]
- 2 edges to [[_COMMUNITY_test_llm_proxy.py]]
- 2 edges to [[_COMMUNITY_main.rs]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_forward_stream.py]]
- 1 edge to [[_COMMUNITY_socrouter.py]]
- 1 edge to [[_COMMUNITY_dot-_suppress_qwen3_thinking]]
- 1 edge to [[_COMMUNITY_test_proxy_gemini_translation_failure_falls_through_gracefully]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_failover.py]]

## Top bridge nodes
- [[llm_proxy.py_2]] - degree 27, connects to 7 communities
- [[source()]] - degree 4, connects to 3 communities
- [[test_rate_limit_failover.py]] - degree 9, connects to 2 communities
- [[is_rate_limited_post_retry()]] - degree 8, connects to 2 communities
- [[anthropic_to_openai_request()]] - degree 19, connects to 1 community
