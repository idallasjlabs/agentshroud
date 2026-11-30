---
type: community
members: 92
---

# TrustManager

**Members:** 92 nodes

## Members
- [[dot-_propagate()]] - code - gateway/security/cross_bot_trust_ledger.py
- [[dot-close()_8]] - code - gateway/security/trust_manager.py
- [[dot-get_history()]] - code - gateway/security/trust_manager.py
- [[dot-incident_count()]] - code - gateway/security/cross_bot_trust_ledger.py
- [[dot-peers_of()]] - code - gateway/security/cross_bot_trust_ledger.py
- [[dot-register_peer()]] - code - gateway/security/cross_bot_trust_ledger.py
- [[dot-register_trust_manager()]] - code - gateway/security/cross_bot_trust_ledger.py
- [[dot-setup_method()_19]] - code - gateway/tests/test_security_hardening.py
- [[dot-teardown_method()_6]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_10000_lookups_under_1s()]] - code - gateway/tests/test_performance.py
- [[dot-test_action_allowed_basic()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_action_denied_high_trust()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_action_unknown_agent()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_bot_without_registered_trust_manager_is_skipped()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_consent_required_for_sensitive_ops()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_critical_severity_propagates_full_fraction()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_default_policy_is_sane()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_empty_ledger_has_no_incidents()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_event_type_validation()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_failure_decreases_score()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_get_incidents_by_source()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_get_incidents_with_limit()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_get_trust()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_get_trust_unknown()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_high_severity_propagates_full_fraction()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_history()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_incident_limit_retained()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_incident_record_fields()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_incidents_are_recorded()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_low_severity_not_propagated()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_medium_severity_propagates_to_peer()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_no_self_propagation()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_persistence_across_instances()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_propagated_to_is_empty_for_no_peers()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_propagation_registers_unregistered_peer_agent()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_rate_limiting_prevents_rapid_escalation()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_register_agent()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_register_idempotent()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_register_peer()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_register_peer_is_bidirectional_by_default()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_score_never_negative()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_session_cannot_impersonate()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_sqlite_persistence()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_subagent_monitor_tracks_events()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_success_increases_score()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_trust_cannot_exceed_max()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_trust_escalation_attack()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_trust_level_progression()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_trust_update_performance()]] - code - gateway/tests/test_performance.py
- [[dot-test_unregistered_agent_blocked()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_unregistered_bot_has_no_peers()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_violation_drops_trust_significantly()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_violation_large_decrease()]] - code - gateway/tests/test_security_hardening.py
- [[dot-vouch_for_agent()]] - code - gateway/security/trust_manager.py
- [[1000 trust updates (mix of successfailure).]] - rationale - gateway/tests/test_performance.py
- [[10000 trust lookups in under 1 second.]] - rationale - gateway/tests/test_performance.py
- [[A single violation should meaningfully impact trust.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[An incident on openclaw should not re-apply to openclaw via the ledger.]] - rationale - gateway/tests/test_cross_bot_trust_ledger.py
- [[Attach a TrustManager instance to a bot name.]] - rationale - gateway/security/cross_bot_trust_ledger.py
- [[Consent framework should be available for gating.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[CrossBotTrustLedger]] - code - gateway/security/cross_bot_trust_ledger.py
- [[Different sessions should have different identities.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Get trust history for an agent.]] - rationale - gateway/security/trust_manager.py
- [[Manage progressive trust for agents.]] - rationale - gateway/security/trust_manager.py
- [[Owner vouches for an agent, unlocking VERIFIEDFULL promotion.]] - rationale - gateway/security/trust_manager.py
- [[Peer agent not registered in TrustManager should be auto-registered.]] - rationale - gateway/tests/test_cross_bot_trust_ledger.py
- [[Propagation to a peer with no registered TrustManager must not raise.]] - rationale - gateway/tests/test_cross_bot_trust_ledger.py
- [[Rapid successes should be capped by rate limiting.]] - rationale - gateway/tests/test_security_hardening.py
- [[Recursive BFS propagation up to max_propagation_depth hops.]] - rationale - gateway/security/cross_bot_trust_ledger.py
- [[Register bot_b as a peer of bot_a. Args bot_a Source bot name. bot_b Peer…]] - rationale - gateway/security/cross_bot_trust_ledger.py
- [[Return the number of incidents currently in the ledger.]] - rationale - gateway/security/cross_bot_trust_ledger.py
- [[Return the registered peers for bot_name (empty list if none).]] - rationale - gateway/security/cross_bot_trust_ledger.py
- [[Shared trust decay channel for multi-bot deployments. Usage ledger =…]] - rationale - gateway/security/cross_bot_trust_ledger.py
- [[Subagent events should be trackable.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Test trust boundaries and privilege escalation prevention.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Test trust survives restart.]] - rationale - gateway/tests/test_trust_manager.py
- [[TestCrossBotTrustLedgerConstruction]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[TestGetIncidentsLimit]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[TestIncidentAudit]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[TestIncidentPropagation]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[TestPersistence_1]] - code - gateway/tests/test_trust_manager.py
- [[TestPrivilegeEscalation]] - code - gateway/tests/test_security_audit_advanced.py
- [[TestTrustManager]] - code - gateway/tests/test_security_hardening.py
- [[TestTrustManagerHardened]] - code - gateway/tests/test_security_hardening.py
- [[TestTrustManagerPerformance]] - code - gateway/tests/test_performance.py
- [[Tests for trust manager hardening.]] - rationale - gateway/tests/test_security_hardening.py
- [[Trust check 10000 lookups in  1s.]] - rationale - gateway/tests/test_performance.py
- [[Trust score should have an upper bound.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[TrustManager]] - code - gateway/security/trust_manager.py
- [[Unknown event types should not inject SQL.]] - rationale - gateway/tests/test_security_hardening.py
- [[Unregistered agents should not be trusted.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Verify you can't jump from UNTRUSTED to FULL in one step.]] - rationale - gateway/tests/test_security_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TrustManager
SORT file.name ASC
```

## Connections to other communities
- 28 edges to [[_COMMUNITY_TrustLevel]]
- 25 edges to [[_COMMUNITY_test_cross_bot_trust_ledger.py]]
- 19 edges to [[_COMMUNITY_PromptGuard]]
- 7 edges to [[_COMMUNITY_ProgressiveTrustConfig]]
- 5 edges to [[_COMMUNITY_SecurityPipeline]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_A2AProxy]]
- 3 edges to [[_COMMUNITY_TestAuth_1]]
- 3 edges to [[_COMMUNITY_AgentRegistry]]
- 2 edges to [[_COMMUNITY_run]]
- 2 edges to [[_COMMUNITY_deep_security_test]]
- 2 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 2 edges to [[_COMMUNITY_test_e2e_watchtower.py]]
- 2 edges to [[_COMMUNITY_UserSessionManager]]
- 2 edges to [[_COMMUNITY_TestConcurrency]]
- 2 edges to [[_COMMUNITY_SessionManager]]
- 1 edge to [[_COMMUNITY_SubagentMonitor]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_ResourceGuard]]
- 1 edge to [[_COMMUNITY_A2APeerTestDouble]]
- 1 edge to [[_COMMUNITY_ServerConfig]]

## Top bridge nodes
- [[TrustManager]] - degree 114, connects to 18 communities
- [[TestPrivilegeEscalation]] - degree 12, connects to 4 communities
- [[CrossBotTrustLedger]] - degree 40, connects to 3 communities
- [[TestTrustManager]] - degree 21, connects to 2 communities
- [[TestIncidentPropagation]] - degree 13, connects to 2 communities
