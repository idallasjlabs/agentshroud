---
source_file: "gateway/security/instruction_envelope.py"
type: "code"
community: "AgentShroud Security Architecture"
location: "L151"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AgentShroud_Security_Architecture
---

# unwrap_untrusted()

## Connections
- [[.verify()]] - `calls` [EXTRACTED]
- [[EnvelopeSigner_1]] - `references` [EXTRACTED]
- [[InstructionEnvelope]] - `calls` [EXTRACTED]
- [[Return ``(content, source)`` if ``wrapped`` is intact and correctly signed.]] - `rationale_for` [EXTRACTED]
- [[_assert_wrapped()]] - `calls` [EXTRACTED]
- [[instruction_envelope.py]] - `contains` [EXTRACTED]
- [[test_delegate_wraps_task_as_untrusted_and_targets_restricted_profile()]] - `calls` [EXTRACTED]
- [[test_edge_facades.py]] - `imports` [EXTRACTED]
- [[test_edge_obsidian_vault.py]] - `imports` [EXTRACTED]
- [[test_signature_verifies_and_detects_tampering()]] - `calls` [EXTRACTED]
- [[test_untrusted_envelope.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AgentShroud_Security_Architecture