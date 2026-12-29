---
source_file: "gateway/proxy/web_content_scanner.py"
type: "rationale"
community: "EgressAction"
location: "L418"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/EgressAction
---

# Detect DTD/entity constructs that drive XML parser memory-safety bugs.

## Connections
- [[._scan_xml_dtd()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/EgressAction