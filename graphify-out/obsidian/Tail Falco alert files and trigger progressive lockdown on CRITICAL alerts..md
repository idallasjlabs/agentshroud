---
source_file: "gateway/security/falco_monitor.py"
type: "rationale"
community: "DNSFilterConfig"
location: "L183"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/DNSFilterConfig
---

# Tail Falco alert files and trigger progressive lockdown on CRITICAL alerts.

## Connections
- [[FalcoAlertWatcher]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/DNSFilterConfig