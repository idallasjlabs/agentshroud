---
type: community
members: 101
---

# AgentTarget

**Members:** 101 nodes

## Members
- [[dot-__init__()_230]] - code - gateway/tests/test_forward_stream.py
- [[dot-_build_forward_payload()]] - code - gateway/ingest_api/router.py
- [[dot-forward_to_agent()]] - code - gateway/ingest_api/router.py
- [[dot-forward_to_agent_stream()]] - code - gateway/ingest_api/router.py
- [[dot-health_check()_5]] - code - gateway/ingest_api/router.py
- [[dot-list_targets()]] - code - gateway/ingest_api/router.py
- [[dot-process_inbound()_9]] - code - gateway/tests/test_forward_stream.py
- [[dot-process_outbound()_5]] - code - gateway/tests/test_forward_stream.py
- [[dot-process_outbound()_6]] - code - gateway/tests/test_forward_stream.py
- [[dot-resolve_target()]] - code - gateway/ingest_api/router.py
- [[2-sentence sliding window over `sentences` each window (previous + current,…]] - rationale - gateway/ingest_api/routes/forward.py
- [[AgentTarget]] - code - gateway/ingest_api/models.py
- [[AgentTarget accepts custom chat_path and health_path.]] - rationale - gateway/tests/test_router.py
- [[AgentTarget defaults chat_path and health_path correctly.]] - rationale - gateway/tests/test_router.py
- [[Any_91]] - code
- [[Buffer streamed text deltas and yield each complete sentence as soon as its…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Build a mock app_state whose router streams `sentences_out` as raw text deltas…]] - rationale - gateway/tests/test_forward_stream.py
- [[Build the outbound payload for `target`, shared by the blocking and streaming…]] - rationale - gateway/ingest_api/router.py
- [[Check health of one or all agent targets Args target Specific target to…]] - rationale - gateway/ingest_api/router.py
- [[Determine which agent should receive this content Args request Forward…]] - rationale - gateway/ingest_api/router.py
- [[Downstream agent target]] - rationale - gateway/ingest_api/models.py
- [[Exception_21]] - code
- [[Forward sanitized content to agent via HTTP POST Args target Agent target to…]] - rationale - gateway/ingest_api/router.py
- [[ForwardError]] - code - gateway/ingest_api/router.py
- [[Live regression 2026-08-07 Hermes's own internal LLM failover (Anthropic…]] - rationale - gateway/tests/test_router_streaming.py
- [[Mock pipeline that blocks any window containing the word 'secret'.]] - rationale - gateway/tests/test_forward_stream.py
- [[Mock pipeline whose process_outbound returns the window text unchanged —…]] - rationale - gateway/tests/test_forward_stream.py
- [[Raised when forwarding to agent fails]] - rationale - gateway/ingest_api/router.py
- [[Raised when no valid routing target found]] - rationale - gateway/ingest_api/router.py
- [[Resolve the outbound trust level for `request`, shared by the blocking and…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Return all configured agent targets Returns List of AgentTarget objects]] - rationale - gateway/ingest_api/router.py
- [[RouterError]] - code - gateway/ingest_api/router.py
- [[Stream sanitized content to an OpenAI-compatible agent, yielding text deltas as…]] - rationale - gateway/ingest_api/router.py
- [[Tests for POST forwardstream — the streaming voice pipeline. Covers the…]] - rationale - gateway/tests/test_forward_stream.py
- [[_BlockingPipeline]] - code - gateway/tests/test_forward_stream.py
- [[_PassthroughPipeline]] - code - gateway/tests/test_forward_stream.py
- [[_aiter()]] - code - gateway/tests/test_forward_stream.py
- [[_aiter_lines()_3]] - code - gateway/tests/test_router_streaming.py
- [[_event_stream()]] - code - gateway/ingest_api/routes/forward.py
- [[_filtered_sentence_stream()]] - code - gateway/ingest_api/routes/forward.py
- [[_make_stream_app_state()]] - code - gateway/tests/test_forward_stream.py
- [[_mock_stream_response()]] - code - gateway/tests/test_router_streaming.py
- [[_parse_sse_events()]] - code - gateway/tests/test_forward_stream.py
- [[_post_stream()]] - code - gateway/tests/test_forward_stream.py
- [[_queued()]] - code - gateway/tests/test_forward_stream.py
- [[_raise_forward_error()]] - code - gateway/tests/test_forward_stream.py
- [[_raise_unexpected()]] - code - gateway/tests/test_forward_stream.py
- [[_request()]] - code - gateway/tests/test_forward_stream.py
- [[_resolve_user_trust_level()]] - code - gateway/ingest_api/routes/forward.py
- [[_sentences_from_deltas()]] - code - gateway/ingest_api/routes/forward.py
- [[_sse_lines()]] - code - gateway/tests/test_router_streaming.py
- [[_stream()_1]] - code - gateway/tests/test_forward_stream.py
- [[_target()]] - code - gateway/tests/test_forward_stream.py
- [[asyncio_87]] - code
- [[asyncio_88]] - code
- [[mock_stream()_22]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_23]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_24]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_25]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_26]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_27]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_28]] - code - gateway/tests/test_router_streaming.py
- [[parametrize_37]] - code
- [[process_outbound()_21]] - code - gateway/tests/test_forward_stream.py
- [[process_outbound()_22]] - code - gateway/tests/test_forward_stream.py
- [[test_agent_target_custom_paths()]] - code - gateway/tests/test_router.py
- [[test_agent_target_default_paths()]] - code - gateway/tests/test_router.py
- [[test_filtered_stream_blocked_final_sentence_yields_nothing()]] - code - gateway/tests/test_forward_stream.py
- [[test_filtered_stream_blocked_window_releases_nothing_for_that_window()]] - code - gateway/tests/test_forward_stream.py
- [[test_filtered_stream_redaction_applies_to_released_sentence()]] - code - gateway/tests/test_forward_stream.py
- [[test_filtered_stream_releases_sentences_in_order()]] - code - gateway/tests/test_forward_stream.py
- [[test_filtered_stream_sentinel_stripped_fails_safe_by_releasing_all()]] - code - gateway/tests/test_forward_stream.py
- [[test_filtered_stream_single_sentence_flushed_alone()]] - code - gateway/tests/test_forward_stream.py
- [[test_filtered_stream_windows_are_pairs_joined_by_sentinel()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream.py]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_503_when_no_pipeline_configured()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_drops_credential_bearing_sentence()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_emits_sentence_events_then_done()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_forward_error_still_emits_done_event()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_ledger_failure_still_emits_done_event()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_records_ledger_entry_with_full_assembled_text()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_rejects_non_openai_compat_target()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_returns_early_response_when_queued_for_approval()]] - code - gateway/tests/test_forward_stream.py
- [[test_forward_stream_unexpected_error_still_emits_done_event()]] - code - gateway/tests/test_forward_stream.py
- [[test_resolve_trust_level_maps_trust_score_to_tier()]] - code - gateway/tests/test_forward_stream.py
- [[test_resolve_trust_level_no_trust_info_for_target_defaults_untrusted()]] - code - gateway/tests/test_forward_stream.py
- [[test_resolve_trust_level_no_trust_manager_defaults_untrusted()]] - code - gateway/tests/test_forward_stream.py
- [[test_resolve_trust_level_non_owner_user_id_does_not_upgrade()]] - code - gateway/tests/test_forward_stream.py
- [[test_resolve_trust_level_owner_user_id_upgrades_to_full()]] - code - gateway/tests/test_forward_stream.py
- [[test_sentences_from_deltas_empty_stream_yields_nothing()]] - code - gateway/tests/test_forward_stream.py
- [[test_sentences_from_deltas_flushes_trailing_fragment_without_punctuation()]] - code - gateway/tests/test_forward_stream.py
- [[test_sentences_from_deltas_single_delta_full_sentence()]] - code - gateway/tests/test_forward_stream.py
- [[test_sentences_from_deltas_splits_on_boundaries()]] - code - gateway/tests/test_forward_stream.py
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
- 28 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 13 edges to [[_COMMUNITY_forward.py]]
- 10 edges to [[_COMMUNITY_asyncio_8]]
- 9 edges to [[_COMMUNITY_test_forward_routing.py]]
- 9 edges to [[_COMMUNITY__mock_response]]
- 4 edges to [[_COMMUNITY_TestConfigValidation]]
- 4 edges to [[_COMMUNITY_AsyncMock]]
- 3 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 2 edges to [[_COMMUNITY_app]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[AgentTarget]] - degree 53, connects to 6 communities
- [[test_forward_stream.py]] - degree 44, connects to 4 communities
- [[ForwardError]] - degree 24, connects to 4 communities
- [[_resolve_user_trust_level()]] - degree 12, connects to 2 communities
- [[dot-resolve_target()]] - degree 5, connects to 2 communities
