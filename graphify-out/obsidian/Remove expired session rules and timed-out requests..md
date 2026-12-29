---
source_file: "gateway/security/egress_approval.py"
type: "rationale"
community: "auto_remediate_cves.py"
location: "L771"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/auto_remediate_cvespy
---

# Remove expired session rules and timed-out requests.

## Connections
- [[.cleanup_expired()_2]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/auto_remediate_cvespy