---
source_file: "gateway/security/instruction_envelope.py"
type: "code"
community: "Community 122"
location: "L31"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_122
---

# InstructionEnvelope

## Connections
- [[.sign()]] - `calls` [EXTRACTED]
- [[.test_outbound_response_is_signed_and_verifiable()]] - `calls` [EXTRACTED]
- [[.verify()]] - `references` [EXTRACTED]
- [[.wrap_system_prompt()]] - `references` [EXTRACTED]
- [[.wrap_tool_result()]] - `references` [EXTRACTED]
- [[A signed instruction or tool result.]] - `rationale_for` [EXTRACTED]
- [[TestEnvelopeSigner]] - `uses` [INFERRED]
- [[TestEnvelopeSignerInPipeline]] - `uses` [INFERRED]
- [[instruction_envelope.py]] - `contains` [EXTRACTED]
- [[test_instruction_envelope.py]] - `imports` [EXTRACTED]
- [[test_pipeline_unit.py]] - `imports` [EXTRACTED]
- [[unwrap_untrusted()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_122