---
source_file: "gateway/security/falco_monitor.py"
type: "rationale"
community: ".mcp.json"
location: "L183"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/mcpjson
---

# Tail Falco alert files and trigger progressive lockdown on CRITICAL alerts.

## Connections
- [[FalcoAlertWatcher]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/mcpjson