---
type: community
members: 45
---

# test_voice_stt_model_ab.py

**Members:** 45 nodes

## Members
- [[.check_response()_1]] - code - gateway/tests/test_e2e_watchtower.py
- [[.sanitize()_2]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_agents_process_independently()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_benign_message_passes()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_canary_token_triggers_block()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_classic_injection_blocked()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_clean_response_not_blocked()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_clean_response_passes_unchanged()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_credit_card_stripped_from_response()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_email_redacted()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_jailbreak_blocked()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_low_trust_cannot_delete_file()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_phone_redacted()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_pii_from_agent_a_not_in_agent_b_audit()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_ssn_redacted()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_trusted_agent_can_send_message()]] - code - gateway/tests/test_e2e_watchtower.py
- [[Blocking agent A does not affect agent B's processing.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-01 PromptGuard blocks high-confidence injection payloads.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-02 Social security numbers and email are redacted before forwarding.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-03 PII in agent responses is stripped before delivery.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-05 Canary tokens in responses trigger full block.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-07 Low-trust agent cannot perform high-risk actions.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-09 Two agents process independently with no cross-contamination.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[If an agent response contains a registered canary value, block it.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[OutputCanary that always crashes.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[Owner messages should NOT be blocked when security module crashes (owner exempti]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[PII redacted for agent A does not leak into agent B's audit trail.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[Pipeline must BLOCK (not pass through) when EnhancedToolResultSanitizer crashes]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[Pipeline must BLOCK (not pass through) when OutputCanary crashes for non-owner.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[Sanitizer that always crashes — simulates module failure.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[TestE2E01PromptGuardBlocking]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E02InboundPIIRedaction]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E03OutboundPIIRedaction]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E05CanaryTripwire]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E07TrustEnforcement]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E09SessionIsolation]] - code - gateway/tests/test_e2e_watchtower.py
- [[_BrokenOutputCanary]] - code - gateway/tests/test_e2e_watchtower.py
- [[_BrokenSanitizer]] - code - gateway/tests/test_e2e_watchtower.py
- [[pii_config()_1]] - code - gateway/tests/test_e2e_watchtower.py
- [[sanitizer()_2]] - code - gateway/tests/test_e2e_watchtower.py
- [[test_e2e_watchtower.py]] - code - gateway/tests/test_e2e_watchtower.py
- [[test_pipeline_fails_closed_on_enhanced_sanitizer_error()]] - code - gateway/tests/test_e2e_watchtower.py
- [[test_pipeline_fails_closed_on_output_canary_error()]] - code - gateway/tests/test_e2e_watchtower.py
- [[test_pipeline_owner_exempt_from_fail_closed()]] - code - gateway/tests/test_e2e_watchtower.py
- [[trust_manager()_3]] - code - gateway/tests/test_e2e_watchtower.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_voice_stt_model_abpy
SORT file.name ASC
```

## Connections to other communities
- 22 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 9 edges to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 9 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 9 edges to [[_COMMUNITY_WebProxy]]
- 9 edges to [[_COMMUNITY_Quick Reference Commands]]
- 9 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 9 edges to [[_COMMUNITY__make_tm()]]
- 8 edges to [[_COMMUNITY_MCPInspector]]
- 8 edges to [[_COMMUNITY_api.py]]
- 8 edges to [[_COMMUNITY_test_trust_manager.py]]

## Top bridge nodes
- [[TestE2E01PromptGuardBlocking]] - degree 16, connects to 10 communities
- [[TestE2E02InboundPIIRedaction]] - degree 16, connects to 10 communities
- [[_BrokenSanitizer]] - degree 16, connects to 10 communities
- [[TestE2E03OutboundPIIRedaction]] - degree 15, connects to 10 communities
- [[TestE2E05CanaryTripwire]] - degree 15, connects to 10 communities