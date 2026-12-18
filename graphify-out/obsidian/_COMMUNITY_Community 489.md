---
type: community
members: 76
---

# Community 489

**Members:** 76 nodes

## Members
- [[.__init__()_144]] - code - gateway/soc/auth.py
- [[.__init__()_145]] - code - gateway/soc/contributors.py
- [[.__init__()_212]] - code - gateway/tests/test_soc_contributors.py
- [[._build_record()]] - code - gateway/soc/contributors.py
- [[._ensure_rbac()]] - code - gateway/soc/contributors.py
- [[._ensure_teams()]] - code - gateway/soc/contributors.py
- [[._load_paused_ids()]] - code - gateway/soc/contributors.py
- [[.get_contributor()]] - code - gateway/soc/contributors.py
- [[.get_user_role()_3]] - code - gateway/tests/test_soc_contributors.py
- [[.is_group_admin()_1]] - code - gateway/soc/auth.py
- [[.is_owner()_2]] - code - gateway/soc/auth.py
- [[.list_contributors()]] - code - gateway/soc/contributors.py
- [[.test_build_record_defaults_to_normal_when_no_lockdown_state()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_does_not_crash_if_lockdown_missing()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_prefers_app_wide_progressive_lockdown()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_reports_real_lockdown_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_reports_suspended_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_list_contributors_populates_paused_per_user()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_load_paused_ids_defaults_to_empty_set_on_error()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_non_paused_user_reports_paused_false()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_paused_is_independent_of_lockdown_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_paused_user_reports_paused_true()]] - code - gateway/tests/test_soc_contributors.py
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
- [[Exchange gateway token for a session cookie.]] - rationale - gateway/soc/router.py
- [[Fallback minimal dashboard when template file is missing.]] - rationale - gateway/soc/router.py
- [[LoginRequest]] - code - gateway/soc/router.py
- [[RBACManager_2]] - code - gateway/soc/auth.py
- [[RenameGroupRequest]] - code - gateway/soc/router.py
- [[Request_7]] - code - gateway/soc/router.py
- [[Resolved identity of the SCL caller, including role and user_id.]] - rationale - gateway/soc/auth.py
- [[Role_2]] - code - gateway/soc/auth.py
- [[SCLCaller]] - code - gateway/soc/auth.py
- [[SCLConfirmationRequired]] - code - gateway/soc/models.py
- [[SCLInterface]] - code - gateway/soc/models.py
- [[SCLInterface_1]] - code - gateway/soc/router.py
- [[SCRUM-203 the app-wide instance on app_state.progressive_lockdown wins.]] - rationale - gateway/tests/test_soc_contributors.py
- [[ScanRequest_1]] - code - gateway/soc/router.py
- [[Serve the unified SOC web dashboard.]] - rationale - gateway/soc/router.py
- [[SetLogLevelRequest]] - code - gateway/soc/router.py
- [[SetModeRequest]] - code - gateway/soc/router.py
- [[SetModuleModeRequest]] - code - gateway/soc/router.py
- [[SetRoleRequest]] - code - gateway/soc/router.py
- [[SetUserModeRequest]] - code - gateway/soc/router.py
- [[TestLockdownLevelWiring]] - code - gateway/tests/test_soc_contributors.py
- [[TestPausedFieldWiring]] - code - gateway/tests/test_soc_contributors.py
- [[UpdateDisplayNameRequest]] - code - gateway/soc/router.py
- [[WebSocket_5]] - code - gateway/soc/router.py
- [[_FakeRBAC_1]] - code - gateway/tests/test_soc_contributors.py
- [[_load_paused_ids must never crash record-building if the persisted         store]] - rationale - gateway/tests/test_soc_contributors.py
- [[_minimal_dashboard_html()]] - code - gateway/soc/router.py
- [[auth_login()]] - code - gateway/soc/router.py
- [[paused feature ContributorRecord.paused reflects the persisted paused set.]] - rationale - gateway/tests/test_soc_contributors.py
- [[soc_dashboard()]] - code - gateway/soc/router.py
- [[test_soc_contributors.py]] - code - gateway/tests/test_soc_contributors.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_489
SORT file.name ASC
```

## Connections to other communities
- 91 edges to [[_COMMUNITY_Community 8]]
- 26 edges to [[_COMMUNITY_Community 41]]
- 23 edges to [[_COMMUNITY_Community 9]]
- 22 edges to [[_COMMUNITY_Community 90]]
- 14 edges to [[_COMMUNITY_Community 1]]
- 9 edges to [[_COMMUNITY_Community 226]]
- 5 edges to [[_COMMUNITY_Community 1239]]
- 4 edges to [[_COMMUNITY_Community 19]]
- 3 edges to [[_COMMUNITY_Community 585]]
- 3 edges to [[_COMMUNITY_Community 12]]
- 3 edges to [[_COMMUNITY_Community 269]]
- 3 edges to [[_COMMUNITY_Community 1996]]
- 2 edges to [[_COMMUNITY_Community 63]]
- 2 edges to [[_COMMUNITY_Community 97]]
- 2 edges to [[_COMMUNITY_Community 0]]
- 2 edges to [[_COMMUNITY_Community 753]]
- 2 edges to [[_COMMUNITY_Community 135]]
- 2 edges to [[_COMMUNITY_Community 279]]
- 2 edges to [[_COMMUNITY_Community 5]]
- 2 edges to [[_COMMUNITY_Community 29]]
- 1 edge to [[_COMMUNITY_Community 54]]
- 1 edge to [[_COMMUNITY_Community 2]]
- 1 edge to [[_COMMUNITY_Community 123]]
- 1 edge to [[_COMMUNITY_Community 623]]
- 1 edge to [[_COMMUNITY_Community 141]]
- 1 edge to [[_COMMUNITY_Community 487]]
- 1 edge to [[_COMMUNITY_Community 22]]
- 1 edge to [[_COMMUNITY_Community 31]]
- 1 edge to [[_COMMUNITY_Community 71]]
- 1 edge to [[_COMMUNITY_Community 2020]]
- 1 edge to [[_COMMUNITY_Community 10]]

## Top bridge nodes
- [[BaseModel]] - degree 87, connects to 23 communities
- [[SCLCaller]] - degree 50, connects to 4 communities
- [[AuditResult]] - degree 36, connects to 4 communities
- [[SCLInterface]] - degree 35, connects to 3 communities
- [[auth_login()]] - degree 6, connects to 3 communities