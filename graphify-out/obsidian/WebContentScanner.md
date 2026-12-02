---
source_file: "gateway/proxy/web_content_scanner.py"
type: "code"
community: "Community 274"
location: "L196"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_274
---

# WebContentScanner

## Connections
- [[.__init__()_133]] - `method` [EXTRACTED]
- [[.__init__()_56]] - `references` [EXTRACTED]
- [[._scan_encoded_payloads()]] - `method` [EXTRACTED]
- [[._scan_hidden_content()]] - `method` [EXTRACTED]
- [[._scan_pii()]] - `method` [EXTRACTED]
- [[._scan_prompt_injection()]] - `method` [EXTRACTED]
- [[._scan_xml_dtd()]] - `method` [EXTRACTED]
- [[._scan_zero_width()]] - `method` [EXTRACTED]
- [[.scan()_4]] - `method` [EXTRACTED]
- [[.setUp()_1]] - `calls` [EXTRACTED]
- [[.test_finding_severity_is_critical()]] - `calls` [EXTRACTED]
- [[Scan web content for prompt injection, PII, and hidden payloads. All findings…]] - `rationale_for` [EXTRACTED]
- [[TestDangerousXMLDetection]] - `uses` [INFERRED]
- [[TestDangerousXMLIsBlockedNotFlagged]] - `uses` [INFERRED]
- [[TestDefenseLayerVocabulary]] - `uses` [INFERRED]
- [[WebProxy]] - `uses` [INFERRED]
- [[test_triage_cve_mitigations.py]] - `imports` [EXTRACTED]
- [[test_xml_dtd_control.py]] - `imports` [EXTRACTED]
- [[web_content_scanner.py_2]] - `contains` [EXTRACTED]
- [[web_proxy.py_2]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_274