---
source_file: "gateway/tests/test_cross_bot_trust_ledger.py"
type: "code"
community: "test_agent_cve_registry.py"
location: "L76"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_agent_cve_registrypy
---

# TestCrossBotTrustLedgerConstruction

## Connections
- [[.test_default_policy_is_sane()]] - `method` [EXTRACTED]
- [[.test_empty_ledger_has_no_incidents()]] - `method` [EXTRACTED]
- [[.test_register_peer()]] - `method` [EXTRACTED]
- [[.test_register_peer_is_bidirectional_by_default()]] - `method` [EXTRACTED]
- [[.test_unregistered_bot_has_no_peers()]] - `method` [EXTRACTED]
- [[BotIncidentSeverity]] - `uses` [INFERRED]
- [[CrossBotTrustLedger]] - `uses` [INFERRED]
- [[IncidentRecord]] - `uses` [INFERRED]
- [[TrustConfig]] - `uses` [INFERRED]
- [[TrustDecayPolicy]] - `uses` [INFERRED]
- [[TrustManager_1]] - `uses` [INFERRED]
- [[test_cross_bot_trust_ledger.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_agent_cve_registrypy