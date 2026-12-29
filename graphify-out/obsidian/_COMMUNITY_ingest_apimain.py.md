---
type: community
members: 74
---

# ingest_api/main.py

**Members:** 74 nodes

## Members
- [[.__init__()_141]] - code - gateway/soc/auth.py
- [[.__init__()_142]] - code - gateway/soc/contributors.py
- [[._logs_via_socket()]] - code - gateway/soc/services.py
- [[.get_logs()_1]] - code - gateway/soc/services.py
- [[.is_group_admin()_1]] - code - gateway/soc/auth.py
- [[.is_owner()_2]] - code - gateway/soc/auth.py
- [[.test_all_actions_false_without_engine()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_empty_info_means_container_not_found()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_engine_failure_falls_back_to_socket_data()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_engine_failure_falls_back_to_socket_then_unknown()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_full_running_descriptor()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_injected_engine_returned()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_internal_probe_failure_keeps_container_descriptors()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_internal_services_status_mapping()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_malformed_sections_fall_back_to_defaults()]] - code - gateway/tests/test_soc_services_coverage.py
- [[.test_parse_exception_returns_unknown()]] - code - gateway/tests/test_soc_services_coverage.py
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
- [[AddCollaboratorRequest]] - code - gateway/soc/router.py
- [[AddGroupMemberRequest]] - code - gateway/soc/router.py
- [[ApprovalDecisionRequest]] - code - gateway/soc/router.py
- [[AuditLogEntry]] - code - gateway/soc/models.py
- [[AuditResult]] - code - gateway/soc/models.py
- [[AuditResult_1]] - code - gateway/soc/router.py
- [[BaseModel]] - code
- [[Builds ContributorRecord instances from RBACConfig + TeamsConfig.]] - rationale - gateway/soc/contributors.py
- [[Check group admin status via TeamsConfig if available.]] - rationale - gateway/soc/auth.py
- [[ContributorManager]] - code - gateway/soc/contributors.py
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
- [[RBACManager_2]] - code - gateway/soc/auth.py
- [[Read container logs via Docker Unix socket — fallback when engine unavailable.]] - rationale - gateway/soc/services.py
- [[RenameGroupRequest]] - code - gateway/soc/router.py
- [[Request_7]] - code - gateway/soc/router.py
- [[Resolved identity of the SCL caller, including role and user_id.]] - rationale - gateway/soc/auth.py
- [[Role_2]] - code - gateway/soc/auth.py
- [[SCLCaller]] - code - gateway/soc/auth.py
- [[SCLConfirmationRequired]] - code - gateway/soc/models.py
- [[SCLInterface]] - code - gateway/soc/models.py
- [[SCLInterface_1]] - code - gateway/soc/router.py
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
- [[Thin wrapper around the container engine that produces ServiceDescriptors.]] - rationale - gateway/soc/services.py
- [[UpdateDisplayNameRequest]] - code - gateway/soc/router.py
- [[WebSocket_5]] - code - gateway/soc/router.py
- [[_full_inspect_info()]] - code - gateway/tests/test_soc_services_coverage.py
- [[soc_websocket()]] - code - gateway/soc/router.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ingest_api/mainpy
SORT file.name ASC
```

## Connections to other communities
- 104 edges to [[_COMMUNITY_AgentTarget]]
- 25 edges to [[_COMMUNITY_GSDE&G Skills Reference Guide]]
- 23 edges to [[_COMMUNITY_🟢 INFO (nice to have)]]
- 22 edges to [[_COMMUNITY_EgressFilterConfig]]
- 13 edges to [[_COMMUNITY_.mcp.json]]
- 9 edges to [[_COMMUNITY_TrustManager]]
- 8 edges to [[_COMMUNITY_lifespan.py]]
- 6 edges to [[_COMMUNITY_SecurityConfig]]
- 5 edges to [[_COMMUNITY_TestProcScans]]
- 5 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 5 edges to [[_COMMUNITY_AgentShroud -- USPTO Trademark Application]]
- 4 edges to [[_COMMUNITY_ConsentFramework]]
- 3 edges to [[_COMMUNITY_test_playback_state.c]]
- 3 edges to [[_COMMUNITY_Community 1996]]
- 2 edges to [[_COMMUNITY_version_routes.py]]
- 2 edges to [[_COMMUNITY_FetchOutcome]]
- 2 edges to [[_COMMUNITY_soc.js]]
- 2 edges to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 2 edges to [[_COMMUNITY_trivy_report.py]]
- 2 edges to [[_COMMUNITY_Release Notes - AgentShroud v0.9.0]]
- 2 edges to [[_COMMUNITY_AgentShroud v0.9.0 — Human Interface Testing Gui]]
- 2 edges to [[_COMMUNITY_load_config()]]
- 1 edge to [[_COMMUNITY_AgentShroud Device Pairing Management]]
- 1 edge to [[_COMMUNITY_test_trust_manager.py]]
- 1 edge to [[_COMMUNITY_TestNormalizeForSpeech]]
- 1 edge to [[_COMMUNITY_test_scorecard_integrity.py]]
- 1 edge to [[_COMMUNITY_TestPathIsolationManager]]
- 1 edge to [[_COMMUNITY_ResourceGuard]]
- 1 edge to [[_COMMUNITY_SOCWebSocketHandler]]
- 1 edge to [[_COMMUNITY_AgentRegistry]]
- 1 edge to [[_COMMUNITY_ServiceManager]]
- 1 edge to [[_COMMUNITY_discover_upstream_versions.py]]
- 1 edge to [[_COMMUNITY_Pre-Deployment Checklist]]
- 1 edge to [[_COMMUNITY_tts.py]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_Skill Create PR with Pre-Flight Audit (CRPR)]]

## Top bridge nodes
- [[BaseModel]] - degree 87, connects to 27 communities
- [[SCLCaller]] - degree 50, connects to 5 communities
- [[AuditResult]] - degree 36, connects to 4 communities
- [[ServiceManager]] - degree 109, connects to 3 communities
- [[ContributorManager]] - degree 59, connects to 3 communities