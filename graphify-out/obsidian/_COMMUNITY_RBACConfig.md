---
type: community
members: 98
---

# RBACConfig

**Members:** 98 nodes

## Members
- [[dot-__init__()_128]] - code - gateway/security/shared_memory.py
- [[dot-_is_authorized_group_writer()]] - code - gateway/security/shared_memory.py
- [[dot-append_to_group_memory()]] - code - gateway/security/shared_memory.py
- [[dot-get_all_member_ids()]] - code - gateway/security/group_config.py
- [[dot-get_group_safe_response_prefix()]] - code - gateway/security/group_config.py
- [[dot-get_user_collab_mode()]] - code - gateway/security/group_config.py
- [[dot-get_user_groups()]] - code - gateway/security/group_config.py
- [[dot-get_user_groups_by_id()]] - code - gateway/security/rbac_config.py
- [[dot-get_user_projects()]] - code - gateway/security/group_config.py
- [[dot-get_user_role()]] - code - gateway/security/rbac_config.py
- [[dot-get_users_by_role()]] - code - gateway/security/rbac_config.py
- [[dot-is_admin_or_higher()]] - code - gateway/security/rbac_config.py
- [[dot-is_collaborator_or_higher()]] - code - gateway/security/rbac_config.py
- [[dot-is_group_admin()_1]] - code - gateway/security/group_config.py
- [[dot-model_post_init()]] - code - gateway/security/group_config.py
- [[dot-set_user_role()]] - code - gateway/security/rbac_config.py
- [[dot-test_append_to_group_memory()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_append_to_user_memory()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_empty_author_is_denied()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_get_group_memory_empty_initially()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_get_user_memory_returns_string()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_hermes_dashboard_forwarder_bind_address_is_documented()]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[dot-test_hermes_registered_with_standard_trust()]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[dot-test_member_authorized()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_missing_rbac_is_denied()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_multiple_appends_accumulate()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_topic_scoped_excludes_non_matching_project_scoped_group()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_topic_scoped_includes_local_only_group()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_topic_scoped_returns_matching_group()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_user_memory_isolated_between_users()]] - code - gateway/tests/test_shared_memory.py
- [[dot-wire_teams_config()]] - code - gateway/security/rbac_config.py
- [[An emptyNone author is never authorized.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[Append a timestamped entry to the group shared memory file. Authorization…]] - rationale - gateway/security/shared_memory.py
- [[BT-M1 The Hermes TCP dashboard forwarder (port 9119) binds on 0.0.0.0. This is…]] - rationale - gateway/tests/test_security_regressions_v1_2.py
- [[BT-M1 Verify the forwarder bind address — currently 0.0.0.0 (accepted risk).]] - rationale - gateway/tests/test_security_regressions_v1_2.py
- [[Check if user has admin privileges or higher.]] - rationale - gateway/security/rbac_config.py
- [[Check if user has collaborator privileges or higher.]] - rationale - gateway/security/rbac_config.py
- [[Configuration for Role-Based Access Control.]] - rationale - gateway/security/rbac_config.py
- [[Get all users with a specific role.]] - rationale - gateway/security/rbac_config.py
- [[Get role for a user ID.]] - rationale - gateway/security/rbac_config.py
- [[Group Shared Memory Manager (v0.9.0 Tranche 1) Provides a high-level API for…]] - rationale - gateway/security/shared_memory.py
- [[Group workspace manager — SCRUM-67 WS-A. Turns a Telegram GROUP into a shared…]] - rationale - gateway/security/group_workspace.py
- [[High-level shared-memory API wrapping UserSessionManager storage.]] - rationale - gateway/security/shared_memory.py
- [[Isolated temporary workspace for session manager.]] - rationale - gateway/tests/test_security_regressions_v1_2.py
- [[Merge group membership and admin IDs from TeamsConfig into RBAC. Called from…]] - rationale - gateway/security/rbac_config.py
- [[Merge group_overrides.json additions into the in-memory TeamsConfig.]] - rationale - gateway/security/group_config.py
- [[No RBAC principal → cannot authorize → deny (fail-closed).]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[RBACConfig]] - code - gateway/security/rbac_config.py
- [[RT-N3 After seeding, hermes trust level is STANDARD (matching lifespan.py).]] - rationale - gateway/tests/test_security_regressions_v1_2.py
- [[RT-N3 lifespan.py seeds 'hermes' with STANDARD trust. Verifies the seeding…]] - rationale - gateway/tests/test_security_regressions_v1_2.py
- [[Return True if ``author_id`` may WRITE to ``group_id`` shared memory. RT-5…]] - rationale - gateway/security/shared_memory.py
- [[Return all groups the user belongs to.]] - rationale - gateway/security/group_config.py
- [[Return all projects accessible to the user via group membership.]] - rationale - gateway/security/group_config.py
- [[Return deduplicated list of all user IDs across all groups.]] - rationale - gateway/security/group_config.py
- [[Return member IDs of a group, or empty list if no teams config.]] - rationale - gateway/security/rbac_config.py
- [[Return the effective collab_mode for a user. Resolution order 1. Per-user…]] - rationale - gateway/security/group_config.py
- [[Return the safe_response_prefix for the first group that the user belongs to…]] - rationale - gateway/security/group_config.py
- [[Set role for a user ID (owner-only operation).]] - rationale - gateway/security/rbac_config.py
- [[SharedMemoryManager]] - code - gateway/security/shared_memory.py
- [[TDD — WS-E finding RT-5 (HIGH) shared-memory write access control. Before this…]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[TDD — Workstream A (v1.2.0) Group memory namespace isolation. Tests that -…]] - rationale - gateway/tests/test_group_isolation.py
- [[TeamsConfig]] - code - gateway/security/group_config.py
- [[TestAuthorizationHelper]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[TestGroupMemoryReadWrite]] - code - gateway/tests/test_shared_memory.py
- [[TestHermesDashboardForwarderBinding]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[TestHermesTrustSeeding]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[TestTopicScopedMemory]] - code - gateway/tests/test_shared_memory.py
- [[TestUserPrivateMemory]] - code - gateway/tests/test_shared_memory.py
- [[Tests for gatewaysecurityshared_memory.py — V9-T1 Group shared memory +…]] - rationale - gateway/tests/test_shared_memory.py
- [[Top-level teams configuration parsed from agentshroud.yaml `teams` section.]] - rationale - gateway/security/group_config.py
- [[_apply_persisted_overrides()]] - code - gateway/security/group_config.py
- [[fixture_72]] - code
- [[fixture_73]] - code
- [[fixture_74]] - code
- [[fixture_75]] - code
- [[group_workspace.py]] - code - gateway/security/group_workspace.py
- [[rbac()]] - code - gateway/tests/test_group_isolation.py
- [[rbac()_1]] - code - gateway/tests/test_shared_memory.py
- [[rbac()_2]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[session_manager()_1]] - code - gateway/tests/test_group_isolation.py
- [[session_manager()_2]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[session_manager()_3]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[session_mgr()]] - code - gateway/tests/test_shared_memory.py
- [[shared_memory()]] - code - gateway/tests/test_group_isolation.py
- [[shared_memory()_1]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[shared_memory.py]] - code - gateway/security/shared_memory.py
- [[smm()]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[smm()_1]] - code - gateway/tests/test_shared_memory.py
- [[teams()_1]] - code - gateway/tests/test_group_isolation.py
- [[test_group_isolation.py]] - code - gateway/tests/test_group_isolation.py
- [[test_security_regressions_v1_2.py]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[test_shared_memory.py]] - code - gateway/tests/test_shared_memory.py
- [[test_shared_memory_write_acl.py]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[tmp_workspace()]] - code - gateway/tests/test_group_isolation.py
- [[tmp_workspace()_1]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[tmp_workspace()_2]] - code - gateway/tests/test_shared_memory.py
- [[trust_manager()_1]] - code - gateway/tests/test_security_regressions_v1_2.py
- [[v1.2.0 Security Regression Tests Every test in this file corresponds to a…]] - rationale - gateway/tests/test_security_regressions_v1_2.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/RBACConfig
SORT file.name ASC
```

## Connections to other communities
- 25 edges to [[_COMMUNITY_Role]]
- 17 edges to [[_COMMUNITY_UserSessionManager]]
- 13 edges to [[_COMMUNITY_GroupWorkspaceManager]]
- 11 edges to [[_COMMUNITY_TestPrivateContentDetection]]
- 7 edges to [[_COMMUNITY_GroupConfig]]
- 6 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 6 edges to [[_COMMUNITY_socrouter.py]]
- 5 edges to [[_COMMUNITY_MCPPolicyEngine]]
- 5 edges to [[_COMMUNITY_PrivacyPolicyEnforcer]]
- 5 edges to [[_COMMUNITY_GroupRoleResolver]]
- 5 edges to [[_COMMUNITY_test_tool_acl.py]]
- 4 edges to [[_COMMUNITY_test_collaborator_responses.py]]
- 4 edges to [[_COMMUNITY_AgentRegistry]]
- 3 edges to [[_COMMUNITY_test_mcp_proxy.py]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_SecurityPipeline]]
- 2 edges to [[_COMMUNITY_GroupRegistry]]
- 2 edges to [[_COMMUNITY_TrustLevel]]
- 2 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 2 edges to [[_COMMUNITY_ContributorManager]]
- 2 edges to [[_COMMUNITY_run]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_test_soc_bots.py]]
- 1 edge to [[_COMMUNITY_TestGroupMemoryWriteACL]]
- 1 edge to [[_COMMUNITY_TestGroupMemoryNamespaceIsolation]]
- 1 edge to [[_COMMUNITY_TestCrossBotTrustPivot]]
- 1 edge to [[_COMMUNITY_TestHermesEgressAllowlist]]
- 1 edge to [[_COMMUNITY_TestGroupMemoryInvisibleFromDM]]
- 1 edge to [[_COMMUNITY_TestUserMemoryWriteACL]]
- 1 edge to [[_COMMUNITY_TestBotIdIsolationInSharedMemory]]
- 1 edge to [[_COMMUNITY_TestMergedMemory]]
- 1 edge to [[_COMMUNITY_TestWriteFailurePath]]
- 1 edge to [[_COMMUNITY_TestHermesDashboardBridgeReachability]]
- 1 edge to [[_COMMUNITY_TestSessionPathSeparation]]
- 1 edge to [[_COMMUNITY_TestCollaboratorPersistence]]
- 1 edge to [[_COMMUNITY_deep_security_test]]
- 1 edge to [[_COMMUNITY_ForwardRequest]]
- 1 edge to [[_COMMUNITY_PIIConfig]]
- 1 edge to [[_COMMUNITY_test_e2e_proxy.py]]
- 1 edge to [[_COMMUNITY_socmodels.py]]
- 1 edge to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_ToolACLEnforcer]]

## Top bridge nodes
- [[RBACConfig]] - degree 85, connects to 27 communities
- [[test_security_regressions_v1_2.py]] - degree 19, connects to 9 communities
- [[TeamsConfig]] - degree 40, connects to 8 communities
- [[test_group_isolation.py]] - degree 20, connects to 5 communities
- [[test_shared_memory_write_acl.py]] - degree 16, connects to 5 communities
