---
source_file: "gateway/tests/test_xml_dtd_control.py"
type: "code"
community: "test_anthropic_openai_translator.py"
location: "L26"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_anthropic_openai_translatorpy
---

# TestDangerousXMLDetection

## Connections
- [[.setUp()_1]] - `method` [EXTRACTED]
- [[.test_billion_laughs_detected()]] - `method` [EXTRACTED]
- [[.test_case_insensitive()_3]] - `method` [EXTRACTED]
- [[.test_detected_in_svg()]] - `method` [EXTRACTED]
- [[.test_detected_when_mislabelled_as_text()]] - `method` [EXTRACTED]
- [[.test_doctype_internal_subset_detected()]] - `method` [EXTRACTED]
- [[.test_entity_declaration_detected()]] - `method` [EXTRACTED]
- [[.test_external_dtd_reference_detected()]] - `method` [EXTRACTED]
- [[.test_json_not_flagged()]] - `method` [EXTRACTED]
- [[.test_plain_html_not_flagged()]] - `method` [EXTRACTED]
- [[.test_plain_xml_not_flagged()]] - `method` [EXTRACTED]
- [[FindingSeverity]] - `uses` [INFERRED]
- [[WebContentScanner]] - `uses` [INFERRED]
- [[test_xml_dtd_control.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_anthropic_openai_translatorpy