---
source_file: "gateway/security/falco_monitor.py"
type: "rationale"
community: "test_scorecard_integrity.py"
location: "L183"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_scorecard_integritypy
---

# Tail Falco alert files and trigger progressive lockdown on CRITICAL alerts.

## Connections
- [[FalcoAlertWatcher]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_scorecard_integritypy