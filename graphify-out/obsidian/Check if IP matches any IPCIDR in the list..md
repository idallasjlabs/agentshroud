---
source_file: "gateway/security/egress_filter.py"
type: "rationale"
community: "ToolACLEnforcer"
location: "L410"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ToolACLEnforcer
---

# Check if IP matches any IP/CIDR in the list.

## Connections
- [[._matches_ip_list()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ToolACLEnforcer