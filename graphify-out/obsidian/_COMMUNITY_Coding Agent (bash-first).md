---
type: community
members: 14
---

# Coding Agent (bash-first)

**Members:** 14 nodes

## Members
- [[A final delta with no terminal punctuation is flushed once the SSE     stream en]] - rationale - gateway/tests/test_voice_gateway.py
- [[A malformedunexpected-shape SSE chunk is skipped, not fatal — a good     senten]] - rationale - gateway/tests/test_voice_gateway.py
- [[Build OpenAI-shaped streaming SSE lines for a sequence of content deltas.]] - rationale - gateway/tests/test_voice_gateway.py
- [[Request body must carry the configured model, max_tokens=150, and     streamtru]] - rationale - gateway/tests/test_voice_gateway.py
- [[Stream conversation history through the gateway's OpenAI-compat     endpoint, yi]] - rationale - voice_gateway/server.py
- [[The full messages history (system + prior turns) is sent in the request body.]] - rationale - gateway/tests/test_voice_gateway.py
- [[_call_llm_stream posts to v1chatcompletions with streamtrue and     yields e]] - rationale - gateway/tests/test_voice_gateway.py
- [[_call_llm_stream()]] - code - voice_gateway/server.py
- [[_openai_delta_lines()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_flushes_trailing_fragment()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_sends_correct_model_and_max_tokens()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_sends_full_history()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_skips_malformed_chunks()]] - code - gateway/tests/test_voice_gateway.py
- [[test_call_llm_stream_yields_sentences()]] - code - gateway/tests/test_voice_gateway.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Coding_Agent_bash-first
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_ModeRequest]]
- 3 edges to [[_COMMUNITY_3. Brutally Honest Self-Assessment]]

## Top bridge nodes
- [[_call_llm_stream()]] - degree 10, connects to 2 communities
- [[_openai_delta_lines()]] - degree 5, connects to 1 community
- [[test_call_llm_stream_yields_sentences()]] - degree 4, connects to 1 community
- [[test_call_llm_stream_flushes_trailing_fragment()]] - degree 4, connects to 1 community
- [[test_call_llm_stream_skips_malformed_chunks()]] - degree 4, connects to 1 community