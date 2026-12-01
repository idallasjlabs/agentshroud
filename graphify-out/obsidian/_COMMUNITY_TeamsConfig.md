---
type: community
members: 86
---

# TeamsConfig

**Members:** 86 nodes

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
- [[dot-model_post_init()]] - code - gateway/security/group_config.py
- [[dot-normalise_topics()]] - code - gateway/security/group_config.py
- [[dot-test_apply_persisted_overrides_skips_user_overrides_key()]] - code - gateway/tests/test_group_config.py
- [[dot-test_empty_prefix_string_not_returned()]] - code - gateway/tests/test_group_config.py
- [[dot-test_empty_teams_parses()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_all_member_ids()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_user_collab_mode_falls_back_to_group()]] - code - gateway/tests/test_group_config.py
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
- [[dot-test_persist_user_collab_mode()]] - code - gateway/tests/test_group_config.py
- [[dot-test_persist_user_collab_mode_update()]] - code - gateway/tests/test_group_config.py
- [[dot-test_prefix_not_returned_for_non_member()]] - code - gateway/tests/test_group_config.py
- [[dot-test_prefix_returned_for_member()]] - code - gateway/tests/test_group_config.py
- [[dot-test_project_scoped_mode()]] - code - gateway/tests/test_group_config.py
- [[dot-test_unknown_user_returns_local_only()]] - code - gateway/tests/test_group_config.py
- [[dot-test_unknown_user_returns_none()]] - code - gateway/tests/test_group_config.py
- [[dot-test_user_override_takes_precedence_over_group()]] - code - gateway/tests/test_group_config.py
- [[dot-validate_mode()]] - code - gateway/security/group_config.py
- [[A team group with members, admin, projects, and collab mode.]] - rationale - gateway/security/group_config.py
- [[BaseModel_1]] - code
- [[Calling persist_user_collab_mode twice updates the stored value.]] - rationale - gateway/tests/test_group_config.py
- [[Group and Project configuration models for v0.9.0 Team Collaboration. Defines…]] - rationale - gateway/security/group_config.py
- [[GroupConfig]] - code - gateway/security/group_config.py
- [[Merge group_overrides.json additions into the in-memory TeamsConfig.]] - rationale - gateway/security/group_config.py
- [[Per-user collab_mode override persists to group_overrides.json and takes…]] - rationale - gateway/tests/test_group_config.py
- [[Per-user override beats group-derived collab_mode.]] - rationale - gateway/tests/test_group_config.py
- [[Persist a per-user collab mode override set via the SOC dashboard. Stored under…]] - rationale - gateway/security/group_config.py
- [[Persist a runtime collab mode change for a group.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group creation so it survives container restarts.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group deletion so it survives container restarts.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group membership addition.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group membership removal.]] - rationale - gateway/security/group_config.py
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
- [[TestUserCollabModeOverride]] - code - gateway/tests/test_group_config.py
- [[Tests for group_config.py — V9-4A TeamsConfig, GroupConfig, ProjectConfig.]] - rationale - gateway/tests/test_group_config.py
- [[Top-level teams configuration parsed from agentshroud.yaml `teams` section.]] - rationale - gateway/security/group_config.py
- [[Without a per-user override, group-derived mode is returned.]] - rationale - gateway/tests/test_group_config.py
- [[__user_overrides__ key must not be treated as a group_id.]] - rationale - gateway/tests/test_group_config.py
- [[_apply_persisted_overrides()]] - code - gateway/security/group_config.py
- [[_load_overrides()]] - code - gateway/security/group_config.py
- [[_save_overrides()]] - code - gateway/security/group_config.py
- [[field_validator]] - code
- [[fixture_12]] - code
- [[group_config.py]] - code - gateway/security/group_config.py
- [[persist_group_collab_mode()]] - code - gateway/security/group_config.py
- [[persist_group_create()]] - code - gateway/security/group_config.py
- [[persist_group_delete()]] - code - gateway/security/group_config.py
- [[persist_group_member_add()]] - code - gateway/security/group_config.py
- [[persist_group_member_remove()]] - code - gateway/security/group_config.py
- [[persist_user_collab_mode writes under __user_overrides__ key.]] - rationale - gateway/tests/test_group_config.py
- [[persist_user_collab_mode()]] - code - gateway/security/group_config.py
- [[teams()]] - code - gateway/tests/test_group_config.py
- [[test_group_config.py]] - code - gateway/tests/test_group_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TeamsConfig
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_telegram_proxy.py]]
- 14 edges to [[_COMMUNITY_socrouter.py]]
- 9 edges to [[_COMMUNITY_UserSessionManager]]
- 5 edges to [[_COMMUNITY_GroupWorkspaceManager]]
- 4 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 4 edges to [[_COMMUNITY_RBACConfig]]
- 4 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 3 edges to [[_COMMUNITY_PrivacyPolicyEnforcer]]
- 3 edges to [[_COMMUNITY_GroupRoleResolver]]
- 3 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_management.py]]

## Top bridge nodes
- [[group_config.py]] - degree 27, connects to 9 communities
- [[TeamsConfig]] - degree 40, connects to 8 communities
- [[persist_group_collab_mode()]] - degree 8, connects to 3 communities
- [[persist_group_member_add()]] - degree 8, connects to 3 communities
- [[persist_group_member_remove()]] - degree 8, connects to 3 communities
