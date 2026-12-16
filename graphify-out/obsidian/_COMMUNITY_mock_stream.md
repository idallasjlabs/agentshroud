---
type: community
members: 73
---

# mock_stream

**Members:** 73 nodes

## Members
- [[A final delta with no terminal punctuation is flushed once the SSE stream ends,…]] - rationale - gateway/tests/test_voice_gateway.py
- [[A malformedunexpected-shape SSE chunk is skipped, not fatal — a good sentence…]] - rationale - gateway/tests/test_voice_gateway.py
- [[A non-400 HTTP error (e.g. 500) is a real failure, not the OpenClaw no-…]] - rationale - gateway/tests/test_voice_gateway.py
- [[A single corrupted SSE line logs a warning and is skipped — it must not abort…]] - rationale - gateway/tests/test_voice_gateway.py
- [[A stream that goes straight to 'done' with no sentence events (e.g. everything…]] - rationale - gateway/tests/test_voice_gateway.py
- [[Agents with no streaming-compatible chat_path (OpenClaw) get a 400 from the…]] - rationale - gateway/tests/test_voice_gateway.py
- [[Build OpenAI-shaped streaming SSE lines for a sequence of content deltas.]] - rationale - gateway/tests/test_voice_gateway.py
- [[Build a mock httpx.Response usable as the yield value of a mocked…]] - rationale - gateway/tests/test_voice_gateway.py
- [[Build a mock httpx.Response usable as the yield value of a mocked…_1]] - rationale - gateway/tests/test_voice_gateway.py
- [[GATEWAY_OWNER_USER_ID is sent as X-AgentShroud-User-Id header (not a body…]] - rationale - gateway/tests/test_voice_gateway.py
- [[LISTEN → binary PCM → END → STT → forwardstream → TTS → PCM + END → idle.]] - rationale - gateway/tests/test_voice_gateway.py
- [[Regression a single-sentence reply still produces exactly one synthesize call.]] - rationale - gateway/tests/test_voice_gateway.py
- [[Request body must carry the configured model, max_tokens=150, and streamtrue…]] - rationale - gateway/tests/test_voice_gateway.py
- [[SSE keepalive comments (' ...') and blank lines are ignored, not treated as…]] - rationale - gateway/tests/test_voice_gateway.py
- [[Sentence-chunked TTS synthesize() is called once per sentence; all PCM arrives…]] - rationale - gateway/tests/test_voice_gateway.py
- [[Stream conversation history through the gateway's OpenAI-compat endpoint,…]] - rationale - voice_gateway/server.py
- [[The full messages history (system + prior turns) is sent in the request body.]] - rationale - gateway/tests/test_voice_gateway.py
- [[__aenter__()_7]] - code - gateway/tests/test_voice_gateway.py
- [[__aexit__()_7]] - code - gateway/tests/test_voice_gateway.py
- [[__init__()_22]] - code - gateway/tests/test_voice_gateway.py
- [[_aiter_lines()_2]] - code - gateway/tests/test_voice_gateway.py
- [[_aiter_lines()_3]] - code - gateway/tests/test_voice_gateway.py
- [[_call_agent_stream POSTs to forwardstream and yields each sentence event as…]] - rationale - gateway/tests/test_voice_gateway.py
- [[_call_agent_stream must POST to forwardstream with streamtrue, not the old…]] - rationale - gateway/tests/test_voice_gateway.py
- [[_call_agent_stream must pass a structured httpx.Timeout to AsyncClient. The…]] - rationale - gateway/tests/test_voice_gateway.py
- [[_call_agent_stream must yield a spoken fallback string and log a WARNING when…]] - rationale - gateway/tests/test_voice_gateway.py
- [[_call_llm_stream posts to v1chatcompletions with streamtrue and yields each…]] - rationale - gateway/tests/test_voice_gateway.py
- [[_call_llm_stream()]] - code - voice_gateway/server.py
- [[_drain()]] - code - gateway/tests/test_voice_gateway.py
- [[_mock_llm_stream_resp()]] - code - gateway/tests/test_voice_gateway.py
- [[_mock_stream_resp()_1]] - code - gateway/tests/test_voice_gateway.py
- [[_mock_synthesize()]] - code - gateway/tests/test_voice_gateway.py
- [[_mock_synthesize()_1]] - code - gateway/tests/test_voice_gateway.py
- [[_openai_delta_lines()]] - code - gateway/tests/test_voice_gateway.py
- [[_sse_body()_1]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_12]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_13]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_14]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_15]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_16]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_17]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_18]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_19]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_20]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_21]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_22]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_23]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_24]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_25]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_26]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_27]] - code - gateway/tests/test_voice_gateway.py
- [[mock_stream()_28]] - code - gateway/tests/test_voice_gateway.py
- [[omlx-keepwarm.sh]] - code - scripts/omlx-keepwarm.sh
- [[omlx-keepwarm.sh script]] - code - scripts/omlx-keepwarm.sh
- [[stream()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_read_timeout_returns_fallback()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_stream_empty_stream_yields_nothing()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_stream_malformed_json_line_skipped_not_fatal()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_stream_non_400_http_error_falls_back()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_stream_non_streaming_agent_returns_telegram_notice()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_stream_posts_to_forward_stream_endpoint()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_stream_skips_blank_and_comment_lines()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_stream_yields_sentences_in_order()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_agent_uses_structured_timeout()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_flushes_trailing_fragment()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_sends_correct_model_and_max_tokens()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_sends_full_history()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_skips_malformed_chunks()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_yields_sentences()]] - code - gateway/tests/test_voice_gateway.py
- [[test_owner_user_id_propagated_as_header()]] - code - gateway/tests/test_voice_gateway.py
- [[test_ws_full_utterance_state_sequence()]] - code - gateway/tests/test_voice_gateway.py
- [[test_ws_one_sentence_reply_unchanged()]] - code - gateway/tests/test_voice_gateway.py
- [[test_ws_sentence_chunked_tts_calls_synthesize_per_sentence()]] - code - gateway/tests/test_voice_gateway.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/mock_stream
SORT file.name ASC
```

## Connections to other communities
- 23 edges to [[_COMMUNITY_test_voice_gateway.py]]
- 16 edges to [[_COMMUNITY_asyncio_6]]
- 7 edges to [[_COMMUNITY_test_voice_latency_guard.py]]
- 3 edges to [[_COMMUNITY_server.py]]
- 3 edges to [[_COMMUNITY_app]]

## Top bridge nodes
- [[test_ws_one_sentence_reply_unchanged()]] - degree 8, connects to 3 communities
- [[test_call_agent_stream_empty_stream_yields_nothing()]] - degree 7, connects to 3 communities
- [[test_call_agent_stream_malformed_json_line_skipped_not_fatal()]] - degree 7, connects to 3 communities
- [[test_call_agent_stream_skips_blank_and_comment_lines()]] - degree 7, connects to 3 communities
- [[test_call_agent_stream_yields_sentences_in_order()]] - degree 7, connects to 3 communities
