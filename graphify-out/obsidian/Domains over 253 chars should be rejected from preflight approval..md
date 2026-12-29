---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "MemoryIntegrityMonitor Tamper Detection"
location: "L6384"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/MemoryIntegrityMonitor_Tamper_Detection
---

# Domains over 253 chars should be rejected from preflight approval.

## Connections
- [[.test_non_owner_overlong_fqdn_does_not_queue_egress_preflight()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/MemoryIntegrityMonitor_Tamper_Detection