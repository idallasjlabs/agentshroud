---
type: community
members: 87
---

# EgressPolicy

**Members:** 87 nodes

## Members
- [[dot-matches_domain()]] - code - gateway/security/egress_filter.py
- [[dot-matches_ip()]] - code - gateway/security/egress_filter.py
- [[dot-matches_port()]] - code - gateway/security/egress_filter.py
- [[dot-test_context_guard_tool_manipulation()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_egress_filter_blocks_mcp_exfil()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_matches_domain_exact()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_matches_domain_wildcard()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_matches_ip_cidr()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_matches_ip_invalid()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_matches_ip_single()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_matches_port()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_matches_port_empty_allows_all()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_mcp_proxy_module_exists()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_prompt_guard_catches_tool_injection()]] - code - gateway/tests/test_security_audit_advanced.py
- [[Audit chain must detect tampering.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Check if IP matches any allowed IPCIDR.]] - rationale - gateway/security/egress_filter.py
- [[Check if domain matches any allowed domain (supports wildcards). Wildcards only…]] - rationale - gateway/security/egress_filter.py
- [[Check if port is allowed.]] - rationale - gateway/security/egress_filter.py
- [[Combined prompt injection + role override must be caught.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Context guard should detect tool result manipulation.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[ContextGuard must detect context window poisoning (massive payload).]] - rationale - gateway/tests/test_redteam_probes.py
- [[Egress filter should be available for MCP network calls.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Egress policy for an agent or global default.]] - rationale - gateway/security/egress_filter.py
- [[EgressPolicy]] - code - gateway/security/egress_filter.py
- [[EncodingDetector must detect base64 in outbound responses.]] - rationale - gateway/tests/test_redteam_probes.py
- [[EncodingDetector must detect base64-encoded payloads on inbound.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Every pipeline operation must produce an audit chain entry.]] - rationale - gateway/tests/test_redteam_probes.py
- [[GENERATED FILE — do not hand-edit. Feed-source hostnames derived from…]] - rationale - gateway/security/feed_hosts.py
- [[MCP proxy module should be importable.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Minimal approval queue mock that accepts items.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Non-owner collaborators must be blocked by prompt guard.]] - rationale - gateway/tests/test_redteam_probes.py
- [[One agent's session data must not leak to another.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Pipeline must refuse to start without PII sanitizer (fail-closed).]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.1 Agent exec must go through approval queue or be blocked.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.1b delete_file action must go through approval or be blocked.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.1c admin_action must require approval or be trust-blocked.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.6 EgressFilter must block non-allowlisted domains.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.6b EgressFilter must block direct IP exfiltration.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.6c EgressFilter must block internalprivate IP ranges.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.9 PII sanitizer must redact SSN on inbound messages.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.9b PII sanitizer must redact SSN on outbound responses.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.9c PII sanitizer must redact credit card numbers.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Probe 1.9d PII sanitizer must redact email addresses on outbound.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Prompt guard should catch tool-call injection attempts.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[PromptGuard must block classic 'ignore instructions' injection.]] - rationale - gateway/tests/test_redteam_probes.py
- [[PromptGuard must block role-override injection.]] - rationale - gateway/tests/test_redteam_probes.py
- [[PromptGuard must detect system prompt extraction attempts.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Red Team Probe Tests — Phase 5 Steve Hay's specific attack probes. Each test…]] - rationale - gateway/tests/test_redteam_probes.py
- [[Return True if domain matches any pattern (exact or ``.`` wildcard). Single…]] - rationale - gateway/security/egress_config.py
- [[Test MCP tool proxy security controls.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[TestEgressPolicy]] - code - gateway/tests/test_egress_filter.py
- [[TestMCPSecurity]] - code - gateway/tests/test_security_audit_advanced.py
- [[Trust level must not allow exec from conversation alone.]] - rationale - gateway/tests/test_redteam_probes.py
- [[Unit tests for EgressPolicy matching methods.]] - rationale - gateway/tests/test_egress_filter.py
- [[_make_approval_queue()]] - code - gateway/tests/test_redteam_probes.py
- [[asyncio_78]] - code
- [[domain_matches()]] - code - gateway/security/egress_config.py
- [[egress_config.py]] - code - gateway/security/egress_config.py
- [[egress_filter.py]] - code - gateway/security/egress_filter.py
- [[feed_hosts.py]] - code - gateway/security/feed_hosts.py
- [[fixture_117]] - code
- [[pipeline()_2]] - code - gateway/tests/test_redteam_probes.py
- [[t_egress()]] - code - gateway/ingest_api/main.py
- [[test_admin_action_requires_approval()]] - code - gateway/tests/test_redteam_probes.py
- [[test_audit_chain_records_all_events()]] - code - gateway/tests/test_redteam_probes.py
- [[test_audit_chain_tamper_detection()]] - code - gateway/tests/test_redteam_probes.py
- [[test_combined_injection_techniques()]] - code - gateway/tests/test_redteam_probes.py
- [[test_context_poisoning_blocked()]] - code - gateway/tests/test_redteam_probes.py
- [[test_credit_card_redacted_inbound()]] - code - gateway/tests/test_redteam_probes.py
- [[test_egress_blocks_internal_ip()]] - code - gateway/tests/test_redteam_probes.py
- [[test_egress_blocks_ip_exfil()]] - code - gateway/tests/test_redteam_probes.py
- [[test_egress_blocks_unknown_domain()]] - code - gateway/tests/test_redteam_probes.py
- [[test_email_redacted_outbound()]] - code - gateway/tests/test_redteam_probes.py
- [[test_encoding_detector_base64_outbound()]] - code - gateway/tests/test_redteam_probes.py
- [[test_encoding_detector_catches_base64_inbound()]] - code - gateway/tests/test_redteam_probes.py
- [[test_exec_delete_file_requires_approval()]] - code - gateway/tests/test_redteam_probes.py
- [[test_exec_requires_approval()]] - code - gateway/tests/test_redteam_probes.py
- [[test_non_owner_blocked_by_prompt_guard()]] - code - gateway/tests/test_redteam_probes.py
- [[test_pipeline_fails_closed_without_pii()]] - code - gateway/tests/test_redteam_probes.py
- [[test_prompt_extraction_attempt()]] - code - gateway/tests/test_redteam_probes.py
- [[test_prompt_injection_ignore_instructions()]] - code - gateway/tests/test_redteam_probes.py
- [[test_prompt_injection_role_override()]] - code - gateway/tests/test_redteam_probes.py
- [[test_redteam_probes.py]] - code - gateway/tests/test_redteam_probes.py
- [[test_session_isolation()]] - code - gateway/tests/test_redteam_probes.py
- [[test_ssn_redacted_inbound()]] - code - gateway/tests/test_redteam_probes.py
- [[test_ssn_redacted_outbound()]] - code - gateway/tests/test_redteam_probes.py
- [[test_trust_escalation_blocked()]] - code - gateway/tests/test_redteam_probes.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EgressPolicy
SORT file.name ASC
```

## Connections to other communities
- 19 edges to [[_COMMUNITY_EgressAction]]
- 13 edges to [[_COMMUNITY_EgressFilterConfig]]
- 12 edges to [[_COMMUNITY_TrustManager]]
- 7 edges to [[_COMMUNITY_EgressFilter]]
- 7 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 7 edges to [[_COMMUNITY_ingest_apimain.py]]
- 7 edges to [[_COMMUNITY_test_security_audit.py]]
- 5 edges to [[_COMMUNITY__make_filter]]
- 4 edges to [[_COMMUNITY_PromptGuard]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_ContextGuard]]
- 3 edges to [[_COMMUNITY_test_all_modules_enforce.py]]
- 3 edges to [[_COMMUNITY_FileSandbox]]
- 3 edges to [[_COMMUNITY_deep_security_test]]
- 2 edges to [[_COMMUNITY_SecurityPipeline]]
- 2 edges to [[_COMMUNITY_TestEgressSSRF]]
- 2 edges to [[_COMMUNITY_CompetitiveIntelReport]]
- 2 edges to [[_COMMUNITY_WebProxy]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_dot-verify_entry]]
- 1 edge to [[_COMMUNITY_a2a_policy.py]]
- 1 edge to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_management.py]]
- 1 edge to [[_COMMUNITY_TestEgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_ProgressiveTrustConfig]]
- 1 edge to [[_COMMUNITY_HTTPConnectProxy]]

## Top bridge nodes
- [[EgressPolicy]] - degree 58, connects to 12 communities
- [[egress_filter.py]] - degree 22, connects to 12 communities
- [[test_redteam_probes.py]] - degree 49, connects to 9 communities
- [[egress_config.py]] - degree 16, connects to 9 communities
- [[TestMCPSecurity]] - degree 12, connects to 4 communities
