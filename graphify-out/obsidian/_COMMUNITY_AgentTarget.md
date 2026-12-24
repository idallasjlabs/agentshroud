---
type: community
members: 122
---

# AgentTarget

**Members:** 122 nodes

## Members
- [[dot-_build_forward_payload()]] - code - gateway/ingest_api/router.py
- [[dot-forward_to_agent()]] - code - gateway/ingest_api/router.py
- [[dot-forward_to_agent_stream()]] - code - gateway/ingest_api/router.py
- [[dot-health_check()_3]] - code - gateway/ingest_api/router.py
- [[dot-list_targets()]] - code - gateway/ingest_api/router.py
- [[dot-register_bots()]] - code - gateway/ingest_api/router.py
- [[dot-resolve_target()]] - code - gateway/ingest_api/router.py
- [[AgentTarget]] - code - gateway/ingest_api/models.py
- [[AgentTarget accepts custom chat_path and health_path.]] - rationale - gateway/tests/test_router.py
- [[AgentTarget defaults chat_path and health_path correctly.]] - rationale - gateway/tests/test_router.py
- [[Any_40]] - code
- [[Both bots must be reachable via the same router without conflict.]] - rationale - gateway/tests/test_router.py
- [[Build the outbound payload for `target`, shared by the blocking and streaming…]] - rationale - gateway/ingest_api/router.py
- [[Check health of one or all agent targets Args target Specific target to…]] - rationale - gateway/ingest_api/router.py
- [[Create a router configuration for testing]] - rationale - gateway/tests/test_router.py
- [[Create a router instance for testing]] - rationale - gateway/tests/test_router.py
- [[Determine which agent should receive this content Args request Forward…]] - rationale - gateway/ingest_api/router.py
- [[Downstream agent target]] - rationale - gateway/ingest_api/models.py
- [[Exception_15]] - code
- [[Forward sanitized content to agent via HTTP POST Args target Agent target to…]] - rationale - gateway/ingest_api/router.py
- [[ForwardError]] - code - gateway/ingest_api/router.py
- [[Live regression 2026-08-07 Hermes's own internal LLM failover (Anthropic…]] - rationale - gateway/tests/test_router_streaming.py
- [[MultiAgentRouter]] - code - gateway/ingest_api/router.py
- [[OpenClaw OpenAI-compatible chat endpoint for gateway forward (owner decision…]] - rationale - gateway/tests/test_openclaw_chat_api.py
- [[Path_28]] - code
- [[Populate routing targets from the bots registry. Iterates all BotConfig entries…]] - rationale - gateway/ingest_api/router.py
- [[Raised when forwarding to agent fails]] - rationale - gateway/ingest_api/router.py
- [[Raised when no valid routing target found]] - rationale - gateway/ingest_api/router.py
- [[Return all configured agent targets Returns List of AgentTarget objects]] - rationale - gateway/ingest_api/router.py
- [[RouterError]] - code - gateway/ingest_api/router.py
- [[Routes content to appropriate agent containers Routing priority 1. Explicit…]] - rationale - gateway/ingest_api/router.py
- [[Stream sanitized content to an OpenAI-compatible agent, yielding text deltas as…]] - rationale - gateway/ingest_api/router.py
- [[Test forwarding handles HTTP error responses]] - rationale - gateway/tests/test_router.py
- [[Test forwarding handles timeout exception]] - rationale - gateway/tests/test_router.py
- [[Test forwarding handles unexpected exceptions]] - rationale - gateway/tests/test_router.py
- [[Test forwarding to offline agent raises ForwardError]] - rationale - gateway/tests/test_router.py
- [[Test health check for offline agent]] - rationale - gateway/tests/test_router.py
- [[Test health check for single target]] - rationale - gateway/tests/test_router.py
- [[Test health check with healthy agent]] - rationale - gateway/tests/test_router.py
- [[Test listing all configured targets]] - rationale - gateway/tests/test_router.py
- [[Test routing to default target]] - rationale - gateway/tests/test_router.py
- [[Test routing with explicit route_to]] - rationale - gateway/tests/test_router.py
- [[Test routing with invalid explicit target falls back to default]] - rationale - gateway/tests/test_router.py
- [[Tests for MultiAgentRouter.forward_to_agent_stream — SSE relay to an OpenAI-…]] - rationale - gateway/tests/test_router_streaming.py
- [[Tests for multi-agent router]] - rationale - gateway/tests/test_router.py
- [[Tests for §2.2 OpenAI-compatible target translation in MultiAgentRouter.…]] - rationale - gateway/tests/test_router_openai_translation.py
- [[_aiter_lines()_1]] - code - gateway/tests/test_router_streaming.py
- [[_bot()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[_mock_stream_response()]] - code - gateway/tests/test_router_streaming.py
- [[_raise_connect()]] - code - gateway/tests/test_router.py
- [[_run_patch()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[_sse_lines()]] - code - gateway/tests/test_router_streaming.py
- [[asyncio_40]] - code
- [[asyncio_41]] - code
- [[fixture_67]] - code
- [[fixture_68]] - code
- [[fixture_69]] - code
- [[forward_to_agent builds URL from target.chat_path.]] - rationale - gateway/tests/test_router.py
- [[health_check builds URL from target.health_path.]] - rationale - gateway/tests/test_router.py
- [[httpx_1]] - document - docs/vault/05 - Dependencies/httpx.md
- [[ingest_apirouter.py]] - code - gateway/ingest_api/router.py
- [[json()_1]] - code - gateway/tests/test_router.py
- [[load_config computes CORS origins from the configured port.]] - rationale - gateway/tests/test_router.py
- [[mock_get()]] - code - gateway/tests/test_router.py
- [[mock_get()_1]] - code - gateway/tests/test_router.py
- [[mock_post()]] - code - gateway/tests/test_router.py
- [[mock_post()_1]] - code - gateway/tests/test_router.py
- [[mock_post()_2]] - code - gateway/tests/test_router.py
- [[mock_post()_3]] - code - gateway/tests/test_router.py
- [[mock_stream()_4]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_5]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_6]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_7]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_8]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_9]] - code - gateway/tests/test_router_streaming.py
- [[mock_stream()_10]] - code - gateway/tests/test_router_streaming.py
- [[raise_for_status()]] - code - gateway/tests/test_router.py
- [[raise_for_status()_1]] - code - gateway/tests/test_router.py
- [[route_to='hermes' must resolve to the Hermes AgentTarget.]] - rationale - gateway/tests/test_router.py
- [[router()]] - code - gateway/tests/test_router_openai_translation.py
- [[router()_1]] - code - gateway/tests/test_router.py
- [[router()_2]] - code - gateway/tests/test_router_streaming.py
- [[router_config()]] - code - gateway/tests/test_router.py
- [[test_agent_target_custom_paths()]] - code - gateway/tests/test_router.py
- [[test_agent_target_default_paths()]] - code - gateway/tests/test_router.py
- [[test_api_key_secret_rejects_non_secret_names()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_chat_model_names_the_owner_agent_the_patch_seeds()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_cors_origins_include_configured_port()]] - code - gateway/tests/test_router.py
- [[test_example_config_routes_openclaw_to_chat_completions()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_forward_to_agent_http_error()]] - code - gateway/tests/test_router.py
- [[test_forward_to_agent_offline()]] - code - gateway/tests/test_router.py
- [[test_forward_to_agent_timeout()]] - code - gateway/tests/test_router.py
- [[test_forward_to_agent_unexpected_error()]] - code - gateway/tests/test_router.py
- [[test_forward_uses_chat_path()]] - code - gateway/tests/test_router.py
- [[test_health_check_healthy_agent()]] - code - gateway/tests/test_router.py
- [[test_health_check_offline_agent()]] - code - gateway/tests/test_router.py
- [[test_health_check_single_target()]] - code - gateway/tests/test_router.py
- [[test_health_check_uses_health_path()]] - code - gateway/tests/test_router.py
- [[test_hermes_and_openclaw_coexist()]] - code - gateway/tests/test_router.py
- [[test_list_targets()]] - code - gateway/tests/test_router.py
- [[test_openclaw_chat_api.py]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_patch_enables_chat_completions_only()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_patch_is_idempotent()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_patch_kill_switch_disables_endpoint()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_payload_uses_target_chat_model()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_register_bots_default_secret_name_unchanged()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_register_bots_reads_named_secret()]] - code - gateway/tests/test_openclaw_chat_api.py
- [[test_resolve_target_default()]] - code - gateway/tests/test_router.py
- [[test_resolve_target_explicit()]] - code - gateway/tests/test_router.py
- [[test_resolve_target_invalid_explicit()]] - code - gateway/tests/test_router.py
- [[test_resolves_hermes_target()]] - code - gateway/tests/test_router.py
- [[test_router.py]] - code - gateway/tests/test_router.py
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
- 20 edges to [[_COMMUNITY_TestConfigValidation]]
- 17 edges to [[_COMMUNITY__mock_response]]
- 14 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 9 edges to [[_COMMUNITY_test_forward_stream.py]]
- 7 edges to [[_COMMUNITY_lifespan.py]]
- 6 edges to [[_COMMUNITY_forward.py]]
- 6 edges to [[_COMMUNITY_ApprovalRequest]]
- 5 edges to [[_COMMUNITY_test_ssh_endpoints.py]]
- 5 edges to [[_COMMUNITY__PipelineCaptor]]
- 4 edges to [[_COMMUNITY_test_forward_routing.py]]
- 3 edges to [[_COMMUNITY_EdgeStore]]
- 2 edges to [[_COMMUNITY_test_canvas_proxy_refuses_openai_surface]]
- 2 edges to [[_COMMUNITY_test_collaborator_greeter.py]]
- 2 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 1 edge to [[_COMMUNITY_test_dashboard.py]]
- 1 edge to [[_COMMUNITY_test_dns_canvas_coverage.py]]
- 1 edge to [[_COMMUNITY_test_edge_obsidian_vault.py]]
- 1 edge to [[_COMMUNITY_ProxyResult]]
- 1 edge to [[_COMMUNITY_httpx]]
- 1 edge to [[_COMMUNITY_server.py]]
- 1 edge to [[_COMMUNITY_test_security_fixes.py]]
- 1 edge to [[_COMMUNITY_test_soc_egress_endpoints.py]]
- 1 edge to [[_COMMUNITY_ObsidianVault]]
- 1 edge to [[_COMMUNITY_canvas_proxy.py]]
- 1 edge to [[_COMMUNITY_test_edge_facades.py]]
- 1 edge to [[_COMMUNITY_test_edge_fuzz.py]]
- 1 edge to [[_COMMUNITY_TestEgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_dashboard_endpoints.py]]
- 1 edge to [[_COMMUNITY_test_soc_edge.py]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]

## Top bridge nodes
- [[httpx_1]] - degree 28, connects to 21 communities
- [[AgentTarget]] - degree 55, connects to 6 communities
- [[ingest_apirouter.py]] - degree 18, connects to 6 communities
- [[MultiAgentRouter]] - degree 33, connects to 4 communities
- [[test_router_openai_translation.py]] - degree 18, connects to 4 communities
