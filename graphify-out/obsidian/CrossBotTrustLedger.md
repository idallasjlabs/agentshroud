---
source_file: "gateway/security/cross_bot_trust_ledger.py"
type: "code"
community: "Community 10"
location: "L125"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_10
---

# CrossBotTrustLedger

## Connections
- [[.__init__()_38]] - `method` [EXTRACTED]
- [[._propagate()]] - `method` [EXTRACTED]
- [[.build_full_mesh()]] - `method` [EXTRACTED]
- [[.get_incidents()]] - `method` [EXTRACTED]
- [[.incident_count()]] - `method` [EXTRACTED]
- [[.peers_of()]] - `method` [EXTRACTED]
- [[.record_incident()]] - `method` [EXTRACTED]
- [[.register_peer()]] - `method` [EXTRACTED]
- [[.register_trust_manager()]] - `method` [EXTRACTED]
- [[.test_bot_without_registered_trust_manager_is_skipped()]] - `references` [EXTRACTED]
- [[.test_critical_severity_propagates_full_fraction()]] - `references` [EXTRACTED]
- [[.test_empty_ledger_has_no_incidents()]] - `references` [EXTRACTED]
- [[.test_get_incidents_by_source()]] - `references` [EXTRACTED]
- [[.test_get_incidents_with_limit()]] - `references` [EXTRACTED]
- [[.test_high_severity_propagates_full_fraction()]] - `references` [EXTRACTED]
- [[.test_incident_limit_retained()]] - `references` [EXTRACTED]
- [[.test_incident_record_fields()]] - `references` [EXTRACTED]
- [[.test_incidents_are_recorded()]] - `references` [EXTRACTED]
- [[.test_low_severity_not_propagated()]] - `references` [EXTRACTED]
- [[.test_medium_severity_propagates_to_peer()]] - `references` [EXTRACTED]
- [[.test_no_self_propagation()]] - `references` [EXTRACTED]
- [[.test_propagated_to_is_empty_for_no_peers()]] - `references` [EXTRACTED]
- [[.test_propagation_registers_unregistered_peer_agent()]] - `references` [EXTRACTED]
- [[.test_register_peer()]] - `references` [EXTRACTED]
- [[.test_register_peer_is_bidirectional_by_default()]] - `references` [EXTRACTED]
- [[.test_unregistered_bot_has_no_peers()]] - `references` [EXTRACTED]
- [[Shared trust decay channel for multi-bot deployments. Usage ledger =…]] - `rationale_for` [EXTRACTED]
- [[TestBuildFullMesh]] - `uses` [INFERRED]
- [[TestCrossBotTrustLedgerConstruction]] - `uses` [INFERRED]
- [[TestGetIncidentsLimit]] - `uses` [INFERRED]
- [[TestIncidentAudit]] - `uses` [INFERRED]
- [[TestIncidentPropagation]] - `uses` [INFERRED]
- [[TestTrustViolationRecording]] - `uses` [INFERRED]
- [[TrustManager]] - `uses` [INFERRED]
- [[cross_bot_trust_ledger.py]] - `contains` [EXTRACTED]
- [[ledger()]] - `uses` [INFERRED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[test_cross_bot_trust_ledger.py]] - `imports` [EXTRACTED]
- [[test_pipeline_unit.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_10