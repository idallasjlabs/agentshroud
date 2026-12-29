---
type: community
members: 70
---

# ingest_api/main.py

**Members:** 70 nodes

## Members
- [[.__init__()_142]] - code - gateway/soc/contributors.py
- [[.is_group_admin()_1]] - code - gateway/soc/auth.py
- [[.is_owner()_2]] - code - gateway/soc/auth.py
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
- [[Exchange gateway token for a session cookie.]] - rationale - gateway/soc/router.py
- [[Execute a kill switch mode via the shared engine-backed implementation.      SCR]] - rationale - gateway/soc/router.py
- [[ForwardResponse]] - code - gateway/ingest_api/models.py
- [[In-place openclaw upgrade runs npm install -g inside the bot container.      No]] - rationale - gateway/soc/router.py
- [[JSONResponse_1]] - code - gateway/soc/router.py
- [[LoginRequest]] - code - gateway/soc/router.py
- [[Proxy Google Gemini API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Proxy native Ollama API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Pull the latest Hermes Agent image and restart the container.      Unlike OpenCl]] - rationale - gateway/soc/router.py
- [[Pull the latest image for a container and restart it.]] - rationale - gateway/soc/router.py
- [[RenameGroupRequest]] - code - gateway/soc/router.py
- [[Request_7]] - code - gateway/soc/router.py
- [[Resolved identity of the SCL caller, including role and user_id.]] - rationale - gateway/soc/auth.py
- [[Response after content is ingested, sanitized, and logged]] - rationale - gateway/ingest_api/models.py
- [[Run a command inside the agentshroud-openclaw container via the Docker socket.]] - rationale - gateway/soc/router.py
- [[Run a shell command on the Docker Compose host via SSH.      Requires AGENTSHROU]] - rationale - gateway/soc/router.py
- [[SCLCaller]] - code - gateway/soc/auth.py
- [[SCLConfirmationRequired]] - code - gateway/soc/models.py
- [[SCLInterface]] - code - gateway/soc/models.py
- [[SCLInterface_1]] - code - gateway/soc/router.py
- [[ScanRequest_1]] - code - gateway/soc/router.py
- [[ServiceActionRequest]] - code - gateway/soc/router.py
- [[SetLogLevelRequest]] - code - gateway/soc/router.py
- [[SetModeRequest]] - code - gateway/soc/router.py
- [[SetModuleModeRequest]] - code - gateway/soc/router.py
- [[SetRoleRequest]] - code - gateway/soc/router.py
- [[SetUserModeRequest]] - code - gateway/soc/router.py
- [[UpdateDisplayNameRequest]] - code - gateway/soc/router.py
- [[WebSocket_5]] - code - gateway/soc/router.py
- [[_confirmation_required()]] - code - gateway/soc/router.py
- [[_docker_exec_bot()]] - code - gateway/soc/router.py
- [[_run_killswitch()]] - code - gateway/soc/router.py
- [[_ssh_compose()]] - code - gateway/soc/router.py
- [[auth_login()]] - code - gateway/soc/router.py
- [[google_api_proxy()]] - code - gateway/ingest_api/main.py
- [[killswitch_disconnect()]] - code - gateway/soc/router.py
- [[killswitch_freeze()]] - code - gateway/soc/router.py
- [[killswitch_shutdown()]] - code - gateway/soc/router.py
- [[ollama_api_proxy()]] - code - gateway/ingest_api/main.py
- [[rebuild_all_services()]] - code - gateway/soc/router.py
- [[restart_service()_1]] - code - gateway/soc/router.py
- [[rollback_gateway()]] - code - gateway/soc/router.py
- [[stop_service()_1]] - code - gateway/soc/router.py
- [[update_service()]] - code - gateway/soc/router.py
- [[upgrade_bot()]] - code - gateway/soc/router.py
- [[upgrade_gateway()]] - code - gateway/soc/router.py
- [[upgrade_hermes()]] - code - gateway/soc/router.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ingest_api/mainpy
SORT file.name ASC
```

## Connections to other communities
- 119 edges to [[_COMMUNITY_AgentTarget]]
- 32 edges to [[_COMMUNITY_GSDE&G Skills Reference Guide]]
- 23 edges to [[_COMMUNITY_TrustManager]]
- 13 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 12 edges to [[_COMMUNITY_.claudesettings.json (hook + permission wiring)]]
- 8 edges to [[_COMMUNITY_wakeword.c]]
- 6 edges to [[_COMMUNITY_KeyRotationManager]]
- 6 edges to [[_COMMUNITY_lifespan.py]]
- 6 edges to [[_COMMUNITY_Function Details]]
- 5 edges to [[_COMMUNITY_TestProcScans]]
- 5 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 4 edges to [[_COMMUNITY_Canvas Skill]]
- 3 edges to [[_COMMUNITY_Release Notes - AgentShroud v0.9.0]]
- 2 edges to [[_COMMUNITY_version_routes.py]]
- 2 edges to [[_COMMUNITY_TestOpenAPIContract]]
- 2 edges to [[_COMMUNITY_FetchOutcome]]
- 2 edges to [[_COMMUNITY__make_proxy()]]
- 2 edges to [[_COMMUNITY_trivy_report.py]]
- 2 edges to [[_COMMUNITY_ResourceGuard]]
- 2 edges to [[_COMMUNITY_test_playback_state.c]]
- 2 edges to [[_COMMUNITY_Community 1996]]
- 2 edges to [[_COMMUNITY_TestBuildCollaboratorSafeInfoResponse]]
- 2 edges to [[_COMMUNITY_discover_upstream_versions.py]]
- 2 edges to [[_COMMUNITY_load_config()]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_TestNormalizeForSpeech]]
- 1 edge to [[_COMMUNITY_Community 701]]
- 1 edge to [[_COMMUNITY_TestEgressTelegramNotify]]
- 1 edge to [[_COMMUNITY_group_config.py]]
- 1 edge to [[_COMMUNITY_HTTPConnectProxy]]
- 1 edge to [[_COMMUNITY_🟢 INFO (nice to have)]]
- 1 edge to [[_COMMUNITY_ServiceManager]]
- 1 edge to [[_COMMUNITY_Community 1406]]
- 1 edge to [[_COMMUNITY__wrap_response()]]
- 1 edge to [[_COMMUNITY_AgentShroud -- USPTO Trademark Application]]
- 1 edge to [[_COMMUNITY_Community 700]]
- 1 edge to [[_COMMUNITY_Community 719]]

## Top bridge nodes
- [[BaseModel]] - degree 87, connects to 27 communities
- [[SCLCaller]] - degree 47, connects to 6 communities
- [[JSONResponse_1]] - degree 37, connects to 5 communities
- [[ContributorManager]] - degree 57, connects to 4 communities
- [[SCLConfirmationRequired]] - degree 36, connects to 3 communities