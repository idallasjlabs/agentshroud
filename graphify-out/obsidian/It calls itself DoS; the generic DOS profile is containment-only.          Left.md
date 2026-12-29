---
source_file: "gateway/tests/test_xml_dtd_control.py"
type: "rationale"
community: "migrate-cve-registry-ghsa.py"
location: "L158"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/migrate-cve-registry-ghsapy
---

# It calls itself DoS; the generic DOS profile is containment-only.          Left

## Connections
- [[.test_libxml2_dtd_uaf_classifies_as_xxe_not_dos()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/migrate-cve-registry-ghsapy