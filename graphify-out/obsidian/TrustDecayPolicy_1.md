---
source_file: "gateway/tests/test_cross_bot_trust_ledger.py"
type: "code"
community: "test_agent_cve_registry.py"
location: "L41"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_agent_cve_registrypy
---

# TrustDecayPolicy

## Connections
- [[.test_fraction_above_one_rejected()]] - `calls` [EXTRACTED]
- [[.test_propagation_limited_to_max_depth()]] - `calls` [EXTRACTED]
- [[.test_zero_decay_fraction_rejected()]] - `calls` [EXTRACTED]
- [[.test_zero_max_depth_rejected()]] - `calls` [EXTRACTED]
- [[BotIncidentSeverity]] - `uses` [INFERRED]
- [[CrossBotTrustLedger]] - `uses` [INFERRED]
- [[IncidentRecord]] - `uses` [INFERRED]
- [[TrustConfig]] - `uses` [INFERRED]
- [[TrustDecayPolicy]] - `uses` [INFERRED]
- [[TrustManager_1]] - `uses` [INFERRED]
- [[ledger()_1]] - `references` [EXTRACTED]
- [[policy()]] - `references` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_agent_cve_registrypy