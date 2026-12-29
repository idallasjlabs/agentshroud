---
source_file: "gateway/security/instruction_envelope.py"
type: "code"
community: "Quick Reference Commands"
location: "L42"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/Quick_Reference_Commands
---

# EnvelopeSigner

## Connections
- [[.__init__()_99]] - `method` [EXTRACTED]
- [[._compute_signature()]] - `method` [EXTRACTED]
- [[._wire()]] - `calls` [EXTRACTED]
- [[.sign()]] - `method` [EXTRACTED]
- [[.test_different_keys_fail_verification()]] - `calls` [EXTRACTED]
- [[.test_different_signers_same_key_verify()]] - `calls` [EXTRACTED]
- [[.test_outbound_response_is_signed_and_verifiable()]] - `calls` [EXTRACTED]
- [[.verify()]] - `method` [EXTRACTED]
- [[.wrap_system_prompt()]] - `method` [EXTRACTED]
- [[.wrap_tool_result()]] - `method` [EXTRACTED]
- [[Any_10]] - `uses` [INFERRED]
- [[Any_13]] - `uses` [INFERRED]
- [[AsyncClient]] - `uses` [INFERRED]
- [[Clock_1]] - `uses` [INFERRED]
- [[EdgeService]] - `uses` [INFERRED]
- [[EdgeStore_3]] - `uses` [INFERRED]
- [[EnvelopeSigner]] - `uses` [INFERRED]
- [[FakeFacade]] - `uses` [INFERRED]
- [[FakeVault]] - `uses` [INFERRED]
- [[HermesDelegate]] - `uses` [INFERRED]
- [[LabSearch]] - `uses` [INFERRED]
- [[ObsidianVault]] - `uses` [INFERRED]
- [[PkeStatus]] - `uses` [INFERRED]
- [[Response]] - `uses` [INFERRED]
- [[Signs and verifies InstructionEnvelopes.      Usage          signer = Envelope]] - `rationale_for` [EXTRACTED]
- [[TestAuditChain]] - `uses` [INFERRED]
- [[TestAuditChainBounded]] - `uses` [INFERRED]
- [[TestAuditRecord]] - `uses` [INFERRED]
- [[TestCommandCenterStats]] - `uses` [INFERRED]
- [[TestContextGuardInPipeline]] - `uses` [INFERRED]
- [[TestContextIntegrityInPipeline]] - `uses` [INFERRED]
- [[TestEnvelopeSigner]] - `uses` [INFERRED]
- [[TestEnvelopeSignerInPipeline]] - `uses` [INFERRED]
- [[TestInboundPIIOwnerExemption]] - `uses` [INFERRED]
- [[TestKeyLeakDetection_1]] - `uses` [INFERRED]
- [[TestMonitorMode]] - `uses` [INFERRED]
- [[TestObsidianVaultWrites]] - `uses` [INFERRED]
- [[TestOutboundFilterResultBinding]] - `uses` [INFERRED]
- [[TestPIIBlockModeInPipeline]] - `uses` [INFERRED]
- [[TestPromptGuardToolResultTrustGate]] - `uses` [INFERRED]
- [[TestT1ToolAbuse]] - `uses` [INFERRED]
- [[TestT2Exfiltration]] - `uses` [INFERRED]
- [[TestT3Writes]] - `uses` [INFERRED]
- [[TestT4AuthN]] - `uses` [INFERRED]
- [[TestT9Abuse]] - `uses` [INFERRED]
- [[TestToolListing]] - `uses` [INFERRED]
- [[TestTrustViolationRecording]] - `uses` [INFERRED]
- [[VaultError]] - `uses` [INFERRED]
- [[VaultPathError]] - `uses` [INFERRED]
- [[VaultTool]] - `uses` [INFERRED]
- [[VendorProfile_3]] - `uses` [INFERRED]
- [[_FakeAttack]] - `uses` [INFERRED]
- [[_FakeIntegrityScore]] - `uses` [INFERRED]
- [[build_edge_service()]] - `calls` [EXTRACTED]
- [[date]] - `uses` [INFERRED]
- [[datetime_1]] - `uses` [INFERRED]
- [[instruction_envelope.py]] - `contains` [EXTRACTED]
- [[lifespan()_1]] - `calls` [EXTRACTED]
- [[signer()]] - `calls` [EXTRACTED]
- [[test_delegate_wraps_task_as_untrusted_and_targets_restricted_profile()]] - `calls` [EXTRACTED]
- [[test_embedded_delimiters_are_neutralised()]] - `calls` [EXTRACTED]
- [[test_shellish_input_never_executes()]] - `calls` [EXTRACTED]
- [[test_signature_verifies_and_detects_tampering()]] - `calls` [EXTRACTED]
- [[test_source_is_sanitised()]] - `calls` [EXTRACTED]
- [[test_vault_shellish_text_is_stored_inert_and_never_executes()]] - `calls` [EXTRACTED]
- [[test_wrapped_content_is_delimited_and_labelled()]] - `calls` [EXTRACTED]
- [[unwrap_untrusted()]] - `references` [EXTRACTED]
- [[wrap_untrusted()]] - `references` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/Quick_Reference_Commands