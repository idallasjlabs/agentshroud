---
type: community
members: 74
---

# TestPathIsolationManager

**Members:** 74 nodes

## Members
- [[.coerce_members()]] - code - gateway/security/group_config.py
- [[.get_group_safe_response_prefix()]] - code - gateway/security/group_config.py
- [[.get_user_collab_mode()]] - code - gateway/security/group_config.py
- [[.get_user_groups()]] - code - gateway/security/group_config.py
- [[.get_user_projects()]] - code - gateway/security/group_config.py
- [[.is_admin()]] - code - gateway/security/group_config.py
- [[.is_group_admin()]] - code - gateway/security/group_config.py
- [[.is_member()]] - code - gateway/security/group_config.py
- [[.test_apply_persisted_overrides_skips_user_overrides_key()]] - code - gateway/tests/test_group_config.py
- [[.test_empty_prefix_string_not_returned()]] - code - gateway/tests/test_group_config.py
- [[.test_empty_teams_parses()]] - code - gateway/tests/test_group_config.py
- [[.test_get_all_member_ids()]] - code - gateway/tests/test_group_config.py
- [[.test_get_user_collab_mode_falls_back_to_group()]] - code - gateway/tests/test_group_config.py
- [[.test_get_user_groups_member()]] - code - gateway/tests/test_group_config.py
- [[.test_get_user_groups_multi_group()]] - code - gateway/tests/test_group_config.py
- [[.test_get_user_groups_non_member()]] - code - gateway/tests/test_group_config.py
- [[.test_get_user_projects_member()]] - code - gateway/tests/test_group_config.py
- [[.test_get_user_projects_non_member()]] - code - gateway/tests/test_group_config.py
- [[.test_group_config_safe_response_prefix_field()]] - code - gateway/tests/test_group_config.py
- [[.test_group_config_safe_response_prefix_set()]] - code - gateway/tests/test_group_config.py
- [[.test_is_group_admin_correct()]] - code - gateway/tests/test_group_config.py
- [[.test_is_group_admin_unknown_group()]] - code - gateway/tests/test_group_config.py
- [[.test_is_group_admin_wrong_user()]] - code - gateway/tests/test_group_config.py
- [[.test_local_only_mode()]] - code - gateway/tests/test_group_config.py
- [[.test_no_duplicate_projects()]] - code - gateway/tests/test_group_config.py
- [[.test_no_prefix_by_default()]] - code - gateway/tests/test_group_config.py
- [[.test_parses_groups()]] - code - gateway/tests/test_group_config.py
- [[.test_parses_projects()]] - code - gateway/tests/test_group_config.py
- [[.test_persist_user_collab_mode()]] - code - gateway/tests/test_group_config.py
- [[.test_persist_user_collab_mode_update()]] - code - gateway/tests/test_group_config.py
- [[.test_prefix_not_returned_for_non_member()]] - code - gateway/tests/test_group_config.py
- [[.test_prefix_returned_for_member()]] - code - gateway/tests/test_group_config.py
- [[.test_project_scoped_mode()]] - code - gateway/tests/test_group_config.py
- [[.test_unknown_user_returns_local_only()]] - code - gateway/tests/test_group_config.py
- [[.test_unknown_user_returns_none()]] - code - gateway/tests/test_group_config.py
- [[.test_user_override_takes_precedence_over_group()]] - code - gateway/tests/test_group_config.py
- [[.validate_mode()]] - code - gateway/security/group_config.py
- [[A team group with members, admin, projects, and collab mode.]] - rationale - gateway/security/group_config.py
- [[Calling persist_user_collab_mode twice updates the stored value.]] - rationale - gateway/tests/test_group_config.py
- [[GroupConfig]] - code - gateway/security/group_config.py
- [[Per-user collab_mode override persists to group_overrides.json and takes     pr]] - rationale - gateway/tests/test_group_config.py
- [[Per-user override beats group-derived collab_mode.]] - rationale - gateway/tests/test_group_config.py
- [[Persist a per-user collab mode override set via the SOC dashboard.      Stored u]] - rationale - gateway/security/group_config.py
- [[Persist a runtime collab mode change for a group.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group creation so it survives container restarts.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group deletion so it survives container restarts.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group membership addition.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group membership removal.]] - rationale - gateway/security/group_config.py
- [[Return all groups the user belongs to.]] - rationale - gateway/security/group_config.py
- [[Return all projects accessible to the user via group membership.]] - rationale - gateway/security/group_config.py
- [[Return the effective collab_mode for a user.          Resolution order]] - rationale - gateway/security/group_config.py
- [[Return the safe_response_prefix for the first group that the user belongs to]] - rationale - gateway/security/group_config.py
- [[TeamsConfig_1]] - code - gateway/tests/test_group_config.py
- [[TestAdminChecks]] - code - gateway/tests/test_group_config.py
- [[TestCollabMode]] - code - gateway/tests/test_group_config.py
- [[TestGroupSafeResponsePrefix]] - code - gateway/tests/test_group_config.py
- [[TestMembershipQueries]] - code - gateway/tests/test_group_config.py
- [[TestProjectQueries]] - code - gateway/tests/test_group_config.py
- [[TestTeamsConfigParsing]] - code - gateway/tests/test_group_config.py
- [[TestUserCollabModeOverride]] - code - gateway/tests/test_group_config.py
- [[Without a per-user override, group-derived mode is returned.]] - rationale - gateway/tests/test_group_config.py
- [[__user_overrides__ key must not be treated as a group_id.]] - rationale - gateway/tests/test_group_config.py
- [[_load_overrides()]] - code - gateway/security/group_config.py
- [[_save_overrides()]] - code - gateway/security/group_config.py
- [[group_config.py]] - code - gateway/security/group_config.py
- [[persist_group_collab_mode()]] - code - gateway/security/group_config.py
- [[persist_group_create()]] - code - gateway/security/group_config.py
- [[persist_group_delete()]] - code - gateway/security/group_config.py
- [[persist_group_member_add()]] - code - gateway/security/group_config.py
- [[persist_group_member_remove()]] - code - gateway/security/group_config.py
- [[persist_user_collab_mode writes under __user_overrides__ key.]] - rationale - gateway/tests/test_group_config.py
- [[persist_user_collab_mode()]] - code - gateway/security/group_config.py
- [[teams()_1]] - code - gateway/tests/test_group_config.py
- [[test_group_config.py]] - code - gateway/tests/test_group_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestPathIsolationManager
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_ResourceGuard]]
- 17 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 14 edges to [[_COMMUNITY_AgentTarget]]
- 3 edges to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_FetchOutcome]]

## Top bridge nodes
- [[GroupConfig]] - degree 32, connects to 4 communities
- [[group_config.py]] - degree 15, connects to 3 communities
- [[persist_group_member_add()]] - degree 8, connects to 3 communities
- [[persist_group_member_remove()]] - degree 8, connects to 3 communities
- [[persist_group_collab_mode()]] - degree 8, connects to 3 communities