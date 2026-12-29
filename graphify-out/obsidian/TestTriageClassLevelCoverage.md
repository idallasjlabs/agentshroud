---
source_file: "gateway/tests/test_xml_dtd_control.py"
type: "code"
community: "migrate-cve-registry-ghsa.py"
location: "L133"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/migrate-cve-registry-ghsapy
---

# TestTriageClassLevelCoverage

## Connections
- [[._triage()]] - `method` [EXTRACTED]
- [[.test_libxml2_dtd_uaf_classifies_as_xxe_not_dos()]] - `method` [EXTRACTED]
- [[.test_unrelated_classes_unchanged()]] - `method` [EXTRACTED]
- [[.test_xxe_class_is_covered_by_the_gateway_control()]] - `method` [EXTRACTED]
- [[FindingSeverity]] - `uses` [INFERRED]
- [[The durable statement is at the CLASS level, not per-CVE.      A register entry]] - `rationale_for` [EXTRACTED]
- [[WebContentScanner]] - `uses` [INFERRED]
- [[test_xml_dtd_control.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/migrate-cve-registry-ghsapy