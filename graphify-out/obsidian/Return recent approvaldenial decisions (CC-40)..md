---
source_file: "gateway/security/egress_approval.py"
type: "rationale"
community: "auto_remediate_cves.py"
location: "L675"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/auto_remediate_cvespy
---

# Return recent approval/denial decisions (CC-40).

## Connections
- [[.get_decision_log()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/auto_remediate_cvespy