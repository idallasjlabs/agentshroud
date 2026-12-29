---
type: community
members: 54
---

# ingest_api/main.py

**Members:** 54 nodes

## Members
- [[.__init__()_141]] - code - gateway/soc/auth.py
- [[.__init__()_142]] - code - gateway/soc/contributors.py
- [[._build_record()]] - code - gateway/soc/contributors.py
- [[._ensure_rbac()]] - code - gateway/soc/contributors.py
- [[._ensure_teams()]] - code - gateway/soc/contributors.py
- [[._load_paused_ids()]] - code - gateway/soc/contributors.py
- [[.body_not_empty()]] - code - gateway/ingest_api/models.py
- [[.get_contributor()]] - code - gateway/soc/contributors.py
- [[.is_group_admin()_1]] - code - gateway/soc/auth.py
- [[.is_owner()_2]] - code - gateway/soc/auth.py
- [[.list_contributors()]] - code - gateway/soc/contributors.py
- [[.subject_not_empty()]] - code - gateway/ingest_api/models.py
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
- [[EmailSendRequest]] - code - gateway/ingest_api/models.py
- [[EmergencyBlockRequest]] - code - gateway/soc/router.py
- [[LoginRequest]] - code - gateway/soc/router.py
- [[RBACManager_2]] - code - gateway/soc/auth.py
- [[RenameGroupRequest]] - code - gateway/soc/router.py
- [[Request_7]] - code - gateway/soc/router.py
- [[Request to send an email through the gateway (P3 channel ownership).      The b]] - rationale - gateway/ingest_api/models.py
- [[Resolved identity of the SCL caller, including role and user_id.]] - rationale - gateway/soc/auth.py
- [[Role_2]] - code - gateway/soc/auth.py
- [[SCLCaller]] - code - gateway/soc/auth.py
- [[SCLConfirmationRequired]] - code - gateway/soc/models.py
- [[SCLInterface]] - code - gateway/soc/models.py
- [[SCLInterface_1]] - code - gateway/soc/router.py
- [[ScanRequest_1]] - code - gateway/soc/router.py
- [[SetLogLevelRequest]] - code - gateway/soc/router.py
- [[SetModeRequest]] - code - gateway/soc/router.py
- [[SetModuleModeRequest]] - code - gateway/soc/router.py
- [[SetRoleRequest]] - code - gateway/soc/router.py
- [[SetUserModeRequest]] - code - gateway/soc/router.py
- [[UpdateDisplayNameRequest]] - code - gateway/soc/router.py
- [[WebSocket_5]] - code - gateway/soc/router.py
- [[soc_websocket()]] - code - gateway/soc/router.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ingest_api/mainpy
SORT file.name ASC
```

## Connections to other communities
- 76 edges to [[_COMMUNITY_AgentTarget]]
- 26 edges to [[_COMMUNITY_GSDE&G Skills Reference Guide]]
- 22 edges to [[_COMMUNITY_TrustManager]]
- 17 edges to [[_COMMUNITY_Telegram Formatting Rule (bold only, no headers]]
- 12 edges to [[_COMMUNITY_Development Workflow Read-Only Filesystem Strat]]
- 6 edges to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 6 edges to [[_COMMUNITY_Credential Management - 1Password Integration]]
- 5 edges to [[_COMMUNITY_TestProcScans]]
- 4 edges to [[_COMMUNITY_KeyRotationManager]]
- 3 edges to [[_COMMUNITY_Canvas Skill]]
- 3 edges to [[_COMMUNITY_Release Notes - AgentShroud v0.9.0]]
- 3 edges to [[_COMMUNITY_Community 1996]]
- 3 edges to [[_COMMUNITY_AgentShroud -- USPTO Trademark Application]]
- 2 edges to [[_COMMUNITY_version_routes.py]]
- 2 edges to [[_COMMUNITY_SecurityConfig]]
- 2 edges to [[_COMMUNITY_trivy_report.py]]
- 2 edges to [[_COMMUNITY_test_playback_state.c]]
- 2 edges to [[_COMMUNITY_AWS Cloud Management & FinOps Agent]]
- 2 edges to [[_COMMUNITY_TestBuildCollaboratorSafeInfoResponse]]
- 2 edges to [[_COMMUNITY_discover_upstream_versions.py]]
- 1 edge to [[_COMMUNITY_AgentShroud Device Pairing Management]]
- 1 edge to [[_COMMUNITY_KillSwitchMonitor]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_TestNormalizeForSpeech]]
- 1 edge to [[_COMMUNITY_hermesworkspacejira_dev_ticket.py]]
- 1 edge to [[_COMMUNITY_TestEgressTelegramNotify]]
- 1 edge to [[_COMMUNITY_url_analyzer.py]]
- 1 edge to [[_COMMUNITY_group_config.py]]
- 1 edge to [[_COMMUNITY_DelegationManager]]
- 1 edge to [[_COMMUNITY_TestPathIsolationManager]]
- 1 edge to [[_COMMUNITY_ResourceGuard]]
- 1 edge to [[_COMMUNITY_Enum]]
- 1 edge to [[_COMMUNITY_🟢 INFO (nice to have)]]
- 1 edge to [[_COMMUNITY_ServiceManager]]
- 1 edge to [[_COMMUNITY__make_cve()]]
- 1 edge to [[_COMMUNITY_tts.py]]
- 1 edge to [[_COMMUNITY_load_config()]]
- 1 edge to [[_COMMUNITY_Skill Create PR with Pre-Flight Audit (CRPR)]]

## Top bridge nodes
- [[BaseModel]] - degree 87, connects to 30 communities
- [[SCLCaller]] - degree 47, connects to 6 communities
- [[ContributorManager]] - degree 57, connects to 4 communities
- [[SCLConfirmationRequired]] - degree 36, connects to 4 communities
- [[AuditResult]] - degree 34, connects to 3 communities