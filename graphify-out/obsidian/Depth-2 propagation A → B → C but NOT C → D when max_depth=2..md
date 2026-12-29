---
source_file: "gateway/tests/test_cross_bot_trust_ledger.py"
type: "rationale"
community: "test_agent_cve_registry.py"
location: "L263"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_agent_cve_registrypy
---

# Depth-2 propagation: A → B → C but NOT C → D when max_depth=2.

## Connections
- [[.test_propagation_limited_to_max_depth()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_agent_cve_registrypy