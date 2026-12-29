---
source_file: "gateway/tests/test_cross_bot_trust_ledger.py"
type: "code"
community: "test_agent_cve_registry.py"
location: "L449"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_agent_cve_registrypy
---

# TestTrustDecayPolicyValidation

## Connections
- [[.test_fraction_above_one_rejected()]] - `method` [EXTRACTED]
- [[.test_zero_decay_fraction_rejected()]] - `method` [EXTRACTED]
- [[.test_zero_max_depth_rejected()]] - `method` [EXTRACTED]
- [[BotIncidentSeverity]] - `uses` [INFERRED]
- [[CrossBotTrustLedger]] - `uses` [INFERRED]
- [[IncidentRecord]] - `uses` [INFERRED]
- [[TrustConfig]] - `uses` [INFERRED]
- [[TrustDecayPolicy]] - `uses` [INFERRED]
- [[TrustManager_1]] - `uses` [INFERRED]
- [[test_cross_bot_trust_ledger.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_agent_cve_registrypy