---
type: community
members: 54
---

# GroupConfig

**Members:** 54 nodes

## Members
- [[dot-coerce_members()]] - code - gateway/security/group_config.py
- [[dot-is_admin()]] - code - gateway/security/group_config.py
- [[dot-is_member()]] - code - gateway/security/group_config.py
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
- [[BaseModel_2]] - code
- [[Calling persist_user_collab_mode twice updates the stored value.]] - rationale - gateway/tests/test_group_config.py
- [[GroupConfig]] - code - gateway/security/group_config.py
- [[Per-user collab_mode override persists to group_overrides.json and takes…]] - rationale - gateway/tests/test_group_config.py
- [[Per-user override beats group-derived collab_mode.]] - rationale - gateway/tests/test_group_config.py
- [[TestAdminChecks]] - code - gateway/tests/test_group_config.py
- [[TestCollabMode]] - code - gateway/tests/test_group_config.py
- [[TestGroupSafeResponsePrefix]] - code - gateway/tests/test_group_config.py
- [[TestMembershipQueries]] - code - gateway/tests/test_group_config.py
- [[TestProjectQueries]] - code - gateway/tests/test_group_config.py
- [[TestTeamsConfigParsing]] - code - gateway/tests/test_group_config.py
- [[TestUserCollabModeOverride]] - code - gateway/tests/test_group_config.py
- [[Tests for group_config.py — V9-4A TeamsConfig, GroupConfig, ProjectConfig.]] - rationale - gateway/tests/test_group_config.py
- [[Without a per-user override, group-derived mode is returned.]] - rationale - gateway/tests/test_group_config.py
- [[__user_overrides__ key must not be treated as a group_id.]] - rationale - gateway/tests/test_group_config.py
- [[field_validator]] - code
- [[fixture_20]] - code
- [[persist_user_collab_mode writes under __user_overrides__ key.]] - rationale - gateway/tests/test_group_config.py
- [[teams()]] - code - gateway/tests/test_group_config.py
- [[test_group_config.py]] - code - gateway/tests/test_group_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/GroupConfig
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_RBACConfig]]
- 5 edges to [[_COMMUNITY_test_collaborator_responses.py]]
- 5 edges to [[_COMMUNITY_Role]]
- 2 edges to [[_COMMUNITY_socrouter.py]]

## Top bridge nodes
- [[GroupConfig]] - degree 18, connects to 4 communities
- [[test_group_config.py]] - degree 13, connects to 2 communities
- [[BaseModel_2]] - degree 3, connects to 2 communities
- [[TestUserCollabModeOverride]] - degree 8, connects to 1 community
- [[TestTeamsConfigParsing]] - degree 5, connects to 1 community
