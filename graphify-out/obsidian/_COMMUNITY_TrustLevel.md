---
type: community
members: 90
---

# TrustLevel

**Members:** 90 nodes

## Members
- [[dot-__init__()_102]] - code - gateway/security/trust_manager.py
- [[dot-__post_init__()_3]] - code - gateway/security/trust_manager.py
- [[dot-_apply_decay()]] - code - gateway/security/trust_manager.py
- [[dot-_force_demotion()]] - code - gateway/security/trust_manager.py
- [[dot-_init_db()_2]] - code - gateway/security/trust_manager.py
- [[dot-_promotion_allowed()]] - code - gateway/security/trust_manager.py
- [[dot-_score_to_level()]] - code - gateway/security/trust_manager.py
- [[dot-_shared_tm()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-_update_score()]] - code - gateway/security/trust_manager.py
- [[dot-build_full_mesh()]] - code - gateway/security/cross_bot_trust_ledger.py
- [[dot-get_trust()]] - code - gateway/security/trust_manager.py
- [[dot-is_action_allowed()]] - code - gateway/security/trust_manager.py
- [[dot-is_tool_allowed()]] - code - gateway/security/trust_manager.py
- [[dot-record_failure()]] - code - gateway/security/trust_manager.py
- [[dot-record_success()]] - code - gateway/security/trust_manager.py
- [[dot-record_violation()]] - code - gateway/security/trust_manager.py
- [[dot-register_agent()]] - code - gateway/security/trust_manager.py
- [[dot-test_adding_a_fourth_bot_extends_the_mesh_to_everyone()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_basic_can_read()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_custom_points()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_default_config()_4]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_demotion_on_violations()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_empty_bot_list_does_not_raise()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_every_bot_shares_the_same_trust_manager()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_failure_decreases_score()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_get_trust_registered()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_get_trust_unregistered()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_history_empty_for_new_agent()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_history_recorded()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_incident_on_one_bot_propagates_to_all_mesh_peers()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_promotion_on_threshold()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_propagation_limited_to_max_depth()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_register_idempotent()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_register_new_agent()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_score_floor_at_zero()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_single_bot_has_no_peers_and_does_not_raise()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_success_increases_score()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_three_bots_form_a_full_mesh()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_thresholds_populated()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_trust_level_ordering()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_two_bots_are_mutual_peers()]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[dot-test_unregistered_denied()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_untrusted_limited()]] - code - gateway/tests/test_trust_manager.py
- [[dot-test_violation_severe_penalty()]] - code - gateway/tests/test_trust_manager.py
- [[Agent should be demoted on violations.]] - rationale - gateway/tests/test_trust_manager.py
- [[Agent should be promoted when score crosses threshold.]] - rationale - gateway/tests/test_trust_manager.py
- [[Apply time-based decay to score.]] - rationale - gateway/security/trust_manager.py
- [[Build a ledger where every bot in bot_ids is a mutual peer of every other…]] - rationale - gateway/security/cross_bot_trust_ledger.py
- [[Check if an agent's trust level allows a given action.]] - rationale - gateway/security/trust_manager.py
- [[Check the progressive ladder's threshold for promotion to target_level.]] - rationale - gateway/security/trust_manager.py
- [[Config with strict thresholds.]] - rationale - gateway/tests/test_trust_manager.py
- [[Convert score to trust level based on thresholds.]] - rationale - gateway/security/trust_manager.py
- [[Create a temporary trust database.]] - rationale - gateway/tests/test_trust_manager.py
- [[Create a trust manager with temp DB.]] - rationale - gateway/tests/test_trust_manager.py
- [[Depth-2 propagation A → B → C but NOT C → D when max_depth=2.]] - rationale - gateway/tests/test_cross_bot_trust_ledger.py
- [[Drop an agent one trust level immediately (severe violations).]] - rationale - gateway/security/trust_manager.py
- [[End-to-end a real incident on bot A decays trust on bots B and C in a 3-bot…]] - rationale - gateway/tests/test_cross_bot_trust_ledger.py
- [[Get current trust level and score for an agent.]] - rationale - gateway/security/trust_manager.py
- [[IntEnum_2]] - code
- [[Per-level tool gate from the progressive trust ladder. Tri-state TrueFalse…]] - rationale - gateway/security/trust_manager.py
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
- [[TestBuildFullMesh]] - code - gateway/tests/test_cross_bot_trust_ledger.py
- [[TestConfig_1]] - code - gateway/tests/test_trust_manager.py
- [[TestHistory]] - code - gateway/tests/test_trust_manager.py
- [[TestTrustLevels]] - code - gateway/tests/test_trust_manager.py
- [[TestTrustProgression]] - code - gateway/tests/test_trust_manager.py
- [[Tests for Progressive Trust System.]] - rationale - gateway/tests/test_trust_manager.py
- [[The exact scenario the user asked for add a 4th bot and it just works.]] - rationale - gateway/tests/test_cross_bot_trust_ledger.py
- [[Trust manager starting at untrusted.]] - rationale - gateway/tests/test_trust_manager.py
- [[TrustConfig]] - code - gateway/security/trust_manager.py
- [[TrustLevel]] - code - gateway/security/trust_manager.py
- [[build_full_mesh N-agent-scalable topology construction. Adding a 3rd4thNth…]] - rationale - gateway/tests/test_cross_bot_trust_ledger.py
- [[fixture_60]] - code
- [[manager()_1]] - code - gateway/tests/test_trust_manager.py
- [[strict_config()]] - code - gateway/tests/test_trust_manager.py
- [[strict_manager()]] - code - gateway/tests/test_trust_manager.py
- [[test_trust_manager.py]] - code - gateway/tests/test_trust_manager.py
- [[trust_db()]] - code - gateway/tests/test_trust_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TrustLevel
SORT file.name ASC
```

## Connections to other communities
- 34 edges to [[_COMMUNITY_TrustManager]]
- 16 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 4 edges to [[_COMMUNITY_SecurityPipeline]]
- 4 edges to [[_COMMUNITY_test_redteam_probes.py]]
- 4 edges to [[_COMMUNITY_TestTrustManager]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 2 edges to [[_COMMUNITY_test_e2e_watchtower.py]]
- 2 edges to [[_COMMUNITY_ContainerSnapshot]]
- 2 edges to [[_COMMUNITY_test_e2e.py]]
- 2 edges to [[_COMMUNITY_test_security_integration.py]]
- 2 edges to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_TestCrossBotTrustPivot]]

## Top bridge nodes
- [[TrustLevel]] - degree 41, connects to 9 communities
- [[TrustConfig]] - degree 38, connects to 8 communities
- [[dot-build_full_mesh()]] - degree 12, connects to 3 communities
- [[test_trust_manager.py]] - degree 16, connects to 2 communities
- [[dot-record_violation()]] - degree 6, connects to 2 communities
