---
source_file: "gateway/tests/test_xml_dtd_control.py"
type: "rationale"
community: "test_anthropic_openai_translator.py"
location: "L31"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_anthropic_openai_translatorpy
---

# The '[' block inside DOCTYPE is what xmlParseInternalSubset parses.

## Connections
- [[.test_doctype_internal_subset_detected()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_anthropic_openai_translatorpy