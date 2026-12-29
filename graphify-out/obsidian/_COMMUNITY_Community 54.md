---
type: community
members: 102
---

# Community 54

**Members:** 102 nodes

## Members
- [[.__post_init__()_8]] - code - gateway/security/rbac_config.py
- [[._handle_addtogroup_command()]] - code - gateway/proxy/telegram_proxy.py
- [[._handle_groupinfo_command()]] - code - gateway/proxy/telegram_proxy.py
- [[._handle_groups_command()]] - code - gateway/proxy/telegram_proxy.py
- [[._handle_projects_command()]] - code - gateway/proxy/telegram_proxy.py
- [[._handle_rmfromgroup_command()]] - code - gateway/proxy/telegram_proxy.py
- [[._handle_setmode_command()]] - code - gateway/proxy/telegram_proxy.py
- [[._queue_collaborator_access_request()]] - code - gateway/proxy/telegram_proxy.py
- [[._send_owner_admin_notice()]] - code - gateway/proxy/telegram_proxy.py
- [[._send_telegram_with_keyboard()]] - code - gateway/proxy/telegram_proxy.py
- [[.add_member()]] - code - gateway/security/rbac_config.py
- [[.delete_group()]] - code - gateway/security/rbac_config.py
- [[.matches_topic()]] - code - gateway/security/group_config.py
- [[.normalise_topics()]] - code - gateway/security/group_config.py
- [[.remove_member()]] - code - gateway/security/rbac_config.py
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
- [[Add a user to a group (auto-groups are updated in-memory only).]] - rationale - gateway/security/rbac_config.py
- [[Append a collaborator UID to the persistent store (idempotent, file-locked).]] - rationale - gateway/security/rbac_config.py
- [[Build the system-prompt injection for project_scoped mode.]] - rationale - gateway/proxy/collaborator_responses.py
- [[Delete a custom group. Returns True if deleted, False if not found.]] - rationale - gateway/security/rbac_config.py
- [[Ensure the persistence store's parent directory exists. Returns False on failure]] - rationale - gateway/security/rbac_config.py
- [[Format a user's accessible projects for display.]] - rationale - gateway/proxy/collaborator_responses.py
- [[Format a user's group memberships for display.]] - rationale - gateway/proxy/collaborator_responses.py
- [[Format detailed info for a single group.]] - rationale - gateway/proxy/collaborator_responses.py
- [[Handle addtogroup user_id group_id (owner only).]] - rationale - gateway/proxy/telegram_proxy.py
- [[Handle groupinfo group_id.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Handle groups — list groups this user belongs to.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Handle projects — list accessible projects.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Handle rmfromgroup user_id group_id (owner or group admin).]] - rationale - gateway/proxy/telegram_proxy.py
- [[Handle setmode group_iduser_id local_onlyproject_scopedfull_access (owne]] - rationale - gateway/proxy/telegram_proxy.py
- [[Initialize user roles based on configuration.]] - rationale - gateway/security/rbac_config.py
- [[Pause a collaborator's bot access without removing their record (file-locked).]] - rationale - gateway/security/rbac_config.py
- [[ProjectConfig]] - code - gateway/security/group_config.py
- [[Queue owner approval request for unknownrevoked users.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Read dynamically approved collaborator IDs from disk.]] - rationale - gateway/security/rbac_config.py
- [[Read persisted collaborator-removal exclusions from disk (Bug 1 fix).      Appli]] - rationale - gateway/security/rbac_config.py
- [[Read persisted paused-collaborator IDs from disk.      Owner-initiated manual pa]] - rationale - gateway/security/rbac_config.py
- [[Read the full collaborator persistence store (all keys) from disk.]] - rationale - gateway/security/rbac_config.py
- [[Remove a collaborator from effective access (file-locked).      Strips the UID f]] - rationale - gateway/security/rbac_config.py
- [[Remove a user from a group (auto-groups are updated in-memory only).]] - rationale - gateway/security/rbac_config.py
- [[Resume a paused collaborator's bot access (file-locked).      Removes the UID fr]] - rationale - gateway/security/rbac_config.py
- [[Return True if any focus_topic appears in the text (case-insensitive).]] - rationale - gateway/security/group_config.py
- [[Send a Telegram message with an inline keyboard.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Send deterministic owner admin notice without model invocation.]] - rationale - gateway/proxy/telegram_proxy.py
- [[TestBuildProjectContextInjection]] - code - gateway/tests/test_collaborator_responses.py
- [[TestConstantMessages]] - code - gateway/tests/test_collaborator_responses.py
- [[TestErrorFormatters]] - code - gateway/tests/test_collaborator_responses.py
- [[TestFormatGroupInfo]] - code - gateway/tests/test_collaborator_responses.py
- [[TestFormatGroupsList]] - code - gateway/tests/test_collaborator_responses.py
- [[TestFormatProjectsList]] - code - gateway/tests/test_collaborator_responses.py
- [[TestMutationFormatters]] - code - gateway/tests/test_collaborator_responses.py
- [[Write only custom groups to disk (auto-groups are derived at runtime).]] - rationale - gateway/security/rbac_config.py
- [[Write the full collaborator persistence store (all keys) to disk.]] - rationale - gateway/security/rbac_config.py
- [[_ensure_collab_dir()]] - code - gateway/security/rbac_config.py
- [[_ipv4_first_getaddrinfo()]] - code - gateway/proxy/telegram_proxy.py
- [[_load_collab_store()]] - code - gateway/security/rbac_config.py
- [[_persist_groups()]] - code - gateway/security/rbac_config.py
- [[_write_collab_store()]] - code - gateway/security/rbac_config.py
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
- [[load_paused_collaborator_ids()]] - code - gateway/security/rbac_config.py
- [[load_persisted_collaborators()]] - code - gateway/security/rbac_config.py
- [[load_removed_collaborator_ids()]] - code - gateway/security/rbac_config.py
- [[pause_collaborator()]] - code - gateway/security/rbac_config.py
- [[persist_approved_collaborator()]] - code - gateway/security/rbac_config.py
- [[project()]] - code - gateway/tests/test_collaborator_responses.py
- [[rbac_config.py]] - code - gateway/security/rbac_config.py
- [[revoke_approved_collaborator()]] - code - gateway/security/rbac_config.py
- [[teams()]] - code - gateway/tests/test_collaborator_responses.py
- [[telegram_proxy.py]] - code - gateway/proxy/telegram_proxy.py
- [[test_collaborator_responses.py]] - code - gateway/tests/test_collaborator_responses.py
- [[unpause_collaborator()]] - code - gateway/security/rbac_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_54
SORT file.name ASC
```

## Connections to other communities
- 26 edges to [[_COMMUNITY_Community 81]]
- 19 edges to [[_COMMUNITY_Community 12]]
- 13 edges to [[_COMMUNITY_Community 95]]
- 8 edges to [[_COMMUNITY_Community 372]]
- 8 edges to [[_COMMUNITY_Community 8]]
- 7 edges to [[_COMMUNITY_Community 1]]
- 3 edges to [[_COMMUNITY_Community 61]]
- 2 edges to [[_COMMUNITY_Community 7]]
- 2 edges to [[_COMMUNITY_Community 489]]
- 2 edges to [[_COMMUNITY_Community 0]]
- 1 edge to [[_COMMUNITY_Community 198]]
- 1 edge to [[_COMMUNITY_Community 53]]
- 1 edge to [[_COMMUNITY_Community 140]]
- 1 edge to [[_COMMUNITY_Community 3]]
- 1 edge to [[_COMMUNITY_Community 226]]
- 1 edge to [[_COMMUNITY_Community 1680]]

## Top bridge nodes
- [[telegram_proxy.py]] - degree 30, connects to 12 communities
- [[rbac_config.py]] - degree 23, connects to 6 communities
- [[ProjectConfig]] - degree 17, connects to 3 communities
- [[load_paused_collaborator_ids()]] - degree 7, connects to 3 communities
- [[test_collaborator_responses.py]] - degree 23, connects to 2 communities