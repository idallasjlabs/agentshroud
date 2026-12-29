---
source_file: "gateway/security/egress_approval.py"
type: "rationale"
community: "auto_remediate_cves.py"
location: "L730"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/auto_remediate_cvespy
---

# Remove an egress rule.          Args:             domain: Domain to remove rule

## Connections
- [[.remove_rule()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/auto_remediate_cvespy