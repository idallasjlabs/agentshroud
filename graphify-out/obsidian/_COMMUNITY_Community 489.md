---
type: community
members: 122
---

# Community 489

**Members:** 122 nodes

## Members
- [[.__init__()_145]] - code - gateway/soc/contributors.py
- [[.__init__()_212]] - code - gateway/tests/test_soc_contributors.py
- [[._build_record()]] - code - gateway/soc/contributors.py
- [[._ensure_rbac()]] - code - gateway/soc/contributors.py
- [[._ensure_teams()]] - code - gateway/soc/contributors.py
- [[._get_engine()]] - code - gateway/soc/services.py
- [[._load_paused_ids()]] - code - gateway/soc/contributors.py
- [[._logs_via_socket()]] - code - gateway/soc/services.py
- [[.get_contributor()]] - code - gateway/soc/contributors.py
- [[.get_logs()_1]] - code - gateway/soc/services.py
- [[.get_user_role()_3]] - code - gateway/tests/test_soc_contributors.py
- [[.is_group_admin()_1]] - code - gateway/soc/auth.py
- [[.is_owner()_2]] - code - gateway/soc/auth.py
- [[.list_contributors()]] - code - gateway/soc/contributors.py
- [[.mgr_with_engine()]] - code - gateway/tests/test_soc_services.py
- [[.require()]] - code - gateway/soc/auth.py
- [[.restart_service()_1]] - code - gateway/soc/services.py
- [[.start_service()]] - code - gateway/soc/services.py
- [[.stop_service()_1]] - code - gateway/soc/services.py
- [[.test_all_actions_false_without_engine()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_build_record_defaults_to_normal_when_no_lockdown_state()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_does_not_crash_if_lockdown_missing()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_prefers_app_wide_progressive_lockdown()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_reports_real_lockdown_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_reports_suspended_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_empty_info_means_container_not_found()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_engine_failure_falls_back_to_socket_data()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_engine_failure_falls_back_to_socket_then_unknown()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_full_running_descriptor()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_get_logs_module_filter_case_insensitive()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_module_filter_empty_returns_all()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_module_filter_excludes_non_matching()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_module_filter_keeps_matching_lines()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_no_engine_returns_empty()]] - code - gateway/tests/test_soc_services.py
- [[.test_get_logs_no_filter_returns_tail()]] - code - gateway/tests/test_soc_services.py
- [[.test_import()]] - code - gateway/tests/test_soc_services.py
- [[.test_injected_engine_returned()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_instantiate_without_engine()]] - code - gateway/tests/test_soc_services.py
- [[.test_internal_probe_failure_keeps_container_descriptors()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_internal_services_status_mapping()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_list_contributors_populates_paused_per_user()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_load_paused_ids_defaults_to_empty_set_on_error()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_malformed_sections_fall_back_to_defaults()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_non_paused_user_reports_paused_false()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_parse_exception_returns_unknown()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_paused_is_independent_of_lockdown_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_paused_user_reports_paused_true()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_resolution_failure_returns_none()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_resolved_from_runtime_module()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_restart_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_start_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_stop_success_and_failure()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_unparseable_started_at_yields_no_uptime()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_update_engine_without_pull_support()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_update_pull_failure_still_restarts()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_update_pull_then_restart()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_update_restart_failure_returns_false()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_zero_started_at_skips_uptime()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.update_service()]] - code - gateway/soc/services.py
- [[Action_2]] - code - gateway/soc/auth.py
- [[AddCollaboratorRequest]] - code - gateway/soc/router.py
- [[AddGroupMemberRequest]] - code - gateway/soc/router.py
- [[ApprovalDecisionRequest]] - code - gateway/soc/router.py
- [[AuditLogEntry]] - code - gateway/soc/models.py
- [[AuditResult]] - code - gateway/soc/models.py
- [[AuditResult_1]] - code - gateway/soc/router.py
- [[BaseModel]] - code
- [[Bug 2 contributors.py must call get_status(), not the nonexistent get_level().]] - rationale - gateway/tests/test_soc_contributors.py
- [[Builds ContributorRecord instances from RBACConfig + TeamsConfig.]] - rationale - gateway/soc/contributors.py
- [[Check group admin status via TeamsConfig if available.]] - rationale - gateway/soc/auth.py
- [[Constraint check paused (owner-initiated) and lockdown_level         (auto-esca]] - rationale - gateway/tests/test_soc_contributors.py
- [[ContributorManager]] - code - gateway/soc/contributors.py
- [[ContributorRecord]] - code - gateway/soc/contributors.py
- [[CreateDelegationRequest]] - code - gateway/soc/router.py
- [[CreateGroupRequest]] - code - gateway/soc/router.py
- [[DisconnectRequest]] - code - gateway/soc/router.py
- [[EdgeEnrollRequest]] - code - gateway/soc/router.py
- [[EdgeKillRequest]] - code - gateway/soc/router.py
- [[EdgeUnkillRequest]] - code - gateway/soc/router.py
- [[EgressApproveRequest]] - code - gateway/soc/router.py
- [[EgressRuleOverrideRequest]] - code - gateway/soc/router.py
- [[EgressScopeRequest]] - code - gateway/soc/router.py
- [[EmergencyBlockRequest]] - code - gateway/soc/router.py
- [[LoginRequest]] - code - gateway/soc/router.py
- [[Pull the latest image then restart the container.]] - rationale - gateway/soc/services.py
- [[Raise 403 if the caller lacks the required permission.]] - rationale - gateway/soc/auth.py
- [[Read container logs via Docker Unix socket — fallback when engine unavailable.]] - rationale - gateway/soc/services.py
- [[RenameGroupRequest]] - code - gateway/soc/router.py
- [[Request_7]] - code - gateway/soc/router.py
- [[Resolved identity of the SCL caller, including role and user_id.]] - rationale - gateway/soc/auth.py
- [[Resource_2]] - code - gateway/soc/auth.py
- [[Return the container engine from app_state if not injected.]] - rationale - gateway/soc/services.py
- [[SCLCaller]] - code - gateway/soc/auth.py
- [[SCLConfirmationRequired]] - code - gateway/soc/models.py
- [[SCLInterface]] - code - gateway/soc/models.py
- [[SCLInterface_1]] - code - gateway/soc/router.py
- [[SCRUM-203 the app-wide instance on app_state.progressive_lockdown wins.]] - rationale - gateway/tests/test_soc_contributors.py
- [[ScanRequest_1]] - code - gateway/soc/router.py
- [[ServiceManager]] - code - gateway/soc/services.py
- [[SetLogLevelRequest]] - code - gateway/soc/router.py
- [[SetModeRequest]] - code - gateway/soc/router.py
- [[SetModuleModeRequest]] - code - gateway/soc/router.py
- [[SetRoleRequest]] - code - gateway/soc/router.py
- [[SetUserModeRequest]] - code - gateway/soc/router.py
- [[TestDescribeService]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestGetEngine_1]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestLifecycleActions]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestListServices]] - code - gateway/tests/test_soc_services_coverage.py
- [[TestLockdownLevelWiring]] - code - gateway/tests/test_soc_contributors.py
- [[TestPausedFieldWiring]] - code - gateway/tests/test_soc_contributors.py
- [[TestServiceManagerGetLogs]] - code - gateway/tests/test_soc_services.py
- [[TestServiceManagerImport]] - code - gateway/tests/test_soc_services.py
- [[Thin wrapper around the container engine that produces ServiceDescriptors.]] - rationale - gateway/soc/services.py
- [[Unit tests for ServiceManager.get_logs — including module_filter behaviour.]] - rationale - gateway/tests/test_soc_services.py
- [[UpdateDisplayNameRequest]] - code - gateway/soc/router.py
- [[Verify ServiceManager can be imported without a running container engine.]] - rationale - gateway/tests/test_soc_services.py
- [[WebSocket_5]] - code - gateway/soc/router.py
- [[_FakeRBAC_1]] - code - gateway/tests/test_soc_contributors.py
- [[_full_inspect_info()]] - code - gateway/tests/test_soc_services_coverage.py
- [[_load_paused_ids must never crash record-building if the persisted         store]] - rationale - gateway/tests/test_soc_contributors.py
- [[paused feature ContributorRecord.paused reflects the persisted paused set.]] - rationale - gateway/tests/test_soc_contributors.py
- [[test_soc_contributors.py]] - code - gateway/tests/test_soc_contributors.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_489
SORT file.name ASC
```

## Connections to other communities
- 105 edges to [[_COMMUNITY_Community 8]]
- 40 edges to [[_COMMUNITY_Community 90]]
- 25 edges to [[_COMMUNITY_Community 41]]
- 14 edges to [[_COMMUNITY_Community 71]]
- 9 edges to [[_COMMUNITY_Community 436]]
- 9 edges to [[_COMMUNITY_Community 226]]
- 6 edges to [[_COMMUNITY_Community 9]]
- 5 edges to [[_COMMUNITY_Community 1239]]
- 5 edges to [[_COMMUNITY_Community 19]]
- 4 edges to [[_COMMUNITY_Community 93]]
- 3 edges to [[_COMMUNITY_Community 0]]
- 3 edges to [[_COMMUNITY_Community 269]]
- 3 edges to [[_COMMUNITY_Community 29]]
- 3 edges to [[_COMMUNITY_Community 22]]
- 3 edges to [[_COMMUNITY_Community 1996]]
- 3 edges to [[_COMMUNITY_Community 279]]
- 2 edges to [[_COMMUNITY_Community 63]]
- 2 edges to [[_COMMUNITY_Community 585]]
- 2 edges to [[_COMMUNITY_Community 97]]
- 2 edges to [[_COMMUNITY_Community 753]]
- 2 edges to [[_COMMUNITY_Community 12]]
- 2 edges to [[_COMMUNITY_Community 5]]
- 1 edge to [[_COMMUNITY_Community 26]]
- 1 edge to [[_COMMUNITY_Community 2]]
- 1 edge to [[_COMMUNITY_Community 110]]
- 1 edge to [[_COMMUNITY_Community 123]]
- 1 edge to [[_COMMUNITY_Community 623]]
- 1 edge to [[_COMMUNITY_Community 31]]
- 1 edge to [[_COMMUNITY_Community 10]]

## Top bridge nodes
- [[BaseModel]] - degree 87, connects to 25 communities
- [[ServiceManager]] - degree 109, connects to 3 communities
- [[SCLCaller]] - degree 50, connects to 3 communities
- [[AuditResult]] - degree 36, connects to 3 communities
- [[ContributorManager]] - degree 59, connects to 2 communities