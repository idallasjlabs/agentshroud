---
type: community
members: 87
---

# PIISanitizer

**Members:** 87 nodes

## Members
- [[dot-__init__()_99]] - code - gateway/ingest_api/sanitizer.py
- [[dot-_init_presidio()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-_redacting_pii()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-_resolve_threshold()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-block_credentials()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-filter_xml_blocks()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-get_mode()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-guard()]] - code - gateway/tests/test_performance.py
- [[dot-pipeline()]] - code - gateway/tests/test_performance.py
- [[dot-pipeline()_1]] - code - gateway/tests/test_performance.py
- [[dot-sanitizer()_1]] - code - gateway/tests/test_performance.py
- [[dot-set_global_mode()]] - code - gateway/proxy/pipeline.py
- [[dot-test_1000_messages_under_10s()]] - code - gateway/tests/test_performance.py
- [[dot-test_1000_messages_under_5s()]] - code - gateway/tests/test_performance.py
- [[dot-test_100_inbound_messages_under_5s()]] - code - gateway/tests/test_performance.py
- [[dot-test_100_outbound_messages_under_5s()]] - code - gateway/tests/test_performance.py
- [[dot-test_detection_accuracy_at_scale()]] - code - gateway/tests/test_performance.py
- [[dot-test_non_owner_inbound_query_still_redacted()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_owner_inbound_query_not_pii_redacted()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_pii_detection_accuracy_at_scale()]] - code - gateway/tests/test_performance.py
- [[dot-test_pii_inbound_latency()]] - code - gateway/tests/test_performance.py
- [[dot-test_pii_sanitizer_default_enforcement()]] - code - gateway/tests/test_enforce_defaults.py
- [[dot-test_pii_sanitizer_mode_param()]] - code - gateway/tests/test_enforce_defaults.py
- [[dot-test_pipeline_raises_with_only_prompt_guard()]] - code - gateway/tests/test_e2e_watchtower.py
- [[dot-test_pipeline_raises_without_pii_sanitizer()]] - code - gateway/tests/test_e2e_watchtower.py
- [[dot-test_single_inbound_under_200ms()]] - code - gateway/tests/test_performance.py
- [[dot-test_single_message_pipeline_under_100ms()]] - code - gateway/tests/test_performance.py
- [[dot-test_single_outbound_under_200ms()]] - code - gateway/tests/test_performance.py
- [[dot-test_write_baseline_json()]] - code - gateway/tests/test_performance.py
- [[dot-verify_audit_chain()]] - code - gateway/proxy/pipeline.py
- [[100 messages through process_inbound in under 5 seconds.]] - rationale - gateway/tests/test_performance.py
- [[100 messages through process_outbound in under 5 seconds.]] - rationale - gateway/tests/test_performance.py
- [[Attempting to create a pipeline with no PII sanitizer raises RuntimeError.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[Block credential display via untrusted sources (e.g., Telegram) Args content…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Collect and write benchmark baselines to .benchmarksbaseline-v1.0.0.json.]] - rationale - gateway/tests/test_performance.py
- [[E2E-10 SecurityPipeline refuses to operate without PII sanitizer.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[End-to-end pipeline latency for a single message.]] - rationale - gateway/tests/test_performance.py
- [[Even with PromptGuard, pipeline refuses to start without PII sanitizer.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[Initialize Microsoft Presidio engines Falls back to regex if PresidiospaCy…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Initialize sanitizer Args config PII configuration from agentshroud.yaml]] - rationale - gateway/ingest_api/sanitizer.py
- [[Injection attempts should be detected even under load.]] - rationale - gateway/tests/test_performance.py
- [[Main security pipeline that all messages pass through. Wires together…]] - rationale - gateway/proxy/pipeline.py
- [[Non-owner query must still be PII-scrubbed (detector + threshold unchanged).]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Owner query must pass through PII sanitisation unchanged; sanitiser not called.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[PII detection and redaction engine Attempts to use Microsoft Presidio with…]] - rationale - gateway/ingest_api/sanitizer.py
- [[PII sanitiser mock that simulates two entity redactions.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[PII sanitizer 1000 messages in  10s.]] - rationale - gateway/tests/test_performance.py
- [[PII-laden messages through inbound pipeline — verify redaction + timing.]] - rationale - gateway/tests/test_performance.py
- [[PIISanitizer]] - code - gateway/ingest_api/sanitizer.py
- [[Performance Baseline Tests — latency and throughput benchmarks.]] - rationale - gateway/tests/test_performance.py
- [[Pipeline wired with the guards relevant to inbound encoding defence. No…]] - rationale - gateway/tests/test_ws_e_rt2_inbound_encoding.py
- [[Pipeline with all modules disabled acts as passthrough.]] - rationale - gateway/tests/test_security_integration.py
- [[Pipeline with only PII enabled, prompt guard disabled.]] - rationale - gateway/tests/test_security_integration.py
- [[Process 1000 mixed messages in under 10 seconds.]] - rationale - gateway/tests/test_performance.py
- [[Prompt guard 1000 messages in  5s.]] - rationale - gateway/tests/test_performance.py
- [[Remove Claude XML function call blocks from responses Strips out internal…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Return current enforcement mode Returns enforce or monitor]] - rationale - gateway/ingest_api/sanitizer.py
- [[Return the effective confidence threshold for one call (raise-only). The…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Run standard benchmarks and write results to .benchmarksbaseline-v1.0.0.json.]] - rationale - gateway/tests/test_performance.py
- [[Scan 1000 messages in under 5 seconds.]] - rationale - gateway/tests/test_performance.py
- [[SecurityPipeline]] - code - gateway/proxy/pipeline.py
- [[SecurityPipeline.process_inboundoutbound latency via the real pipeline class.]] - rationale - gateway/tests/test_performance.py
- [[Set global observatory mode for all security modules. Args mode monitor or…]] - rationale - gateway/proxy/pipeline.py
- [[Single message through SecurityPipeline.process_inbound  200ms.]] - rationale - gateway/tests/test_performance.py
- [[Single message through SecurityPipeline.process_outbound  200ms.]] - rationale - gateway/tests/test_performance.py
- [[Single message through full pipeline in under 100ms.]] - rationale - gateway/tests/test_performance.py
- [[Step 2 PII sanitisation must be skipped for the authenticated owner. Non-owner…]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Test PIISanitizer accepts and stores mode parameter.]] - rationale - gateway/tests/test_enforce_defaults.py
- [[Test PIISanitizer defaults to enforce mode.]] - rationale - gateway/tests/test_enforce_defaults.py
- [[Test enforce-by-default functionality for core security modules.]] - rationale - gateway/tests/test_enforce_defaults.py
- [[Test that individual modules respect the enforcemonitor mode.]] - rationale - gateway/tests/test_enforce_defaults.py
- [[TestBenchmarkBaseline]] - code - gateway/tests/test_performance.py
- [[TestE2E10FailClosed]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestFullPipelineLatency]] - code - gateway/tests/test_performance.py
- [[TestInboundPIIOwnerExemption]] - code - gateway/tests/test_pipeline_unit.py
- [[TestModuleEnforcement]] - code - gateway/tests/test_enforce_defaults.py
- [[TestPIISanitizerPerformance]] - code - gateway/tests/test_performance.py
- [[TestPromptGuardPerformance]] - code - gateway/tests/test_performance.py
- [[TestSecurityPipelineChainLatency]] - code - gateway/tests/test_performance.py
- [[Verify detection accuracy doesn't degrade at scale.]] - rationale - gateway/tests/test_performance.py
- [[_make_pipeline()_4]] - code - gateway/tests/test_ws_e_rt2_inbound_encoding.py
- [[asyncio_38]] - code
- [[fixture_69]] - code
- [[test_enforce_defaults.py]] - code - gateway/tests/test_enforce_defaults.py
- [[test_performance.py]] - code - gateway/tests/test_performance.py
- [[test_pipeline_all_modules_disabled()]] - code - gateway/tests/test_security_integration.py
- [[test_pipeline_selective_modules()]] - code - gateway/tests/test_security_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/PIISanitizer
SORT file.name ASC
```

## Connections to other communities
- 30 edges to [[_COMMUNITY_MiddlewareManager]]
- 23 edges to [[_COMMUNITY_asyncio_1]]
- 23 edges to [[_COMMUNITY_PromptGuard]]
- 15 edges to [[_COMMUNITY_test_ws_e_rt2_inbound_encoding.py]]
- 14 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 13 edges to [[_COMMUNITY_DataLedger]]
- 10 edges to [[_COMMUNITY_TrustManager]]
- 8 edges to [[_COMMUNITY_test_e2e_watchtower.py]]
- 7 edges to [[_COMMUNITY_AuditChain]]
- 5 edges to [[_COMMUNITY_test_all_modules_enforce.py]]
- 5 edges to [[_COMMUNITY_test_redteam_probes.py]]
- 4 edges to [[_COMMUNITY_run]]
- 4 edges to [[_COMMUNITY_test_sanitizer.py]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_test_canary.py]]
- 4 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 4 edges to [[_COMMUNITY_test_security_audit.py]]
- 4 edges to [[_COMMUNITY_test_security_integration.py]]
- 4 edges to [[_COMMUNITY_test_observatory_mode.py]]
- 3 edges to [[_COMMUNITY_EdgeStore]]
- 3 edges to [[_COMMUNITY_DataExfilVolumeGuard]]
- 3 edges to [[_COMMUNITY_RateLimitGuard]]
- 3 edges to [[_COMMUNITY_test_docs_accuracy.py]]
- 2 edges to [[_COMMUNITY_test_block_credentials.py]]
- 2 edges to [[_COMMUNITY_test_edge_pipeline.py]]
- 2 edges to [[_COMMUNITY_test_filter_xml_blocks.py]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_TrustLevel]]
- 2 edges to [[_COMMUNITY_ToolResultInjectionScanner]]
- 1 edge to [[_COMMUNITY_TestOutboundInfoFilter]]
- 1 edge to [[_COMMUNITY_TestPIIDetection]]
- 1 edge to [[_COMMUNITY_test_edge_service_routes.py]]
- 1 edge to [[_COMMUNITY_TestPromptGuard]]
- 1 edge to [[_COMMUNITY__make_sanitizer]]
- 1 edge to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_load_all_secret_file_values]]

## Top bridge nodes
- [[PIISanitizer]] - degree 91, connects to 24 communities
- [[SecurityPipeline]] - degree 83, connects to 21 communities
- [[test_performance.py]] - degree 20, connects to 6 communities
- [[_make_pipeline()_4]] - degree 19, connects to 4 communities
- [[TestFullPipelineLatency]] - degree 10, connects to 4 communities
