---
type: community
members: 18
---

# test_anthropic_openai_translator.py

**Members:** 18 nodes

## Members
- [[.setUp()_1]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_billion_laughs_detected()]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_case_insensitive()_3]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_detected_in_svg()]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_detected_when_mislabelled_as_text()]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_doctype_internal_subset_detected()]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_entity_declaration_detected()]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_external_dtd_reference_detected()]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_json_not_flagged()]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_plain_html_not_flagged()]] - code - gateway/tests/test_xml_dtd_control.py
- [[.test_plain_xml_not_flagged()]] - code - gateway/tests/test_xml_dtd_control.py
- [[A document with no DTD is untouched — this must not break feeds.]] - rationale - gateway/tests/test_xml_dtd_control.py
- [[An attacker controls the Content-Type header, so sniff the body.]] - rationale - gateway/tests/test_xml_dtd_control.py
- [[Entity declarations carry both XXE and billion-laughs.]] - rationale - gateway/tests/test_xml_dtd_control.py
- [[HTML5's bare !DOCTYPE html has no internal subset and is harmless.]] - rationale - gateway/tests/test_xml_dtd_control.py
- [[No internal subset, but still pulls a remote DTD.]] - rationale - gateway/tests/test_xml_dtd_control.py
- [[TestDangerousXMLDetection]] - code - gateway/tests/test_xml_dtd_control.py
- [[The '' block inside DOCTYPE is what xmlParseInternalSubset parses.]] - rationale - gateway/tests/test_xml_dtd_control.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_anthropic_openai_translatorpy
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_migrate-cve-registry-ghsa.py]]
- 2 edges to [[_COMMUNITY_EgressAction]]

## Top bridge nodes
- [[TestDangerousXMLDetection]] - degree 14, connects to 2 communities
- [[.setUp()_1]] - degree 2, connects to 1 community