---
type: community
members: 107
---

# Community 30

**Members:** 107 nodes

## Members
- [[.__aenter__()_3]] - code - gateway/tests/test_llm_proxy.py
- [[.__aenter__()_4]] - code - gateway/tests/test_llm_proxy.py
- [[.__aexit__()_3]] - code - gateway/tests/test_llm_proxy.py
- [[.__aexit__()_4]] - code - gateway/tests/test_llm_proxy.py
- [[.__init__()_42]] - code - gateway/proxy/llm_proxy.py
- [[.__init__()_194]] - code - gateway/tests/test_llm_proxy.py
- [[.__init__()_195]] - code - gateway/tests/test_llm_proxy.py
- [[.__init__()_196]] - code - gateway/tests/test_llm_proxy.py
- [[.__init__()_197]] - code - gateway/tests/test_llm_proxy.py
- [[.aiter_bytes()]] - code - gateway/tests/test_llm_proxy.py
- [[.aread()]] - code - gateway/tests/test_llm_proxy.py
- [[.block_credentials()_1]] - code - gateway/tests/test_llm_proxy.py
- [[.can_use_tool()_1]] - code - gateway/tests/test_llm_proxy.py
- [[.filter_xml_blocks()_1]] - code - gateway/tests/test_llm_proxy.py
- [[.get_stats()_4]] - code - gateway/proxy/llm_proxy.py
- [[.inject_headers()]] - code - gateway/tests/test_llm_proxy.py
- [[.sanitize()_3]] - code - gateway/tests/test_llm_proxy.py
- [[.stream()]] - code - gateway/tests/test_llm_proxy.py
- [[A cloud 400 that is NOT a quota wall must surface as a 400, not a 200.]] - rationale - gateway/tests/test_llm_proxy.py
- [[A known secret value echoed in a streaming delta must be scrubbed.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Allowed tool blocks must pass through unchanged.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Anthropic-bound request with x-api-key injector injects Bearer + beta, strips x]] - rationale - gateway/tests/test_llm_proxy.py
- [[Backend-down stays an in-stream SSE error frame under a 200 head (unchanged cont]] - rationale - gateway/tests/test_llm_proxy.py
- [[Connect failures to cloud providers keep the existing 502 behavior.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Connect timeout must exceed this host's measured DNS-resolution latency     (~4.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Events from 'unknown' user_id must not be blocked (not authenticated).]] - rationale - gateway/tests/test_llm_proxy.py
- [[Existing callers (with_head=False) keep getting bytes only — no StreamHead.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Fake CredentialInjector that records inject_headers calls and applies Anthropic]] - rationale - gateway/tests/test_llm_proxy.py
- [[First item yielded by proxy_messages_streaming(with_head=True).      Carries the]] - rationale - gateway/proxy/llm_proxy.py
- [[If openai_to_gemini_request raises, the request must still be     forwarded (unm]] - rationale - gateway/tests/test_gemini_via_openai_path.py
- [[LLMProxy]] - code - gateway/proxy/llm_proxy.py
- [[LM Studio down → 503 backend_unavailable with LM Studio hint.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Localnon-Anthropic destination injector must NOT be called.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Minimal ToolACLEnforcer stub that denies a named tool.]] - rationale - gateway/tests/test_llm_proxy.py
- [[MockTransport returning queued (status, body, headers) tuples in order.]] - rationale - gateway/tests/test_llm_proxy.py
- [[No streaming call site may hardcode its own connect timeout literal.      Guards]] - rationale - gateway/tests/test_llm_proxy.py
- [[Ollama down → 503 backend_unavailable with ollama serve hint.]] - rationale - gateway/tests/test_llm_proxy.py
- [[OpenClaw already sends Authorization Bearer — injector must leave it untouched.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Proxies LLM API calls (Anthropic, OpenAI, Google) through the security pipeline.]] - rationale - gateway/proxy/llm_proxy.py
- [[Regression 2026-08-07 a plain (non-Claude, non-Gemini, non-local)     OpenAI-mo]] - rationale - gateway/tests/test_llm_proxy.py
- [[Regression 2026-09-16 openai-local is AgentShroud's own local-model     prov]] - rationale - gateway/tests/test_llm_proxy.py
- [[Repeated connect failures log one WARNING per window, not per request.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Return a monkeypatched urlopen that captures the Request headers.]] - rationale - gateway/tests/test_llm_proxy.py
- [[Same regression as test_proxy_messages_strips_openai_local_prefix_and_routes_to_]] - rationale - gateway/tests/test_llm_proxy.py
- [[StreamHead]] - code - gateway/proxy/llm_proxy.py
- [[Streaming Anthropic request triggers inject_headers before httpx connects.]] - rationale - gateway/tests/test_llm_proxy.py
- [[The combined path v1chatcompletions with model=gemini- must end     up POST]] - rationale - gateway/tests/test_gemini_via_openai_path.py
- [[_FakeSanitizer]] - code - gateway/tests/test_llm_proxy.py
- [[_FakeToolACL]] - code - gateway/tests/test_llm_proxy.py
- [[_HeadFakeClient]] - code - gateway/tests/test_llm_proxy.py
- [[_HeadFakeResponse]] - code - gateway/tests/test_llm_proxy.py
- [[_TrackingInjector]] - code - gateway/tests/test_llm_proxy.py
- [[_flux_transport()]] - code - gateway/tests/test_llm_proxy.py
- [[_is_connect_error matches connection-level failures only.]] - rationale - gateway/tests/test_llm_proxy.py
- [[_make_fake_urlopen()]] - code - gateway/tests/test_llm_proxy.py
- [[_proxy_with_connect_refused()]] - code - gateway/tests/test_llm_proxy.py
- [[_run_stream()]] - code - gateway/tests/test_llm_proxy.py
- [[content_block_start with terminal_tool must be replaced with a text error block.]] - rationale - gateway/tests/test_llm_proxy.py
- [[marvin's Rapid-MLX runs with --served-model-name nemotron-3.5-lightning-rapid]] - rationale - gateway/tests/test_llm_proxy.py
- [[mlx_lm down (connection refused) → 503 backend_unavailable with start hint.]] - rationale - gateway/tests/test_llm_proxy.py
- [[test_all_streaming_clients_use_the_shared_connect_timeout_constant()]] - code - gateway/tests/test_llm_proxy.py
- [[test_backend_unavailable_warning_rate_limited()]] - code - gateway/tests/test_llm_proxy.py
- [[test_build_flux_request_forces_model_n_and_drops_unknown_fields()]] - code - gateway/tests/test_llm_proxy.py
- [[test_build_flux_request_rejects_bad_bodies()]] - code - gateway/tests/test_llm_proxy.py
- [[test_clamp_flux_size()]] - code - gateway/tests/test_llm_proxy.py
- [[test_cloud_backend_connect_failure_still_returns_502()]] - code - gateway/tests/test_llm_proxy.py
- [[test_credential_injector_called_in_streaming_path()]] - code - gateway/tests/test_llm_proxy.py
- [[test_credential_injector_does_not_overwrite_existing_bearer()]] - code - gateway/tests/test_llm_proxy.py
- [[test_credential_injector_injects_bearer_for_anthropic_x_api_key()]] - code - gateway/tests/test_llm_proxy.py
- [[test_credential_injector_not_applied_for_non_anthropic_dest()]] - code - gateway/tests/test_llm_proxy.py
- [[test_filter_outbound_streaming_filters_anthropic_content_text()]] - code - gateway/tests/test_llm_proxy.py
- [[test_filter_outbound_streaming_filters_openai_delta_content()]] - code - gateway/tests/test_llm_proxy.py
- [[test_gemini_via_openai_path.py]] - code - gateway/tests/test_gemini_via_openai_path.py
- [[test_is_connect_error_classification()]] - code - gateway/tests/test_llm_proxy.py
- [[test_llm_connect_timeout_clears_observed_dns_latency()]] - code - gateway/tests/test_llm_proxy.py
- [[test_llm_proxy.py]] - code - gateway/tests/test_llm_proxy.py
- [[test_lmstudio_connect_failure_returns_structured_503()]] - code - gateway/tests/test_llm_proxy.py
- [[test_mlxlm_connect_failure_returns_structured_503()]] - code - gateway/tests/test_llm_proxy.py
- [[test_ollama_connect_failure_returns_structured_503()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_gemini_translation_failure_falls_through_gracefully()]] - code - gateway/tests/test_gemini_via_openai_path.py
- [[test_proxy_image_generation_audits_without_prompt_text()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_image_generation_bad_body_returns_400_without_upstream_call()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_image_generation_does_not_retry_400()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_image_generation_forwards_with_local_key_and_clamped_size()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_image_generation_gives_up_after_max_attempts_with_503()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_image_generation_retries_503_then_succeeds()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_image_generation_unreachable_returns_502()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_messages_cloud_mode_keeps_claude_and_uses_anthropic()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_messages_plain_openai_model_substitutes_real_key()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_messages_rewrites_claude_opus_to_local_model()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_messages_streaming_strips_openai_local_prefix_and_routes_to_backend()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_messages_strips_ollama_prefix_for_openai_compat()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_messages_strips_openai_local_prefix_and_routes_to_backend()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_messages_timeout_returns_anthropic_compatible_fallback()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_messages_timeout_returns_openai_compatible_fallback()]] - code - gateway/tests/test_llm_proxy.py
- [[test_proxy_rewrites_gemini_via_openai_path()]] - code - gateway/tests/test_gemini_via_openai_path.py
- [[test_rapid_mlx_default_model_id_is_served_name_not_weights_path()]] - code - gateway/tests/test_llm_proxy.py
- [[test_scan_request_data_scans_messages_without_name_error()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_cloud_non_quota_400_also_propagates()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_connect_failure_keeps_in_stream_error_frame()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_default_contract_yields_only_bytes()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_secret_value_redacted()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_tool_acl_allows_permitted_tool()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_tool_acl_blocks_terminal_tool()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_tool_acl_skips_unknown_user()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_with_head_reports_200_then_chunks()]] - code - gateway/tests/test_llm_proxy.py
- [[test_streaming_with_head_reports_upstream_400_and_body()]] - code - gateway/tests/test_llm_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_30
SORT file.name ASC
```

## Connections to other communities
- 28 edges to [[_COMMUNITY_Community 20]]
- 14 edges to [[_COMMUNITY_Community 44]]
- 8 edges to [[_COMMUNITY_Community 15]]
- 4 edges to [[_COMMUNITY_Community 105]]
- 3 edges to [[_COMMUNITY_Community 188]]
- 3 edges to [[_COMMUNITY_Community 147]]
- 2 edges to [[_COMMUNITY_Community 57]]
- 2 edges to [[_COMMUNITY_Community 69]]
- 2 edges to [[_COMMUNITY_Community 18]]
- 2 edges to [[_COMMUNITY_Community 1226]]
- 1 edge to [[_COMMUNITY_Community 1732]]
- 1 edge to [[_COMMUNITY_Community 1557]]
- 1 edge to [[_COMMUNITY_Community 1336]]
- 1 edge to [[_COMMUNITY_Community 2065]]
- 1 edge to [[_COMMUNITY_Community 1088]]

## Top bridge nodes
- [[LLMProxy]] - degree 82, connects to 10 communities
- [[StreamHead]] - degree 25, connects to 5 communities
- [[test_llm_proxy.py]] - degree 55, connects to 1 community
- [[test_scan_request_data_scans_messages_without_name_error()]] - degree 4, connects to 1 community
- [[test_proxy_image_generation_forwards_with_local_key_and_clamped_size()]] - degree 3, connects to 1 community