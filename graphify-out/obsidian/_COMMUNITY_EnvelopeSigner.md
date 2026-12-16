---
type: community
members: 60
---

# EnvelopeSigner

**Members:** 60 nodes

## Members
- [[dot-__init__()_29]] - code - gateway/inbound_edge/facades.py
- [[dot-__init__()_30]] - code - gateway/inbound_edge/facades.py
- [[dot-__init__()_31]] - code - gateway/security/instruction_envelope.py
- [[dot-_compute_signature()]] - code - gateway/security/instruction_envelope.py
- [[dot-run()]] - code - gateway/inbound_edge/facades.py
- [[dot-sign()]] - code - gateway/security/instruction_envelope.py
- [[dot-test_different_keys_fail_verification()]] - code - gateway/tests/test_instruction_envelope.py
- [[dot-test_different_signers_same_key_verify()]] - code - gateway/tests/test_instruction_envelope.py
- [[dot-test_envelope_metadata_in_audit_entry()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_envelope_wraps_system_prompt()]] - code - gateway/tests/test_instruction_envelope.py
- [[dot-test_envelope_wraps_tool_result()]] - code - gateway/tests/test_instruction_envelope.py
- [[dot-test_outbound_response_is_signed_and_verifiable()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_sign_and_verify_roundtrip()]] - code - gateway/tests/test_instruction_envelope.py
- [[dot-test_signer_failure_never_blocks()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_tampered_content_fails()]] - code - gateway/tests/test_instruction_envelope.py
- [[dot-test_tampered_signature_fails()]] - code - gateway/tests/test_instruction_envelope.py
- [[dot-test_tool_result_uses_wrap_tool_result()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-verify()]] - code - gateway/security/instruction_envelope.py
- [[dot-wrap_system_prompt()]] - code - gateway/security/instruction_envelope.py
- [[dot-wrap_tool_result()]] - code - gateway/security/instruction_envelope.py
- [[A signed instruction or tool result.]] - rationale - gateway/security/instruction_envelope.py
- [[Convenience sign a system prompt as issuer='system'.]] - rationale - gateway/security/instruction_envelope.py
- [[Convenience sign a tool result as issuer='tooltool_name'.]] - rationale - gateway/security/instruction_envelope.py
- [[EnvelopeSigner]] - code - gateway/security/instruction_envelope.py
- [[EnvelopeSigner must attest outbound responses — C46 wiring.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Envelopes signed with one key should not verify with a different key.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[HermesDelegate]] - code - gateway/inbound_edge/facades.py
- [[InstructionEnvelope]] - code - gateway/security/instruction_envelope.py
- [[Modifying content after signing should fail verification.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[Modifying the signature directly should fail verification.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[Return True if the envelope's signature is valid.]] - rationale - gateway/security/instruction_envelope.py
- [[Return ``(content, source)`` if ``wrapped`` is intact and correctly signed.]] - rationale - gateway/security/instruction_envelope.py
- [[Return ``content`` wrapped and signed as untrusted third-party input.]] - rationale - gateway/security/instruction_envelope.py
- [[Return a signed envelope for content.]] - rationale - gateway/security/instruction_envelope.py
- [[Signed Instruction Envelopes — C46 Wraps instructions and tool results in HMAC-…]] - rationale - gateway/security/instruction_envelope.py
- [[Signs and verifies InstructionEnvelopes. Usage signer = EnvelopeSigner() env…]] - rationale - gateway/security/instruction_envelope.py
- [[TestEnvelopeSigner]] - code - gateway/tests/test_instruction_envelope.py
- [[TestEnvelopeSignerInPipeline]] - code - gateway/tests/test_pipeline_unit.py
- [[Tests for EnvelopeSigner (C46 — Signed Instruction Envelopes).]] - rationale - gateway/tests/test_instruction_envelope.py
- [[Two signers sharing the same key can cross-verify envelopes.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[_defang()]] - code - gateway/security/instruction_envelope.py
- [[_id()]] - code - gateway/tests/test_untrusted_envelope.py
- [[_make_signer_pipeline()]] - code - gateway/tests/test_pipeline_unit.py
- [[date]] - code
- [[fixture_18]] - code
- [[handler()]] - code - gateway/tests/test_edge_facades.py
- [[instruction_envelope.py]] - code - gateway/security/instruction_envelope.py
- [[sign() + verify() should return True for unmodified content.]] - rationale - gateway/tests/test_instruction_envelope.py
- [[signer()]] - code - gateway/tests/test_instruction_envelope.py
- [[test_delegate_wraps_task_as_untrusted_and_targets_restricted_profile()]] - code - gateway/tests/test_edge_facades.py
- [[test_embedded_delimiters_are_neutralised()]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_instruction_envelope.py]] - code - gateway/tests/test_instruction_envelope.py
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
TABLE source_file, type FROM #community/EnvelopeSigner
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_SecurityPipeline]]
- 8 edges to [[_COMMUNITY_ObsidianVault]]
- 6 edges to [[_COMMUNITY_test_edge_facades.py]]
- 5 edges to [[_COMMUNITY_test_edge_fuzz.py]]
- 4 edges to [[_COMMUNITY_test_edge_e2e_sdk.py]]
- 4 edges to [[_COMMUNITY_test_edge_obsidian_vault.py]]
- 3 edges to [[_COMMUNITY_test_edge_pipeline.py]]
- 2 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_lifespan]]
- 1 edge to [[_COMMUNITY_AsyncMock]]

## Top bridge nodes
- [[EnvelopeSigner]] - degree 41, connects to 10 communities
- [[HermesDelegate]] - degree 10, connects to 5 communities
- [[instruction_envelope.py]] - degree 13, connects to 4 communities
- [[unwrap_untrusted()]] - degree 10, connects to 2 communities
- [[_make_signer_pipeline()]] - degree 7, connects to 2 communities
