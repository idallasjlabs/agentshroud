---
source_file: "gateway/security/egress_approval.py"
type: "rationale"
community: "auto_remediate_cves.py"
location: "L646"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/auto_remediate_cvespy
---

# Log an automatic allow/deny from EgressFilter.check() (non-interactive).

## Connections
- [[.log_external_decision()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/auto_remediate_cvespy