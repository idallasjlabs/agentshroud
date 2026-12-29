---
type: community
members: 113
---

# Community 374

**Members:** 113 nodes

## Members
- [[.__init__()_128]] - code - gateway/security/rbac.py
- [[._build_permission_matrix()]] - code - gateway/security/rbac.py
- [[._build_tool_permissions()]] - code - gateway/security/rbac.py
- [[._store_path()]] - code - gateway/tests/test_rbac.py
- [[.audit_privilege_change()]] - code - gateway/security/rbac.py
- [[.can_user_manage_user()]] - code - gateway/security/rbac.py
- [[.check_tool_permission()_1]] - code - gateway/security/rbac.py
- [[.get_role_hierarchy()]] - code - gateway/security/rbac.py
- [[.get_user_permissions_summary()]] - code - gateway/security/rbac.py
- [[.get_user_role()]] - code - gateway/security/rbac.py
- [[.is_privilege_escalation()]] - code - gateway/security/rbac.py
- [[.set_user_role()]] - code - gateway/security/rbac.py
- [[.setup_method()_20]] - code - gateway/tests/test_rbac.py
- [[.setup_method()_21]] - code - gateway/tests/test_rbac.py
- [[.teardown_method()_4]] - code - gateway/tests/test_rbac.py
- [[.test_default_config_initialization()]] - code - gateway/tests/test_rbac.py
- [[.test_get_users_by_role()]] - code - gateway/tests/test_rbac.py
- [[.test_invalid_action_resource_combinations()]] - code - gateway/tests/test_rbac.py
- [[.test_invalid_user_id()]] - code - gateway/tests/test_rbac.py
- [[.test_list_users_and_roles()]] - code - gateway/tests/test_rbac.py
- [[.test_load_collab_store_returns_empty_on_corrupt_json()]] - code - gateway/tests/test_rbac.py
- [[.test_load_removed_and_paused_ids_empty_when_no_file()]] - code - gateway/tests/test_rbac.py
- [[.test_owner_and_collaborators_can_be_overridden_from_env()]] - code - gateway/tests/test_rbac.py
- [[.test_pause_and_unpause_collaborator()]] - code - gateway/tests/test_rbac.py
- [[.test_pause_does_not_remove_from_collaborator_role()]] - code - gateway/tests/test_rbac.py
- [[.test_pause_returns_false_on_inner_write_error()]] - code - gateway/tests/test_rbac.py
- [[.test_pause_returns_false_on_io_error()]] - code - gateway/tests/test_rbac.py
- [[.test_permission_check_with_context()]] - code - gateway/tests/test_rbac.py
- [[.test_permission_matrix_admin()]] - code - gateway/tests/test_rbac.py
- [[.test_permission_matrix_collaborator()]] - code - gateway/tests/test_rbac.py
- [[.test_permission_matrix_owner()]] - code - gateway/tests/test_rbac.py
- [[.test_permission_matrix_viewer()]] - code - gateway/tests/test_rbac.py
- [[.test_persist_and_load_collaborator()]] - code - gateway/tests/test_rbac.py
- [[.test_persist_is_idempotent()]] - code - gateway/tests/test_rbac.py
- [[.test_persist_returns_none_on_inner_write_error()]] - code - gateway/tests/test_rbac.py
- [[.test_persist_returns_none_on_mkdir_error()]] - code - gateway/tests/test_rbac.py
- [[.test_rbac_allows_authorized_access()]] - code - gateway/tests/test_rbac.py
- [[.test_rbac_blocks_unauthorized_access()]] - code - gateway/tests/test_rbac.py
- [[.test_rbac_handles_missing_user_id()]] - code - gateway/tests/test_rbac.py
- [[.test_rbac_initialization_in_middleware()]] - code - gateway/tests/test_rbac.py
- [[.test_rbac_manager_without_config()]] - code - gateway/tests/test_rbac.py
- [[.test_removed_and_paused_ids_coexist_independently()]] - code - gateway/tests/test_rbac.py
- [[.test_removed_dynamic_collaborator_excluded_from_effective_set()]] - code - gateway/tests/test_rbac.py
- [[.test_removed_hardcoded_collaborator_excluded_from_effective_set()]] - code - gateway/tests/test_rbac.py
- [[.test_revoke_hardcoded_collaborator_records_removal_even_though_never_persisted()]] - code - gateway/tests/test_rbac.py
- [[.test_revoke_removes_dynamic_collaborator_and_records_removal()]] - code - gateway/tests/test_rbac.py
- [[.test_revoke_returns_false_on_inner_write_error()]] - code - gateway/tests/test_rbac.py
- [[.test_revoke_returns_false_on_io_error()]] - code - gateway/tests/test_rbac.py
- [[.test_role_assignment()]] - code - gateway/tests/test_rbac.py
- [[.test_role_hierarchy_checks()]] - code - gateway/tests/test_rbac.py
- [[.test_role_hierarchy_levels()]] - code - gateway/tests/test_rbac.py
- [[.test_set_user_role()]] - code - gateway/tests/test_rbac.py
- [[.test_tool_tier_permissions()]] - code - gateway/tests/test_rbac.py
- [[.test_unpause_returns_false_on_inner_write_error()]] - code - gateway/tests/test_rbac.py
- [[.test_unpause_returns_false_on_io_error()]] - code - gateway/tests/test_rbac.py
- [[.test_user_management_hierarchy()]] - code - gateway/tests/test_rbac.py
- [[.test_user_permissions_summary()]] - code - gateway/tests/test_rbac.py
- [[Bug 1 RBACConfig.__post_init__ must exclude persisted-removed IDs from the]] - rationale - gateway/tests/test_rbac.py
- [[Bug 1 revoking a hardcoded default (never in approved_collaborators.json)]] - rationale - gateway/tests/test_rbac.py
- [[Build the permission matrix for all roles.]] - rationale - gateway/security/rbac.py
- [[Build tool tier permissions for each role.]] - rationale - gateway/security/rbac.py
- [[Check if a user can use tools of a specific tier.]] - rationale - gateway/security/rbac.py
- [[Check if one user can manage another user.]] - rationale - gateway/security/rbac.py
- [[Close sqlite-holding sub-modules so Python 3.13's GC does not         finalize t]] - rationale - gateway/tests/test_rbac.py
- [[Env overrides should drive runtime ownercollaborator identity.]] - rationale - gateway/tests/test_rbac.py
- [[Get a summary of permissions for a user.]] - rationale - gateway/security/rbac.py
- [[Get role hierarchy levels (higher number = more privileges).]] - rationale - gateway/security/rbac.py
- [[Get the role for a user.]] - rationale - gateway/security/rbac.py
- [[Initialize RBAC manager with configuration.]] - rationale - gateway/security/rbac.py
- [[Log privilege changes; emit WARNING for escalations (unusual patterns).]] - rationale - gateway/security/rbac.py
- [[Pausing is access-gating only, not a roleremoval change (constraint check).]] - rationale - gateway/tests/test_rbac.py
- [[RBACConfig_3]] - code - gateway/tests/test_rbac.py
- [[RBACManager_1]] - code - gateway/security/rbac.py
- [[Return True if changing from_role → to_role represents an escalation.]] - rationale - gateway/security/rbac.py
- [[Role]] - code - gateway/security/rbac.py
- [[Role-Based Access Control Manager.]] - rationale - gateway/security/rbac.py
- [[Set a user's role (owner-only operation).]] - rationale - gateway/security/rbac.py
- [[Set up test environment._2]] - rationale - gateway/tests/test_rbac.py
- [[Set up test environment._3]] - rationale - gateway/tests/test_rbac.py
- [[Test RBAC configuration.]] - rationale - gateway/tests/test_rbac.py
- [[Test RBAC error handling and edge cases.]] - rationale - gateway/tests/test_rbac.py
- [[Test RBAC handling when user ID is missing.]] - rationale - gateway/tests/test_rbac.py
- [[Test RBAC integration with middleware.]] - rationale - gateway/tests/test_rbac.py
- [[Test RBAC manager functionality.]] - rationale - gateway/tests/test_rbac.py
- [[Test RBAC manager initialization without explicit config.]] - rationale - gateway/tests/test_rbac.py
- [[Test admin role permissions.]] - rationale - gateway/tests/test_rbac.py
- [[Test collaborator role permissions.]] - rationale - gateway/tests/test_rbac.py
- [[Test default RBAC configuration initialization.]] - rationale - gateway/tests/test_rbac.py
- [[Test dynamic role assignment.]] - rationale - gateway/tests/test_rbac.py
- [[Test getting user permissions summary.]] - rationale - gateway/tests/test_rbac.py
- [[Test getting users by role.]] - rationale - gateway/tests/test_rbac.py
- [[Test handling of invalid actionresource combinations.]] - rationale - gateway/tests/test_rbac.py
- [[Test handling of invalid user IDs.]] - rationale - gateway/tests/test_rbac.py
- [[Test listing users and roles.]] - rationale - gateway/tests/test_rbac.py
- [[Test owner role permissions.]] - rationale - gateway/tests/test_rbac.py
- [[Test permission checks with additional context.]] - rationale - gateway/tests/test_rbac.py
- [[Test role hierarchy helper methods.]] - rationale - gateway/tests/test_rbac.py
- [[Test role hierarchy levels.]] - rationale - gateway/tests/test_rbac.py
- [[Test setting user roles.]] - rationale - gateway/tests/test_rbac.py
- [[Test that RBAC allows authorized access.]] - rationale - gateway/tests/test_rbac.py
- [[Test that RBAC blocks unauthorized access attempts.]] - rationale - gateway/tests/test_rbac.py
- [[Test that RBAC is properly initialized in middleware.]] - rationale - gateway/tests/test_rbac.py
- [[Test tool tier access permissions.]] - rationale - gateway/tests/test_rbac.py
- [[Test user management hierarchy.]] - rationale - gateway/tests/test_rbac.py
- [[Test viewer role permissions.]] - rationale - gateway/tests/test_rbac.py
- [[TestCollaboratorPersistence]] - code - gateway/tests/test_rbac.py
- [[TestRBACConfig]] - code - gateway/tests/test_rbac.py
- [[TestRBACErrorHandling]] - code - gateway/tests/test_rbac.py
- [[TestRBACIntegration]] - code - gateway/tests/test_rbac.py
- [[TestRBACManager]] - code - gateway/tests/test_rbac.py
- [[Writes to one exclusion set must not clobber the other persisted keys.]] - rationale - gateway/tests/test_rbac.py
- [[removed_collaborator_ids  paused_collaborator_ids share approved_collaborators.]] - rationale - gateway/tests/test_rbac.py
- [[test_rbac.py]] - code - gateway/tests/test_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_374
SORT file.name ASC
```

## Connections to other communities
- 47 edges to [[_COMMUNITY_Community 1]]
- 28 edges to [[_COMMUNITY_Community 0]]
- 10 edges to [[_COMMUNITY_Community 372]]
- 2 edges to [[_COMMUNITY_Community 8]]

## Top bridge nodes
- [[RBACManager_1]] - degree 47, connects to 4 communities
- [[TestCollaboratorPersistence]] - degree 30, connects to 3 communities
- [[TestRBACManager]] - degree 21, connects to 3 communities
- [[RBACConfig_3]] - degree 18, connects to 3 communities
- [[TestRBACIntegration]] - degree 16, connects to 3 communities