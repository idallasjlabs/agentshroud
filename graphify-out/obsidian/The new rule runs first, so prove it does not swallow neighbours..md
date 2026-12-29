---
source_file: "gateway/tests/test_xml_dtd_control.py"
type: "rationale"
community: "migrate-cve-registry-ghsa.py"
location: "L178"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/migrate-cve-registry-ghsapy
---

# The new rule runs first, so prove it does not swallow neighbours.

## Connections
- [[.test_unrelated_classes_unchanged()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/migrate-cve-registry-ghsapy