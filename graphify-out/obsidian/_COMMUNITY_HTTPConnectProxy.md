---
type: community
members: 57
---

# HTTPConnectProxy

**Members:** 57 nodes

## Members
- [[._handle_addtogroup_command()]] - code - gateway/proxy/telegram_proxy.py
- [[._handle_groupinfo_command()]] - code - gateway/proxy/telegram_proxy.py
- [[._handle_rmfromgroup_command()]] - code - gateway/proxy/telegram_proxy.py
- [[.matches_topic()]] - code - gateway/security/group_config.py
- [[.normalise_topics()]] - code - gateway/security/group_config.py
- [[.test_addtogroup_success()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_already_member()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_collab_outside_scope_not_empty()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_collab_unavailable_not_empty()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_contains_allowed_tools()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_contains_group_and_project()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_member_sees_group()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_member_sees_project()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_no_groups_for_unknown_user()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_no_groups_not_empty()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_no_permission()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_no_projects_for_unknown_user()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_no_projects_not_empty()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_not_member()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_rmfromgroup_success()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_setmode_success_group()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_setmode_success_user()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_shows_admin()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_shows_projects()]] - code - gateway/tests/test_collaborator_responses.py
- [[.test_unknown_group()]] - code - gateway/tests/test_collaborator_responses.py
- [[A project defines a scoped focus area for a team.]] - rationale - gateway/security/group_config.py
- [[Build the system-prompt injection for project_scoped mode.]] - rationale - gateway/proxy/collaborator_responses.py
- [[Format a user's accessible projects for display.]] - rationale - gateway/proxy/collaborator_responses.py
- [[Format a user's group memberships for display.]] - rationale - gateway/proxy/collaborator_responses.py
- [[Format detailed info for a single group.]] - rationale - gateway/proxy/collaborator_responses.py
- [[Handle addtogroup user_id group_id (owner only).]] - rationale - gateway/proxy/telegram_proxy.py
- [[Handle groupinfo group_id.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Handle rmfromgroup user_id group_id (owner or group admin).]] - rationale - gateway/proxy/telegram_proxy.py
- [[ProjectConfig]] - code - gateway/security/group_config.py
- [[Return True if any focus_topic appears in the text (case-insensitive).]] - rationale - gateway/security/group_config.py
- [[TestBuildProjectContextInjection]] - code - gateway/tests/test_collaborator_responses.py
- [[TestConstantMessages]] - code - gateway/tests/test_collaborator_responses.py
- [[TestErrorFormatters]] - code - gateway/tests/test_collaborator_responses.py
- [[TestFormatGroupInfo]] - code - gateway/tests/test_collaborator_responses.py
- [[TestFormatGroupsList]] - code - gateway/tests/test_collaborator_responses.py
- [[TestFormatProjectsList]] - code - gateway/tests/test_collaborator_responses.py
- [[TestMutationFormatters]] - code - gateway/tests/test_collaborator_responses.py
- [[build_project_context_injection()]] - code - gateway/proxy/collaborator_responses.py
- [[collaborator_responses.py]] - code - gateway/proxy/collaborator_responses.py
- [[format_addtogroup_success()]] - code - gateway/proxy/collaborator_responses.py
- [[format_already_member()]] - code - gateway/proxy/collaborator_responses.py
- [[format_group_info()]] - code - gateway/proxy/collaborator_responses.py
- [[format_groups_list()]] - code - gateway/proxy/collaborator_responses.py
- [[format_no_permission()]] - code - gateway/proxy/collaborator_responses.py
- [[format_not_member()]] - code - gateway/proxy/collaborator_responses.py
- [[format_projects_list()]] - code - gateway/proxy/collaborator_responses.py
- [[format_rmfromgroup_success()]] - code - gateway/proxy/collaborator_responses.py
- [[format_setmode_success()]] - code - gateway/proxy/collaborator_responses.py
- [[format_unknown_group()]] - code - gateway/proxy/collaborator_responses.py
- [[project()]] - code - gateway/tests/test_collaborator_responses.py
- [[teams()]] - code - gateway/tests/test_collaborator_responses.py
- [[test_collaborator_responses.py]] - code - gateway/tests/test_collaborator_responses.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/HTTPConnectProxy
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_ResourceGuard]]
- 9 edges to [[_COMMUNITY_DNSBlocklist]]
- 4 edges to [[_COMMUNITY_Security Module Inventory]]
- 3 edges to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[ProjectConfig]] - degree 15, connects to 3 communities
- [[._handle_addtogroup_command()]] - degree 7, connects to 3 communities
- [[._handle_rmfromgroup_command()]] - degree 7, connects to 3 communities
- [[._handle_groupinfo_command()]] - degree 7, connects to 2 communities
- [[collaborator_responses.py]] - degree 12, connects to 1 community