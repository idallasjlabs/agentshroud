---
source_file: "gateway/tests/test_xml_dtd_control.py"
type: "rationale"
community: "EgressAction"
location: "L77"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/EgressAction
---

# An attacker controls the Content-Type header, so sniff the body.

## Connections
- [[.test_detected_when_mislabelled_as_text()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/EgressAction