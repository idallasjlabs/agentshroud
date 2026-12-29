---
type: community
members: 79
---

# _make_tm()

**Members:** 79 nodes

## Members
- [[._apply_decay()]] - code - gateway/security/trust_manager.py
- [[._init_db()_2]] - code - gateway/security/trust_manager.py
- [[._promotion_allowed()]] - code - gateway/security/trust_manager.py
- [[._score_to_level()]] - code - gateway/security/trust_manager.py
- [[._update_score()]] - code - gateway/security/trust_manager.py
- [[.close()_10]] - code - gateway/security/trust_manager.py
- [[.get_history()]] - code - gateway/security/trust_manager.py
- [[.get_trust()]] - code - gateway/security/trust_manager.py
- [[.is_action_allowed()]] - code - gateway/security/trust_manager.py
- [[.is_tool_allowed()_1]] - code - gateway/security/trust_manager.py
- [[.record_failure()]] - code - gateway/security/trust_manager.py
- [[.record_success()]] - code - gateway/security/trust_manager.py
- [[.register_agent()]] - code - gateway/security/trust_manager.py
- [[.test_10000_lookups_under_1s()]] - code - gateway/tests/test_performance.py
- [[.test_basic_can_read()]] - code - gateway/tests/test_trust_manager.py
- [[.test_default_config()_8]] - code - gateway/tests/test_trust_manager.py
- [[.test_demotion_on_violations()]] - code - gateway/tests/test_trust_manager.py
- [[.test_failure_decreases_score()_1]] - code - gateway/tests/test_trust_manager.py
- [[.test_get_trust_registered()]] - code - gateway/tests/test_trust_manager.py
- [[.test_get_trust_unregistered()]] - code - gateway/tests/test_trust_manager.py
- [[.test_history_empty_for_new_agent()]] - code - gateway/tests/test_trust_manager.py
- [[.test_history_recorded()]] - code - gateway/tests/test_trust_manager.py
- [[.test_persistence_across_instances()]] - code - gateway/tests/test_trust_manager.py
- [[.test_promotion_on_threshold()]] - code - gateway/tests/test_trust_manager.py
- [[.test_register_idempotent()_1]] - code - gateway/tests/test_trust_manager.py
- [[.test_register_new_agent()]] - code - gateway/tests/test_trust_manager.py
- [[.test_score_floor_at_zero()]] - code - gateway/tests/test_trust_manager.py
- [[.test_success_increases_score()_1]] - code - gateway/tests/test_trust_manager.py
- [[.test_trust_level_enforcement()]] - code - gateway/tests/test_security_audit.py
- [[.test_trust_level_ordering()]] - code - gateway/tests/test_trust_manager.py
- [[.test_trust_recovery()]] - code - gateway/tests/test_security_audit.py
- [[.test_trust_update_performance()]] - code - gateway/tests/test_performance.py
- [[.test_unregistered_denied()]] - code - gateway/tests/test_trust_manager.py
- [[.test_untrusted_limited()]] - code - gateway/tests/test_trust_manager.py
- [[.test_violation_severe_penalty()]] - code - gateway/tests/test_trust_manager.py
- [[.test_write_baseline_json()]] - code - gateway/tests/test_performance.py
- [[.vouch_for_agent()]] - code - gateway/security/trust_manager.py
- [[1000 trust updates (mix of successfailure).]] - rationale - gateway/tests/test_performance.py
- [[10000 trust lookups in under 1 second.]] - rationale - gateway/tests/test_performance.py
- [[Agent should be demoted on violations.]] - rationale - gateway/tests/test_trust_manager.py
- [[Agent should be promoted when score crosses threshold.]] - rationale - gateway/tests/test_trust_manager.py
- [[Apply time-based decay to score.]] - rationale - gateway/security/trust_manager.py
- [[Check if an agent's trust level allows a given action.]] - rationale - gateway/security/trust_manager.py
- [[Check the progressive ladder's threshold for promotion to target_level.]] - rationale - gateway/security/trust_manager.py
- [[Config with strict thresholds.]] - rationale - gateway/tests/test_trust_manager.py
- [[Convert score to trust level based on thresholds.]] - rationale - gateway/security/trust_manager.py
- [[Create a temporary trust database.]] - rationale - gateway/tests/test_trust_manager.py
- [[Create a trust manager with temp DB.]] - rationale - gateway/tests/test_trust_manager.py
- [[Get current trust level and score for an agent.]] - rationale - gateway/security/trust_manager.py
- [[Get trust history for an agent.]] - rationale - gateway/security/trust_manager.py
- [[Low-trust agents should be blocked from high-risk actions.]] - rationale - gateway/tests/test_security_audit.py
- [[Manage progressive trust for agents.]] - rationale - gateway/security/trust_manager.py
- [[Owner vouches for an agent, unlocking VERIFIEDFULL promotion.]] - rationale - gateway/security/trust_manager.py
- [[Per-level tool gate from the progressive trust ladder.          Tri-state True]] - rationale - gateway/security/trust_manager.py
- [[Record a failedblocked action, decreasing trust.]] - rationale - gateway/security/trust_manager.py
- [[Record a successful action, increasing trust.]] - rationale - gateway/security/trust_manager.py
- [[Register a new agent with initial trust.]] - rationale - gateway/security/trust_manager.py
- [[Run standard benchmarks and write results to .benchmarksbaseline-v1.0.0.json.]] - rationale - gateway/tests/test_performance.py
- [[Score should not go below 0.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test agent registration and initial trust.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test earning and losing trust.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test that actions are gated by trust level.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test trust history tracking.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test trust level hierarchy and thresholds.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test trust survives restart.]] - rationale - gateway/tests/test_trust_manager.py
- [[TestActionGating]] - code - gateway/tests/test_trust_manager.py
- [[TestAgentRegistration]] - code - gateway/tests/test_trust_manager.py
- [[TestHistory]] - code - gateway/tests/test_trust_manager.py
- [[TestPersistence_2]] - code - gateway/tests/test_trust_manager.py
- [[TestTrustLevels_1]] - code - gateway/tests/test_trust_manager.py
- [[TestTrustProgression]] - code - gateway/tests/test_trust_manager.py
- [[Trust manager starting at untrusted.]] - rationale - gateway/tests/test_trust_manager.py
- [[Trust should recover after good behavior.]] - rationale - gateway/tests/test_security_audit.py
- [[TrustManager_1]] - code - gateway/security/trust_manager.py
- [[manager()_4]] - code - gateway/tests/test_trust_manager.py
- [[strict_config()_3]] - code - gateway/tests/test_trust_manager.py
- [[strict_manager()]] - code - gateway/tests/test_trust_manager.py
- [[test_trust_manager.py]] - code - gateway/tests/test_trust_manager.py
- [[trust_db()]] - code - gateway/tests/test_trust_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_make_tm
SORT file.name ASC
```

## Connections to other communities
- 45 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 25 edges to [[_COMMUNITY_api.py]]
- 15 edges to [[_COMMUNITY_test_agent_cve_registry.py]]
- 14 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 9 edges to [[_COMMUNITY_test_voice_stt_model_ab.py]]
- 9 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 8 edges to [[_COMMUNITY_CronStateMonitor]]
- 6 edges to [[_COMMUNITY_AgentShroud™ README]]
- 5 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 5 edges to [[_COMMUNITY_TestOriginAwareAuthorization]]
- 4 edges to [[_COMMUNITY_chatbotmain.py]]
- 4 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 3 edges to [[_COMMUNITY_test_daily_cve_report.py]]
- 3 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 3 edges to [[_COMMUNITY_WebProxy]]
- 1 edge to [[_COMMUNITY_Canvas Skill]]
- 1 edge to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_Quick Reference Commands]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_AuditExporter]]
- 1 edge to [[_COMMUNITY_TestSSRFDetection]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation (SKILL)]]

## Top bridge nodes
- [[TrustManager_1]] - degree 165, connects to 22 communities
- [[.test_write_baseline_json()]] - degree 4, connects to 2 communities
- [[test_trust_manager.py]] - degree 11, connects to 1 community
- [[TestTrustProgression]] - degree 11, connects to 1 community
- [[._update_score()]] - degree 9, connects to 1 community