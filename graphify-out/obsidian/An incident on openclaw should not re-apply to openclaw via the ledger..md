---
source_file: "gateway/tests/test_cross_bot_trust_ledger.py"
type: "rationale"
community: "test_agent_cve_registry.py"
location: "L223"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_agent_cve_registrypy
---

# An incident on openclaw should not re-apply to openclaw via the ledger.

## Connections
- [[.test_no_self_propagation()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_agent_cve_registrypy