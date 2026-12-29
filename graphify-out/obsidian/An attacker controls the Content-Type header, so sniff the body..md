---
source_file: "gateway/tests/test_xml_dtd_control.py"
type: "rationale"
community: "test_anthropic_openai_translator.py"
location: "L77"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_anthropic_openai_translatorpy
---

# An attacker controls the Content-Type header, so sniff the body.

## Connections
- [[.test_detected_when_mislabelled_as_text()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_anthropic_openai_translatorpy