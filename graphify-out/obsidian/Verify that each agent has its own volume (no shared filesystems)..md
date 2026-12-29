---
source_file: "gateway/security/agent_isolation.py"
type: "rationale"
community: "Currently Unmitigable Residual Class"
location: "L123"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/Currently_Unmitigable_Residual_Class
---

# Verify that each agent has its own volume (no shared filesystems).

## Connections
- [[.verify_volume_isolation()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/Currently_Unmitigable_Residual_Class