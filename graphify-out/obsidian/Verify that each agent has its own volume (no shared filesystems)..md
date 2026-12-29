---
source_file: "gateway/security/agent_isolation.py"
type: "rationale"
community: "test_forward_stream.py"
location: "L123"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_forward_streampy
---

# Verify that each agent has its own volume (no shared filesystems).

## Connections
- [[.verify_volume_isolation()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_forward_streampy