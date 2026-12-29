---
type: community
members: 83
---

# gen.py

**Members:** 83 nodes

## Members
- [[NOTE Gateway-side Slack Socket Mode listener removed.]] - rationale - gateway/ingest_api/lifespan.py
- [[.__init__()_27]] - code - gateway/ingest_api/event_bus.py
- [[._make_rbac()]] - code - gateway/tests/test_rbac.py
- [[._store_path()]] - code - gateway/tests/test_rbac.py
- [[.emit()]] - code - gateway/ingest_api/event_bus.py
- [[.get_recent()]] - code - gateway/ingest_api/event_bus.py
- [[.get_stats()]] - code - gateway/ingest_api/event_bus.py
- [[.is_member()_1]] - code - gateway/security/rbac_config.py
- [[.subscribe()]] - code - gateway/ingest_api/event_bus.py
- [[.test_add_remove_member()]] - code - gateway/tests/test_rbac.py
- [[.test_auto_groups_created()]] - code - gateway/tests/test_rbac.py
- [[.test_cannot_create_reserved_group_id()]] - code - gateway/tests/test_rbac.py
- [[.test_cannot_delete_auto_group()]] - code - gateway/tests/test_rbac.py
- [[.test_create_custom_group()]] - code - gateway/tests/test_rbac.py
- [[.test_default_config_initialization()]] - code - gateway/tests/test_rbac.py
- [[.test_delete_custom_group()]] - code - gateway/tests/test_rbac.py
- [[.test_everyone_group_contains_all_users()]] - code - gateway/tests/test_rbac.py
- [[.test_get_users_by_role()]] - code - gateway/tests/test_rbac.py
- [[.test_is_member_unknown_group_returns_false()]] - code - gateway/tests/test_rbac.py
- [[.test_load_collab_store_returns_empty_on_corrupt_json()]] - code - gateway/tests/test_rbac.py
- [[.test_load_removed_and_paused_ids_empty_when_no_file()]] - code - gateway/tests/test_rbac.py
- [[.test_owner_and_collaborators_can_be_overridden_from_env()]] - code - gateway/tests/test_rbac.py
- [[.test_pause_and_unpause_collaborator()]] - code - gateway/tests/test_rbac.py
- [[.test_pause_does_not_remove_from_collaborator_role()]] - code - gateway/tests/test_rbac.py
- [[.test_pause_returns_false_on_inner_write_error()]] - code - gateway/tests/test_rbac.py
- [[.test_pause_returns_false_on_io_error()]] - code - gateway/tests/test_rbac.py
- [[.test_persist_and_load_collaborator()]] - code - gateway/tests/test_rbac.py
- [[.test_persist_is_idempotent()]] - code - gateway/tests/test_rbac.py
- [[.test_persist_returns_none_on_inner_write_error()]] - code - gateway/tests/test_rbac.py
- [[.test_persist_returns_none_on_mkdir_error()]] - code - gateway/tests/test_rbac.py
- [[.test_removed_and_paused_ids_coexist_independently()]] - code - gateway/tests/test_rbac.py
- [[.test_removed_dynamic_collaborator_excluded_from_effective_set()]] - code - gateway/tests/test_rbac.py
- [[.test_removed_hardcoded_collaborator_excluded_from_effective_set()]] - code - gateway/tests/test_rbac.py
- [[.test_revoke_hardcoded_collaborator_records_removal_even_though_never_persisted()]] - code - gateway/tests/test_rbac.py
- [[.test_revoke_removes_dynamic_collaborator_and_records_removal()]] - code - gateway/tests/test_rbac.py
- [[.test_revoke_returns_false_on_inner_write_error()]] - code - gateway/tests/test_rbac.py
- [[.test_revoke_returns_false_on_io_error()]] - code - gateway/tests/test_rbac.py
- [[.test_role_assignment()]] - code - gateway/tests/test_rbac.py
- [[.test_role_hierarchy_checks()]] - code - gateway/tests/test_rbac.py
- [[.test_slack_group_contains_slack_ids()]] - code - gateway/tests/test_rbac.py
- [[.test_telegram_group_contains_numeric_ids()]] - code - gateway/tests/test_rbac.py
- [[.test_unpause_returns_false_on_inner_write_error()]] - code - gateway/tests/test_rbac.py
- [[.test_unpause_returns_false_on_io_error()]] - code - gateway/tests/test_rbac.py
- [[.to_dict()]] - code - gateway/ingest_api/event_bus.py
- [[.unsubscribe()]] - code - gateway/ingest_api/event_bus.py
- [[A single gateway event]] - rationale - gateway/ingest_api/event_bus.py
- [[Any_16]] - code - gateway/ingest_api/event_bus.py
- [[Bug 1 RBACConfig.__post_init__ must exclude persisted-removed IDs from the]] - rationale - gateway/tests/test_rbac.py
- [[Bug 1 revoking a hardcoded default (never in approved_collaborators.json)]] - rationale - gateway/tests/test_rbac.py
- [[Emit an event to all subscribers]] - rationale - gateway/ingest_api/event_bus.py
- [[Env overrides should drive runtime ownercollaborator identity.]] - rationale - gateway/tests/test_rbac.py
- [[EventBus]] - code - gateway/ingest_api/event_bus.py
- [[FastAPI_1]] - code - gateway/ingest_api/lifespan.py
- [[FastAPI lifespan - startup and shutdown]] - rationale - gateway/ingest_api/lifespan.py
- [[GatewayEvent]] - code - gateway/ingest_api/event_bus.py
- [[GroupRegistry]] - code - gateway/security/rbac_config.py
- [[Install warning filter once for uvicorn logger.]] - rationale - gateway/ingest_api/lifespan.py
- [[Manages user groups including auto-groups and custom groups.]] - rationale - gateway/security/rbac_config.py
- [[Pausing is access-gating only, not a roleremoval change (constraint check).]] - rationale - gateway/tests/test_rbac.py
- [[RBACConfig_3]] - code - gateway/tests/test_rbac.py
- [[Resolve each configured bot's OWN Telegram token, distinct from the default.]] - rationale - gateway/ingest_api/lifespan.py
- [[Return True if user_id is in the group.]] - rationale - gateway/security/rbac_config.py
- [[Simple in-process event bus with async support]] - rationale - gateway/ingest_api/event_bus.py
- [[Subscribe to all events]] - rationale - gateway/ingest_api/event_bus.py
- [[Suppress noisy uvicorn warning spam for malformed probe traffic.]] - rationale - gateway/ingest_api/lifespan.py
- [[Test default RBAC configuration initialization.]] - rationale - gateway/tests/test_rbac.py
- [[Test dynamic role assignment.]] - rationale - gateway/tests/test_rbac.py
- [[Test getting users by role.]] - rationale - gateway/tests/test_rbac.py
- [[Test role hierarchy helper methods.]] - rationale - gateway/tests/test_rbac.py
- [[TestCollaboratorPersistence]] - code - gateway/tests/test_rbac.py
- [[TestGroupRegistry]] - code - gateway/tests/test_rbac.py
- [[Tests for GroupRegistry auto-groups and custom group management.]] - rationale - gateway/tests/test_rbac.py
- [[Unsubscribe from events]] - rationale - gateway/ingest_api/event_bus.py
- [[Writes to one exclusion set must not clobber the other persisted keys.]] - rationale - gateway/tests/test_rbac.py
- [[_DropInvalidHTTPRequestFilter]] - code - gateway/ingest_api/lifespan.py
- [[_build_per_bot_telegram_tokens()]] - code - gateway/ingest_api/lifespan.py
- [[_install_uvicorn_warning_filter()]] - code - gateway/ingest_api/lifespan.py
- [[event_bus.py]] - code - gateway/ingest_api/event_bus.py
- [[lifespan()_1]] - code - gateway/ingest_api/lifespan.py
- [[lifespan.py]] - code - gateway/ingest_api/lifespan.py
- [[removed_collaborator_ids  paused_collaborator_ids share approved_collaborators.]] - rationale - gateway/tests/test_rbac.py
- [[router.py]] - code - gateway/ingest_api/router.py
- [[websocket.py]] - code - gateway/soc/websocket.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/genpy
SORT file.name ASC
```

## Connections to other communities
- 42 edges to [[_COMMUNITY_TrustManager]]
- 14 edges to [[_COMMUNITY_Canvas Skill]]
- 9 edges to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 8 edges to [[_COMMUNITY__make_cve()]]
- 6 edges to [[_COMMUNITY_hermesskillsi-bsREADME]]
- 6 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 5 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 3 edges to [[_COMMUNITY_Quick Reference Commands]]
- 3 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 3 edges to [[_COMMUNITY_FileSandbox]]
- 3 edges to [[_COMMUNITY_chatbotmain.py]]
- 3 edges to [[_COMMUNITY_api.py]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 2 edges to [[_COMMUNITY_TestProcScans]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_EgressPolicy]]
- 2 edges to [[_COMMUNITY__sleep()]]
- 2 edges to [[_COMMUNITY_A2AMethod]]
- 2 edges to [[_COMMUNITY_Colima & Docker Operations Guide — AgentShroud]]
- 1 edge to [[_COMMUNITY_main.rs]]
- 1 edge to [[_COMMUNITY_FetchOutcome]]
- 1 edge to [[_COMMUNITY_.agentsskillsi-twSKILL]]
- 1 edge to [[_COMMUNITY_AgentShroud Phase 3 - Quick Start Guide]]
- 1 edge to [[_COMMUNITY_SecurityConfig]]
- 1 edge to [[_COMMUNITY_TestEgressTelegramNotify]]
- 1 edge to [[_COMMUNITY_AgentShroud Phase Review — 2026-02-23]]
- 1 edge to [[_COMMUNITY_test_egress_callback_stale.py]]
- 1 edge to [[_COMMUNITY_EgressFilter]]
- 1 edge to [[_COMMUNITY_WebProxyConfig]]
- 1 edge to [[_COMMUNITY_TestRunningImageResolution]]
- 1 edge to [[_COMMUNITY_test_soc_bots.py]]
- 1 edge to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_AgentShroud (system, C4 context)]]
- 1 edge to [[_COMMUNITY_SessionManager]]
- 1 edge to [[_COMMUNITY_MCPInspector]]
- 1 edge to [[_COMMUNITY_KeyVault]]
- 1 edge to [[_COMMUNITY_AgentShroud Access Control Matrix]]
- 1 edge to [[_COMMUNITY_session-prompt-setup.sh]]
- 1 edge to [[_COMMUNITY_GroupApprovalRouter]]
- 1 edge to [[_COMMUNITY_RateLimiter]]
- 1 edge to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]
- 1 edge to [[_COMMUNITY_auto_remediate_cves.py]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 1 edge to [[_COMMUNITY_test_trust_manager.py]]
- 1 edge to [[_COMMUNITY_AgentShroud Docker Configuration]]
- 1 edge to [[_COMMUNITY_test_security_integration.py]]
- 1 edge to [[_COMMUNITY__wrap_response()]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_ModuleStatsCollector]]
- 1 edge to [[_COMMUNITY_EgressFilterConfig]]
- 1 edge to [[_COMMUNITY_migrate-cve-registry-ghsa.py]]
- 1 edge to [[_COMMUNITY__FakeHTTPResponse]]
- 1 edge to [[_COMMUNITY_ProxyDashboard]]
- 1 edge to [[_COMMUNITY__make_tm()]]
- 1 edge to [[_COMMUNITY_test_redteam_probes.py]]
- 1 edge to [[_COMMUNITY_alert_dispatcher.py]]
- 1 edge to [[_COMMUNITY__make_proxy()]]
- 1 edge to [[_COMMUNITY_Enum]]
- 1 edge to [[_COMMUNITY_AgentShroud -- USPTO Trademark Application]]
- 1 edge to [[_COMMUNITY_Telegram Formatting Rule (bold only, no headers]]
- 1 edge to [[_COMMUNITY_AgentRegistry]]

## Top bridge nodes
- [[lifespan()_1]] - degree 82, connects to 52 communities
- [[_DropInvalidHTTPRequestFilter]] - degree 14, connects to 8 communities
- [[FastAPI_1]] - degree 11, connects to 7 communities
- [[EventBus]] - degree 26, connects to 5 communities
- [[event_bus.py]] - degree 8, connects to 5 communities