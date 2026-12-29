---
source_file: "gateway/security/instruction_envelope.py"
type: "code"
community: "AgentShroud Security Architecture"
location: "L126"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AgentShroud_Security_Architecture
---

# wrap_untrusted()

## Connections
- [[._wrap()]] - `calls` [EXTRACTED]
- [[.run()_3]] - `calls` [EXTRACTED]
- [[.sign()]] - `calls` [EXTRACTED]
- [[EnvelopeSigner_1]] - `references` [EXTRACTED]
- [[Return ``content`` wrapped and signed as untrusted third-party input.]] - `rationale_for` [EXTRACTED]
- [[_defang()]] - `calls` [EXTRACTED]
- [[facades.py]] - `imports` [EXTRACTED]
- [[instruction_envelope.py]] - `contains` [EXTRACTED]
- [[test_embedded_delimiters_are_neutralised()]] - `calls` [EXTRACTED]
- [[test_signature_verifies_and_detects_tampering()]] - `calls` [EXTRACTED]
- [[test_source_is_sanitised()]] - `calls` [EXTRACTED]
- [[test_untrusted_envelope.py]] - `imports` [EXTRACTED]
- [[test_wrapped_content_is_delimited_and_labelled()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AgentShroud_Security_Architecture