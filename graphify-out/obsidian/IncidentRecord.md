---
source_file: "gateway/security/cross_bot_trust_ledger.py"
type: "code"
community: "test_agent_cve_registry.py"
location: "L108"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_agent_cve_registrypy
---

# IncidentRecord

## Connections
- [[.get_incidents()]] - `references` [EXTRACTED]
- [[.record_incident()]] - `references` [EXTRACTED]
- [[A single cross-bot incident recorded in the ledger.]] - `rationale_for` [EXTRACTED]
- [[CrossBotTrustLedger_1]] - `uses` [INFERRED]
- [[TestBotIncidentSeverity]] - `uses` [INFERRED]
- [[TestBuildFullMesh]] - `uses` [INFERRED]
- [[TestCrossBotTrustLedgerConstruction]] - `uses` [INFERRED]
- [[TestGetIncidentsLimit]] - `uses` [INFERRED]
- [[TestIncidentAudit]] - `uses` [INFERRED]
- [[TestIncidentPropagation]] - `uses` [INFERRED]
- [[TestTrustDecayPolicyValidation]] - `uses` [INFERRED]
- [[TrustDecayPolicy_1]] - `uses` [INFERRED]
- [[TrustManager_3]] - `uses` [INFERRED]
- [[TrustManager_1]] - `uses` [INFERRED]
- [[cross_bot_trust_ledger.py]] - `contains` [EXTRACTED]
- [[test_cross_bot_trust_ledger.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_agent_cve_registrypy