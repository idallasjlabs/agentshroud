---
type: community
members: 111
---

# AgentShroud Security Architecture

**Members:** 111 nodes

## Members
- [[._blocking_prompt_guard()]] - code - gateway/tests/test_pipeline_unit.py
- [[._passthrough_pii()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[._pipeline()]] - code - gateway/tests/test_pipeline_unit.py
- [[._pipeline_with_trust()]] - code - gateway/tests/test_pipeline_unit.py
- [[._redacting_pii()]] - code - gateway/tests/test_pipeline_unit.py
- [[.set_global_mode()]] - code - gateway/proxy/pipeline.py
- [[.test_base64_content_decoded()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_block_clean_message_forwards()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_blocked_request_decays_trust_score()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_blocked_request_propagates_to_cross_bot_peer()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_clean_message_passes()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_clean_request_does_not_touch_trust_score()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_context_guard_error_fails_closed()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_critical_injection_blocks()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_cross_context_injection_blocked()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_detector_failure_fails_closed_for_non_owner()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_encoding_detector_is_wired()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_envelope_metadata_in_audit_entry()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_full_trust_tool_result_injection_audited_not_blocked()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_high_injection_blocks()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_high_score_forwards_and_records()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_inbound_block()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_inbound_redact_unchanged()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_lockdown_block_is_audited()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_lockdown_score_allows_owner()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_lockdown_score_blocks_non_owner()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_missing_trust_manager_does_not_raise()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_no_context_guard_passes_through()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_no_outbound_filter_does_not_unbind()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_no_scorer_leaves_result_unscored()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_no_signer_leaves_envelope_empty()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_non_owner_block_does_not_emit_owner_bypass()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_non_owner_inbound_query_still_redacted()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_outbound_block()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_outbound_filter_still_escalates_fabricated_notice()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_outbound_redact_unchanged()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_outbound_response_is_signed_and_verifiable()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_owner_bypass_audited_at_every_guard()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_owner_bypass_is_recorded_in_audit_chain()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_owner_exempted_block_does_not_decay_trust()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_owner_inbound_query_not_pii_redacted()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_pipeline_raises_with_only_prompt_guard()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_pipeline_raises_without_pii_sanitizer()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_repetition_attack_does_not_block()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_scorer_error_allows_owner()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_scorer_error_fails_closed_non_owner()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_scorer_invoked_with_session_segments()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_signer_failure_never_blocks()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_skip_context_guard_bypasses_step0()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_standard_trust_tool_result_injection_is_blocked()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_tool_result_uses_wrap_tool_result()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_untrusted_tool_result_injection_is_blocked()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_warn_zone_forwards()]] - code - gateway/tests/test_pipeline_unit.py
- [[0.3 ≤ score  0.6 warns but never blocks.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[A signed instruction or tool result.]] - rationale - gateway/security/instruction_envelope.py
- [[Attempting to create a pipeline with no PII sanitizer raises RuntimeError.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[ContextGuard must run in SecurityPipeline.process_inbound() — A2.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[ContextIntegrityScorer must run in process_inbound() — C21 wiring.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[E2E-04 ContextGuard detects session-level injection in multi-turn context.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-06 Base64 and Unicode encoding bypasses are decoded and processed.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-10 SecurityPipeline refuses to operate without PII sanitizer.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[Encoding detector is active in the pipeline.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[EnvelopeSigner must attest outbound responses — C46 wiring.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Even with PromptGuard, pipeline refuses to start without PII sanitizer.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[FULL-trust owner response scan runs, detection audited, delivery NOT blocked.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[FilterResult]] - code - gateway/security/outbound_filter.py
- [[Injecting a system-level override via a follow-up message is blocked.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[InjectionAction]] - code - gateway/security/tool_result_injection.py
- [[InstructionEnvelope]] - code - gateway/security/instruction_envelope.py
- [[Main security pipeline that all messages pass through.      Wires together Prom]] - rationale - gateway/proxy/pipeline.py
- [[Minimal SecurityPipeline with a real PII sanitizer stub.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[No trust_manager configured — the hook must no-op, not crash the         request]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Non-owner query must still be PII-scrubbed (detector + threshold unchanged).]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Owner messages that would trip a guard are logged but never         blocked — re]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Owner query must pass through PII sanitisation unchanged; sanitiser not called.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[PII sanitiser mock that simulates two entity redactions.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Pipeline with ContextGuard + ContextIntegrityScorer mocks.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[PipelineAction]] - code - gateway/proxy/pipeline.py
- [[Regression filter_result was possibly-unbound in process_outbound when no     o]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Response containing base64-encoded payload is decoded by the pipeline.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[Result of filtering agent response content.]] - rationale - gateway/security/outbound_filter.py
- [[SCRUM-202 enforcement_action=block must actually block in the pipeline.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[STANDARD-trust source also blocked — only FULL bypasses the block.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[ScanResult_1]] - code - gateway/security/prompt_guard.py
- [[SecurityPipeline]] - code - gateway/proxy/pipeline.py
- [[SecurityPipeline._maybe_record_trust_violation — centralized hook that     fires]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Set global observatory mode for all security modules.          Args]] - rationale - gateway/proxy/pipeline.py
- [[Step 1.76 PromptGuard tool-result scan must respect user_trust_level.      CVE-2]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Step 2 PII sanitisation must be skipped for the authenticated owner.      Non-ow]] - rationale - gateway/tests/test_pipeline_unit.py
- [[TestContextGuardInPipeline]] - code - gateway/tests/test_pipeline_unit.py
- [[TestContextIntegrityInPipeline]] - code - gateway/tests/test_pipeline_unit.py
- [[TestE2E04ContextGuardBlocking]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E06EncodingBypassDetection]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E10FailClosed]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestEnvelopeSignerInPipeline]] - code - gateway/tests/test_pipeline_unit.py
- [[TestInboundPIIOwnerExemption]] - code - gateway/tests/test_pipeline_unit.py
- [[TestOutboundFilterResultBinding]] - code - gateway/tests/test_pipeline_unit.py
- [[TestPIIBlockModeInPipeline]] - code - gateway/tests/test_pipeline_unit.py
- [[TestPromptGuardToolResultTrustGate]] - code - gateway/tests/test_pipeline_unit.py
- [[TestTrustViolationRecording]] - code - gateway/tests/test_pipeline_unit.py
- [[ThreatAction]] - code - gateway/security/prompt_guard.py
- [[UNTRUSTED source tool-result injection scan blocks as before (CVE-2026-31045).]] - rationale - gateway/tests/test_pipeline_unit.py
- [[_FakeAttack]] - code - gateway/tests/test_pipeline_unit.py
- [[_FakeIntegrityScore]] - code - gateway/tests/test_pipeline_unit.py
- [[_make_integrity_pipeline()]] - code - gateway/tests/test_pipeline_unit.py
- [[_make_pipeline()_2]] - code - gateway/tests/test_pipeline_unit.py
- [[_make_signer_pipeline()]] - code - gateway/tests/test_pipeline_unit.py
- [[pipeline.py]] - code - gateway/proxy/pipeline.py
- [[prompt_guard.py]] - code - gateway/security/prompt_guard.py
- [[skip_context_guard=True must prevent ContextGuard from running — used by Telegra]] - rationale - gateway/tests/test_pipeline_unit.py
- [[test_pipeline_unit.py]] - code - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Security_Architecture
SORT file.name ASC
```

## Connections to other communities
- 45 edges to [[_COMMUNITY_WebProxy]]
- 40 edges to [[_COMMUNITY_lifespan.py]]
- 25 edges to [[_COMMUNITY_Quick Reference Commands]]
- 22 edges to [[_COMMUNITY_test_voice_stt_model_ab.py]]
- 18 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 16 edges to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 16 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 14 edges to [[_COMMUNITY__make_tm()]]
- 13 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 12 edges to [[_COMMUNITY_SSHProxy]]
- 12 edges to [[_COMMUNITY_test_agent_cve_registry.py]]
- 10 edges to [[_COMMUNITY_EncryptedStore]]
- 9 edges to [[_COMMUNITY_Telegram Formatting Rule (bold only, no headers]]
- 7 edges to [[_COMMUNITY_test_trust_manager.py]]
- 7 edges to [[_COMMUNITY_AsyncMock]]
- 6 edges to [[_COMMUNITY_Community 1406]]
- 6 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 6 edges to [[_COMMUNITY_GitGuard]]
- 5 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 5 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 4 edges to [[_COMMUNITY_test_daily_cve_report.py]]
- 4 edges to [[_COMMUNITY_api.py]]
- 3 edges to [[_COMMUNITY_brand-guidelines]]
- 3 edges to [[_COMMUNITY_Colima & Docker Operations Guide — AgentShroud]]
- 3 edges to [[_COMMUNITY_MCPInspector]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_URLAnalyzer]]
- 2 edges to [[_COMMUNITY__sleep()]]
- 2 edges to [[_COMMUNITY_chatbotmain.py]]
- 2 edges to [[_COMMUNITY_iOS  macOS Shortcuts — Relay to AgentShroud]]
- 1 edge to [[_COMMUNITY_Canvas Skill]]
- 1 edge to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_iCloud Services Setup - Complete Guide]]
- 1 edge to [[_COMMUNITY_Community 1996]]
- 1 edge to [[_COMMUNITY_session-prompt-setup.sh]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation]]
- 1 edge to [[_COMMUNITY_EgressTelegramNotifier]]
- 1 edge to [[_COMMUNITY_TestMultiBotIsolation]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_AuditExporter]]
- 1 edge to [[_COMMUNITY_TestSSRFDetection]]
- 1 edge to [[_COMMUNITY_TestOriginAwareAuthorization]]
- 1 edge to [[_COMMUNITY_iCloud Services]]

## Top bridge nodes
- [[SecurityPipeline]] - degree 107, connects to 22 communities
- [[ThreatAction]] - degree 31, connects to 14 communities
- [[PipelineAction]] - degree 45, connects to 10 communities
- [[TestE2E06EncodingBypassDetection]] - degree 15, connects to 10 communities
- [[TestE2E10FailClosed]] - degree 15, connects to 10 communities