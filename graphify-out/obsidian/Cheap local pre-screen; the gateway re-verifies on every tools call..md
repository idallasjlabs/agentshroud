---
source_file: "gateway/inbound_edge/edge_app.py"
type: "rationale"
community: "SecurityConfig"
location: "L268"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/SecurityConfig
---

# Cheap local pre-screen; the gateway re-verifies on every tools call.

## Connections
- [[.load_access_token()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/SecurityConfig