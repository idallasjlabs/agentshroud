---
type: community
members: 80
---

# TrustLevel

**Members:** 80 nodes

## Members
- [[dot-__init__()_220]] - code - gateway/security/trust_manager.py
- [[dot-__post_init__()_8]] - code - gateway/security/trust_manager.py
- [[dot-_apply_decay()]] - code - gateway/security/trust_manager.py
- [[dot-_force_demotion()]] - code - gateway/security/trust_manager.py
- [[dot-_init_db()_2]] - code - gateway/security/trust_manager.py
- [[dot-_promotion_allowed()]] - code - gateway/security/trust_manager.py
- [[dot-_score_to_level()]] - code - gateway/security/trust_manager.py
- [[dot-_update_score()]] - code - gateway/security/trust_manager.py
- [[dot-get_trust()]] - code - gateway/security/trust_manager.py
- [[dot-is_action_allowed()]] - code - gateway/security/trust_manager.py
- [[dot-is_tool_allowed()_1]] - code - gateway/security/trust_manager.py
- [[dot-record_failure()]] - code - gateway/security/trust_manager.py
- [[dot-record_success()]] - code - gateway/security/trust_manager.py
- [[dot-record_violation()]] - code - gateway/security/trust_manager.py
- [[dot-register_agent()]] - code - gateway/security/trust_manager.py
- [[dot-test_basic_can_read()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_custom_points()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_default_config()_7]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_demotion_on_violations()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_failure_decreases_score()_1]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_get_trust_registered()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_get_trust_unregistered()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_hermes_registered_with_standard_trust()]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[dot-test_history_empty_for_new_agent()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_history_recorded()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_promotion_on_threshold()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_propagation_limited_to_max_depth()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_register_idempotent()_1]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_register_new_agent()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_score_floor_at_zero()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_success_increases_score()_1]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_thresholds_populated()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_trust_level_ordering()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_unregistered_denied()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_untrusted_limited()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_violation_severe_penalty()]] - code - gateway/tests/test_trust_manager.py
- [[Agent should be demoted on violations.]] - rationale - gateway/tests/test_trust_manager.py
- [[Agent should be promoted when score crosses threshold.]] - rationale - gateway/tests/test_trust_manager.py
- [[Apply time-based decay to score.]] - rationale - gateway/security/trust_manager.py
- [[Check if an agent's trust level allows a given action.]] - rationale - gateway/security/trust_manager.py
- [[Check the progressive ladder's threshold for promotion to target_level.]] - rationale - gateway/security/trust_manager.py
- [[Config with strict thresholds.]] - rationale - gateway/tests/test_trust_manager.py
- [[Convert score to trust level based on thresholds.]] - rationale - gateway/security/trust_manager.py
- [[Create a temporary trust database.]] - rationale - gateway/tests/test_trust_manager.py
- [[Create a trust manager with temp DB.]] - rationale - gateway/tests/test_trust_manager.py
- [[Depth-2 propagation A → B → C but NOT C → D when max_depth=2.]] - rationale - gateway/tests/test_cross_bot_trust_ledger.py
- [[Drop an agent one trust level immediately (severe violations).]] - rationale - gateway/security/trust_manager.py
- [[Get current trust level and score for an agent.]] - rationale - gateway/security/trust_manager.py
- [[IntEnum_5]] - code
- [[Per-level tool gate from the progressive trust ladder. Tri-state TrueFalse…]] - rationale - gateway/security/trust_manager.py
- [[RT-N3 After seeding, hermes trust level is STANDARD (matching lifespan.py).]] - rationale - gateway/tests/test_security_regressions_v1_2.py
- [[RT-N3 lifespan.py seeds 'hermes' with STANDARD trust. Verifies the seeding…]] - rationale - gateway/tests/test_security_regressions_v1_2.py
- [[Record a failedblocked action, decreasing trust.]] - rationale - gateway/security/trust_manager.py
- [[Record a security violation, significantly decreasing trust. With a progressive…]] - rationale - gateway/security/trust_manager.py
- [[Record a successful action, increasing trust.]] - rationale - gateway/security/trust_manager.py
- [[Register a new agent with initial trust.]] - rationale - gateway/security/trust_manager.py
- [[Score should not go below 0.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test agent registration and initial trust.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test configuration options.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test earning and losing trust.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test that actions are gated by trust level.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test trust history tracking.]] - rationale - gateway/tests/test_trust_manager.py
- [[Test trust level hierarchy and thresholds.]] - rationale - gateway/tests/test_trust_manager.py
- [[TestActionGating]] - code - gateway/tests/test_trust_manager.py
- [[TestAgentRegistration]] - code - gateway/tests/test_trust_manager.py
- [[TestConfig_1]] - code - gateway/tests/test_trust_manager.py
- [[TestHermesTrustSeeding]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[TestHistory]] - code - gateway/tests/test_trust_manager.py
- [[TestTrustLevels_1]] - code - gateway/tests/test_trust_manager.py
- [[TestTrustProgression]] - code - gateway/tests/test_trust_manager.py
- [[Tests for Progressive Trust System.]] - rationale - gateway/tests/test_trust_manager.py
- [[Trust manager starting at untrusted.]] - rationale - gateway/tests/test_trust_manager.py
- [[TrustConfig]] - code - gateway/security/trust_manager.py
- [[TrustLevel_1]] - code - gateway/security/trust_manager.py
- [[fixture_137]] - code
- [[manager()_4]] - code - gateway/tests/test_trust_manager.py
- [[strict_config()_3]] - code - gateway/tests/test_trust_manager.py
- [[strict_manager()]] - code - gateway/tests/test_trust_manager.py
- [[test_trust_manager.py]] - code - gateway/tests/test_trust_manager.py
- [[trust_db()]] - code - gateway/tests/test_trust_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TrustLevel
SORT file.name ASC
```

## Connections to other communities
- 28 edges to [[_COMMUNITY_TrustManager]]
- 13 edges to [[_COMMUNITY_ProgressiveTrustConfig]]
- 9 edges to [[_COMMUNITY_PromptGuard]]
- 7 edges to [[_COMMUNITY_test_cross_bot_trust_ledger.py]]
- 3 edges to [[_COMMUNITY_SecurityPipeline]]
- 2 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 2 edges to [[_COMMUNITY_test_e2e_watchtower.py]]
- 2 edges to [[_COMMUNITY_AgentRegistry]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_test_e2e.py]]
- 2 edges to [[_COMMUNITY_UserSessionManager]]
- 1 edge to [[_COMMUNITY_TestCrossBotTrustPivot]]

## Top bridge nodes
- [[TrustLevel_1]] - degree 41, connects to 8 communities
- [[TrustConfig]] - degree 38, connects to 8 communities
- [[test_trust_manager.py]] - degree 16, connects to 2 communities
- [[dot-record_violation()]] - degree 6, connects to 2 communities
- [[dot-__init__()_220]] - degree 5, connects to 2 communities
