---
source_file: "gateway/security/egress_filter.py"
type: "rationale"
community: "ToolACLEnforcer"
location: "L80"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ToolACLEnforcer
---

# Check if port is allowed.

## Connections
- [[.matches_port()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ToolACLEnforcer