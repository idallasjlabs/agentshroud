---
type: community
members: 53
---

# ResourceGuard

**Members:** 53 nodes

## Members
- [[.coerce_members()]] - code - gateway/security/group_config.py
- [[.get_all_member_ids()]] - code - gateway/security/group_config.py
- [[.get_group_safe_response_prefix()]] - code - gateway/security/group_config.py
- [[.get_user_collab_mode()]] - code - gateway/security/group_config.py
- [[.get_user_groups()]] - code - gateway/security/group_config.py
- [[.get_user_projects()]] - code - gateway/security/group_config.py
- [[.is_admin()]] - code - gateway/security/group_config.py
- [[.is_group_admin()]] - code - gateway/security/group_config.py
- [[.is_member()]] - code - gateway/security/group_config.py
- [[.model_post_init()_1]] - code - gateway/security/group_config.py
- [[.test_empty_prefix_string_not_returned()]] - code - gateway/tests/test_group_config.py
- [[.test_empty_teams_parses()]] - code - gateway/tests/test_group_config.py
- [[.test_get_all_member_ids()]] - code - gateway/tests/test_group_config.py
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
- [[.test_prefix_not_returned_for_non_member()]] - code - gateway/tests/test_group_config.py
- [[.test_prefix_returned_for_member()]] - code - gateway/tests/test_group_config.py
- [[.test_project_scoped_mode()]] - code - gateway/tests/test_group_config.py
- [[.test_unknown_user_returns_local_only()]] - code - gateway/tests/test_group_config.py
- [[.test_unknown_user_returns_none()]] - code - gateway/tests/test_group_config.py
- [[.validate_mode()]] - code - gateway/security/group_config.py
- [[A team group with members, admin, projects, and collab mode.]] - rationale - gateway/security/group_config.py
- [[GroupConfig]] - code - gateway/security/group_config.py
- [[Merge group_overrides.json additions into the in-memory TeamsConfig.]] - rationale - gateway/security/group_config.py
- [[Return all groups the user belongs to.]] - rationale - gateway/security/group_config.py
- [[Return all projects accessible to the user via group membership.]] - rationale - gateway/security/group_config.py
- [[Return deduplicated list of all user IDs across all groups.]] - rationale - gateway/security/group_config.py
- [[Return the effective collab_mode for a user.          Resolution order]] - rationale - gateway/security/group_config.py
- [[Return the safe_response_prefix for the first group that the user belongs to]] - rationale - gateway/security/group_config.py
- [[TeamsConfig]] - code - gateway/security/group_config.py
- [[TestAdminChecks]] - code - gateway/tests/test_group_config.py
- [[TestCollabMode]] - code - gateway/tests/test_group_config.py
- [[TestGroupSafeResponsePrefix]] - code - gateway/tests/test_group_config.py
- [[TestMembershipQueries]] - code - gateway/tests/test_group_config.py
- [[TestProjectQueries]] - code - gateway/tests/test_group_config.py
- [[TestTeamsConfigParsing]] - code - gateway/tests/test_group_config.py
- [[Top-level teams configuration parsed from agentshroud.yaml `teams` section.]] - rationale - gateway/security/group_config.py
- [[_apply_persisted_overrides()]] - code - gateway/security/group_config.py
- [[teams()_1]] - code - gateway/tests/test_group_config.py
- [[test_group_config.py]] - code - gateway/tests/test_group_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ResourceGuard
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_HTTPConnectProxy]]
- 11 edges to [[_COMMUNITY_RBACConfig]]
- 11 edges to [[_COMMUNITY_Enum]]
- 10 edges to [[_COMMUNITY_Security Module Inventory]]
- 6 edges to [[_COMMUNITY_EgressFilterConfig]]
- 6 edges to [[_COMMUNITY_CronStateMonitor]]
- 5 edges to [[_COMMUNITY_setup-https-proxy.js]]
- 5 edges to [[_COMMUNITY_DifferentialPIIDetector]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_PipelineAction]]
- 2 edges to [[_COMMUNITY_GSDE&G Skills Reference Guide]]
- 2 edges to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_KillSwitchMonitor]]
- 1 edge to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_chatbotmain.py]]
- 1 edge to [[_COMMUNITY_Applies to Claude Code (primary) · Gemini CLI (]]
- 1 edge to [[_COMMUNITY_REQUIRED NOTES — PRODUCE EVERY ONE OF THESE]]
- 1 edge to [[_COMMUNITY_SOCWebSocketHandler]]

## Top bridge nodes
- [[TeamsConfig]] - degree 85, connects to 17 communities
- [[GroupConfig]] - degree 28, connects to 4 communities
- [[test_group_config.py]] - degree 8, connects to 1 community
- [[_apply_persisted_overrides()]] - degree 5, connects to 1 community
- [[.get_user_projects()]] - degree 4, connects to 1 community