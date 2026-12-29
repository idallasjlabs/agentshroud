---
type: community
members: 92
---

# ._run_and_read()

**Members:** 92 nodes

## Members
- [[.__init__()_16]] - code - gateway/inbound_edge/facades.py
- [[.__init__()_17]] - code - gateway/inbound_edge/facades.py
- [[.__init__()_18]] - code - gateway/inbound_edge/facades.py
- [[.__init__()_19]] - code - gateway/inbound_edge/facades.py
- [[.__init__()_99]] - code - gateway/security/instruction_envelope.py
- [[._age_hours()]] - code - gateway/inbound_edge/facades.py
- [[._compute_signature()]] - code - gateway/security/instruction_envelope.py
- [[._parse()]] - code - gateway/inbound_edge/facades.py
- [[.close()_2]] - code - gateway/inbound_edge/service.py
- [[.profiles()]] - code - gateway/inbound_edge/service.py
- [[.run()_1]] - code - gateway/inbound_edge/facades.py
- [[.run()_2]] - code - gateway/inbound_edge/facades.py
- [[.run()_3]] - code - gateway/inbound_edge/facades.py
- [[.service_token_ok()]] - code - gateway/inbound_edge/service.py
- [[.sign()]] - code - gateway/security/instruction_envelope.py
- [[.test_different_keys_fail_verification()]] - code - gateway/tests/test_instruction_envelope.py
- [[.test_different_signers_same_key_verify()]] - code - gateway/tests/test_instruction_envelope.py
- [[.test_envelope_wraps_system_prompt()]] - code - gateway/tests/test_instruction_envelope.py
- [[.test_envelope_wraps_tool_result()]] - code - gateway/tests/test_instruction_envelope.py
- [[.test_sign_and_verify_roundtrip()]] - code - gateway/tests/test_instruction_envelope.py
- [[.test_tampered_content_fails()]] - code - gateway/tests/test_instruction_envelope.py
- [[.test_tampered_signature_fails()]] - code - gateway/tests/test_instruction_envelope.py
- [[.verify()]] - code - gateway/security/instruction_envelope.py
- [[.wrap_system_prompt()]] - code - gateway/security/instruction_envelope.py
- [[.wrap_tool_result()]] - code - gateway/security/instruction_envelope.py
- [[AES-256 key for sealing client secrets, derived from the gateway-only signing ke]] - rationale - gateway/inbound_edge/oauth_service.py
- [[Any_13]] - code - gateway/inbound_edge/service.py
- [[AsyncClient]] - code - gateway/inbound_edge/facades.py
- [[Convenience sign a system prompt as issuer='system'.]] - rationale - gateway/security/instruction_envelope.py
- [[Convenience sign a tool result as issuer='tooltool_name'.]] - rationale - gateway/security/instruction_envelope.py
- [[EdgeService]] - code - gateway/inbound_edge/service.py
- [[EdgeStore_3]] - code - gateway/inbound_edge/service.py
- [[End-to-end through the real wiring with the default URL, lab_search must not]] - rationale - gateway/tests/test_edge_facades.py
- [[EnvelopeSigner]] - code - gateway/inbound_edge/facades.py
- [[EnvelopeSigner_1]] - code - gateway/security/instruction_envelope.py
- [[Envelopes signed with one key should not verify with a different key.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[HermesDelegate]] - code - gateway/inbound_edge/facades.py
- [[LabSearch]] - code - gateway/inbound_edge/facades.py
- [[Modifying content after signing should fail verification.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[Modifying the signature directly should fail verification.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[PkeStatus]] - code - gateway/inbound_edge/facades.py
- [[Proxy for lab_search's call to SearXNG.      The egress proxy controls internet]] - rationale - gateway/inbound_edge/service.py
- [[Return True if the envelope's signature is valid.]] - rationale - gateway/security/instruction_envelope.py
- [[Return ``(content, source)`` if ``wrapped`` is intact and correctly signed.]] - rationale - gateway/security/instruction_envelope.py
- [[Return ``content`` wrapped and signed as untrusted third-party input.]] - rationale - gateway/security/instruction_envelope.py
- [[Return a signed envelope for content.]] - rationale - gateway/security/instruction_envelope.py
- [[Signs and verifies InstructionEnvelopes.      Usage          signer = Envelope]] - rationale - gateway/security/instruction_envelope.py
- [[Stable per-install canary values, created once and kept in the edge store.]] - rationale - gateway/inbound_edge/service.py
- [[TestEnvelopeSigner]] - code - gateway/tests/test_instruction_envelope.py
- [[The Obsidian base URL if it names a local service, else ``None`` (tools hidden).]] - rationale - gateway/inbound_edge/service.py
- [[The signed descriptor says freshness per feed — a stale feed (e.g. a     GitHu]] - rationale - gateway/tests/test_edge_facades.py
- [[The validated vendor profiles the pipeline enforces (read by the Command Center)]] - rationale - gateway/inbound_edge/service.py
- [[Today' for vault_tasks in the owner's timezone (GATEWAY_TZ).]] - rationale - gateway/inbound_edge/service.py
- [[Two signers sharing the same key can cross-verify envelopes.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[VendorProfile_3]] - code - gateway/inbound_edge/service.py
- [[Whole secret file (PEM is multi-line; gateway.utils.secrets keeps only the last]] - rationale - gateway/inbound_edge/service.py
- [[_defang()]] - code - gateway/security/instruction_envelope.py
- [[_id()]] - code - gateway/tests/test_untrusted_envelope.py
- [[_obsidian_today()]] - code - gateway/inbound_edge/service.py
- [[_obsidian_url()]] - code - gateway/inbound_edge/service.py
- [[_read_secret_blob()]] - code - gateway/inbound_edge/service.py
- [[_searxng_proxy()]] - code - gateway/inbound_edge/service.py
- [[_telegram_send()_2]] - code - gateway/inbound_edge/service.py
- [[build_edge_service()]] - code - gateway/inbound_edge/service.py
- [[date]] - code - gateway/inbound_edge/facades.py
- [[datetime_1]] - code - gateway/inbound_edge/facades.py
- [[derive_seal_key()]] - code - gateway/inbound_edge/oauth_service.py
- [[instruction_envelope.py]] - code - gateway/security/instruction_envelope.py
- [[service.py]] - code - gateway/inbound_edge/service.py
- [[sign() + verify() should return True for unmodified content.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[signer()]] - code - gateway/tests/test_instruction_envelope.py
- [[store_canaries()]] - code - gateway/inbound_edge/service.py
- [[test_delegate_wraps_task_as_untrusted_and_targets_restricted_profile()]] - code - gateway/tests/test_edge_facades.py
- [[test_edge_facades.py]] - code - gateway/tests/test_edge_facades.py
- [[test_embedded_delimiters_are_neutralised()]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_instruction_envelope.py]] - code - gateway/tests/test_instruction_envelope.py
- [[test_lab_search_queries_fixed_endpoint_and_trims()]] - code - gateway/tests/test_edge_facades.py
- [[test_lab_search_reaches_internal_searxng_without_the_connect_only_proxy()]] - code - gateway/tests/test_edge_facades.py
- [[test_pke_status_freshness_is_none_without_dated_episodes()]] - code - gateway/tests/test_edge_facades.py
- [[test_pke_status_reports_broken_feed_without_raising()]] - code - gateway/tests/test_edge_facades.py
- [[test_pke_status_reports_freshness_the_descriptor_promises()]] - code - gateway/tests/test_edge_facades.py
- [[test_pke_status_summary_and_per_feed()]] - code - gateway/tests/test_edge_facades.py
- [[test_searxng_proxy_direct_only_for_internal_container_names()]] - code - gateway/tests/test_edge_facades.py
- [[test_shellish_input_never_executes()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_signature_verifies_and_detects_tampering()]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_source_is_sanitised()]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_untrusted_envelope.py]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_wrapped_content_is_delimited_and_labelled()]] - code - gateway/tests/test_untrusted_envelope.py
- [[unwrap_untrusted()]] - code - gateway/security/instruction_envelope.py
- [[wrap_system_prompt() sets issuer='system' and passes verification.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[wrap_tool_result() sets issuer='toolname' and passes verification.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[wrap_untrusted()]] - code - gateway/security/instruction_envelope.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_run_and_read
SORT file.name ASC
```

## Connections to other communities
- 27 edges to [[_COMMUNITY__t()]]
- 22 edges to [[_COMMUNITY_test_a2a_policy.py]]
- 21 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 9 edges to [[_COMMUNITY_MCPInspector]]
- 9 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 8 edges to [[_COMMUNITY_SessionManager]]
- 7 edges to [[_COMMUNITY_A2APolicyEngine]]
- 5 edges to [[_COMMUNITY_Quick Reference Commands]]
- 5 edges to [[_COMMUNITY_test_trust_manager.py]]
- 5 edges to [[_COMMUNITY_AgentShroud Docker Configuration]]
- 5 edges to [[_COMMUNITY_Browser — Secure Browser Automation]]
- 4 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY_TestProcScans]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_AgentShroud™ CVE Mitigation Matrix]]
- 2 edges to [[_COMMUNITY_test_mfa_guard.py]]
- 1 edge to [[_COMMUNITY_PrivacyPolicyEnforcer]]
- 1 edge to [[_COMMUNITY_Community 2909]]

## Top bridge nodes
- [[build_edge_service()]] - degree 32, connects to 13 communities
- [[EdgeService]] - degree 34, connects to 11 communities
- [[EnvelopeSigner_1]] - degree 69, connects to 8 communities
- [[EdgeStore_3]] - degree 18, connects to 8 communities
- [[VendorProfile_3]] - degree 17, connects to 8 communities