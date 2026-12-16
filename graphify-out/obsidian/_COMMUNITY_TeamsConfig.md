---
type: community
members: 65
---

# TeamsConfig

**Members:** 65 nodes

## Members
- [[dot-coerce_members()]] - code - gateway/security/group_config.py
- [[dot-get_all_member_ids()]] - code - gateway/security/group_config.py
- [[dot-get_group_safe_response_prefix()]] - code - gateway/security/group_config.py
- [[dot-get_user_collab_mode()]] - code - gateway/security/group_config.py
- [[dot-get_user_groups()]] - code - gateway/security/group_config.py
- [[dot-get_user_projects()]] - code - gateway/security/group_config.py
- [[dot-is_admin()]] - code - gateway/security/group_config.py
- [[dot-is_group_admin()]] - code - gateway/security/group_config.py
- [[dot-is_member()]] - code - gateway/security/group_config.py
- [[dot-matches_topic()]] - code - gateway/security/group_config.py
- [[dot-model_post_init()]] - code - gateway/security/group_config.py
- [[dot-normalise_topics()]] - code - gateway/security/group_config.py
- [[dot-test_empty_prefix_string_not_returned()]] - code - gateway/tests/test_group_config.py
- [[dot-test_empty_teams_parses()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_all_member_ids()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_user_groups_member()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_user_groups_multi_group()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_user_groups_non_member()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_user_projects_member()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_user_projects_non_member()]] - code - gateway/tests/test_group_config.py
- [[dot-test_group_config_safe_response_prefix_field()]] - code - gateway/tests/test_group_config.py
- [[dot-test_group_config_safe_response_prefix_set()]] - code - gateway/tests/test_group_config.py
- [[dot-test_is_group_admin_correct()]] - code - gateway/tests/test_group_config.py
- [[dot-test_is_group_admin_unknown_group()]] - code - gateway/tests/test_group_config.py
- [[dot-test_is_group_admin_wrong_user()]] - code - gateway/tests/test_group_config.py
- [[dot-test_local_only_mode()]] - code - gateway/tests/test_group_config.py
- [[dot-test_no_duplicate_projects()]] - code - gateway/tests/test_group_config.py
- [[dot-test_no_prefix_by_default()]] - code - gateway/tests/test_group_config.py
- [[dot-test_parses_groups()]] - code - gateway/tests/test_group_config.py
- [[dot-test_parses_projects()]] - code - gateway/tests/test_group_config.py
- [[dot-test_prefix_not_returned_for_non_member()]] - code - gateway/tests/test_group_config.py
- [[dot-test_prefix_returned_for_member()]] - code - gateway/tests/test_group_config.py
- [[dot-test_project_scoped_mode()]] - code - gateway/tests/test_group_config.py
- [[dot-test_unknown_user_returns_local_only()]] - code - gateway/tests/test_group_config.py
- [[dot-test_unknown_user_returns_none()]] - code - gateway/tests/test_group_config.py
- [[dot-validate_mode()]] - code - gateway/security/group_config.py
- [[A project defines a scoped focus area for a team.]] - rationale - gateway/security/group_config.py
- [[A team group with members, admin, projects, and collab mode.]] - rationale - gateway/security/group_config.py
- [[BaseModel_3]] - code
- [[GroupConfig]] - code - gateway/security/group_config.py
- [[Merge group_overrides.json additions into the in-memory TeamsConfig.]] - rationale - gateway/security/group_config.py
- [[ProjectConfig]] - code - gateway/security/group_config.py
- [[Return True if any focus_topic appears in the text (case-insensitive).]] - rationale - gateway/security/group_config.py
- [[Return all groups the user belongs to.]] - rationale - gateway/security/group_config.py
- [[Return all projects accessible to the user via group membership.]] - rationale - gateway/security/group_config.py
- [[Return deduplicated list of all user IDs across all groups.]] - rationale - gateway/security/group_config.py
- [[Return the effective collab_mode for a user. Resolution order 1. Per-user…]] - rationale - gateway/security/group_config.py
- [[Return the safe_response_prefix for the first group that the user belongs to…]] - rationale - gateway/security/group_config.py
- [[TeamsConfig]] - code - gateway/security/group_config.py
- [[TestAdminChecks]] - code - gateway/tests/test_group_config.py
- [[TestCollabMode]] - code - gateway/tests/test_group_config.py
- [[TestGroupSafeResponsePrefix]] - code - gateway/tests/test_group_config.py
- [[TestMembershipQueries]] - code - gateway/tests/test_group_config.py
- [[TestProjectQueries]] - code - gateway/tests/test_group_config.py
- [[TestTeamsConfigParsing]] - code - gateway/tests/test_group_config.py
- [[Tests for group_config.py — V9-4A TeamsConfig, GroupConfig, ProjectConfig.]] - rationale - gateway/tests/test_group_config.py
- [[Top-level teams configuration parsed from agentshroud.yaml `teams` section.]] - rationale - gateway/security/group_config.py
- [[_apply_persisted_overrides()]] - code - gateway/security/group_config.py
- [[field_validator]] - code
- [[fixture_25]] - code
- [[fixture_26]] - code
- [[project()]] - code - gateway/tests/test_collaborator_responses.py
- [[teams()]] - code - gateway/tests/test_collaborator_responses.py
- [[teams()_1]] - code - gateway/tests/test_group_config.py
- [[test_group_config.py]] - code - gateway/tests/test_group_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TeamsConfig
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_test_collaborator_responses.py]]
- 7 edges to [[_COMMUNITY_SharedMemoryManager]]
- 6 edges to [[_COMMUNITY_telegram_proxy.py]]
- 4 edges to [[_COMMUNITY_GroupWorkspaceManager]]
- 3 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 3 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 2 edges to [[_COMMUNITY_socrouter.py]]
- 2 edges to [[_COMMUNITY_PrivacyPolicyEnforcer]]
- 2 edges to [[_COMMUNITY_GroupRoleResolver]]
- 2 edges to [[_COMMUNITY_TestUserCollabModeOverride]]
- 1 edge to [[_COMMUNITY_RBACConfig]]

## Top bridge nodes
- [[TeamsConfig]] - degree 40, connects to 10 communities
- [[GroupConfig]] - degree 18, connects to 3 communities
- [[test_group_config.py]] - degree 13, connects to 2 communities
- [[ProjectConfig]] - degree 10, connects to 2 communities
- [[_apply_persisted_overrides()]] - degree 5, connects to 1 community
