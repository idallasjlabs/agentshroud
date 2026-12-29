---
source_file: "gateway/security/egress_filter.py"
type: "rationale"
community: "ToolACLEnforcer"
location: "L64"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ToolACLEnforcer
---

# Check if IP matches any allowed IP/CIDR.

## Connections
- [[.matches_ip()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ToolACLEnforcer