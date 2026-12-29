---
type: community
members: 73
---

# MiddlewareManager

**Members:** 73 nodes

## Members
- [[NOTE Gateway-side Slack Socket Mode listener removed.]] - rationale - gateway/ingest_api/lifespan.py
- [[.__init__()_27]] - code - gateway/ingest_api/event_bus.py
- [[.__init__()_79]] - code - gateway/security/context_integrity.py
- [[.__init__()_123]] - code - gateway/security/prompt_protection.py
- [[._calculate_similarity()]] - code - gateway/security/prompt_protection.py
- [[._compile_detection_patterns()_1]] - code - gateway/security/prompt_protection.py
- [[._load_protected_content()]] - code - gateway/security/prompt_protection.py
- [[._redact_fuzzy_match()]] - code - gateway/security/prompt_protection.py
- [[.add_protected_content()]] - code - gateway/security/prompt_protection.py
- [[.emit()]] - code - gateway/ingest_api/event_bus.py
- [[.filter()_1]] - code - gateway/ingest_api/lifespan.py
- [[.get_protection_stats()]] - code - gateway/security/prompt_protection.py
- [[.get_recent()]] - code - gateway/ingest_api/event_bus.py
- [[.get_stats()]] - code - gateway/ingest_api/event_bus.py
- [[.register_bot_hostnames()]] - code - gateway/security/prompt_protection.py
- [[.scan_response()_2]] - code - gateway/security/prompt_protection.py
- [[.subscribe()]] - code - gateway/ingest_api/event_bus.py
- [[.test_get_module_mode_no_env_override()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_global_monitor_override_downgrades_all()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_lifespan_uvicorn_warning_filter_drops_invalid_http_noise()]] - code - gateway/tests/test_config_validation.py
- [[.to_dict()]] - code - gateway/ingest_api/event_bus.py
- [[.unsubscribe()]] - code - gateway/ingest_api/event_bus.py
- [[A piece of content that should be protected from disclosure.]] - rationale - gateway/security/prompt_protection.py
- [[AGENTSHROUD_MODE=monitor must downgrade ALL modules to monitor.]] - rationale - gateway/tests/test_all_modules_enforce.py
- [[Add bot container hostnames to the infrastructure detection patterns.          C]] - rationale - gateway/security/prompt_protection.py
- [[Add content to the protected registry.          Args             name Identifi]] - rationale - gateway/security/prompt_protection.py
- [[Any_16]] - code - gateway/ingest_api/event_bus.py
- [[Any_45]] - code - gateway/security/context_integrity.py
- [[Any_60]] - code - gateway/security/prompt_protection.py
- [[Attach BufferHandler to the root agentshroud logger.]] - rationale - gateway/web/dashboard_endpoints.py
- [[CI has no real agentshroud.yaml (gitignored, per-deployment secret     config) —]] - rationale - gateway/tests/conftest.py
- [[Calculate similarity between text and protected content.]] - rationale - gateway/security/prompt_protection.py
- [[Compile regex patterns for detecting disclosure attempts.]] - rationale - gateway/security/prompt_protection.py
- [[ContextIntegrityScorer]] - code - gateway/security/context_integrity.py
- [[Emit an event to all subscribers]] - rationale - gateway/ingest_api/event_bus.py
- [[EventBus]] - code - gateway/ingest_api/event_bus.py
- [[FastAPI_1]] - code - gateway/ingest_api/lifespan.py
- [[FastAPI lifespan - startup and shutdown]] - rationale - gateway/ingest_api/lifespan.py
- [[Get statistics about the protection system.]] - rationale - gateway/security/prompt_protection.py
- [[Initialize prompt protection system.          Args             config Configur]] - rationale - gateway/security/prompt_protection.py
- [[Install warning filter once for uvicorn logger.]] - rationale - gateway/ingest_api/lifespan.py
- [[Lifespan filter should suppress repeated malformed HTTP warning noise.]] - rationale - gateway/tests/test_config_validation.py
- [[Load protected content from configured sources.]] - rationale - gateway/security/prompt_protection.py
- [[Log warnings for any core modules running in monitor mode.]] - rationale - gateway/ingest_api/config.py
- [[LogRecord_1]] - code - gateway/ingest_api/lifespan.py
- [[Main system prompt protection engine.      Maintains fingerprints of sensitive c]] - rationale - gateway/security/prompt_protection.py
- [[PromptProtection]] - code - gateway/security/prompt_protection.py
- [[ProtectedContent]] - code - gateway/security/prompt_protection.py
- [[Redact text that fuzzy matches protected content.]] - rationale - gateway/security/prompt_protection.py
- [[RedactionResult_2]] - code - gateway/security/prompt_protection.py
- [[Regression (SCRUM-61) apialerts used to call event_bus.publish(),     a metho]] - rationale - gateway/tests/test_alert_telegram_relay.py
- [[Resolve each configured bot's OWN Telegram token, distinct from the default.]] - rationale - gateway/ingest_api/lifespan.py
- [[Resolve the config file path using the same search order as load_config().]] - rationale - gateway/ingest_api/config.py
- [[Result of scanning and redacting content.]] - rationale - gateway/security/prompt_protection.py
- [[Return module mode, respecting the global permissive override.]] - rationale - gateway/ingest_api/config.py
- [[Scan text for protected content and return redacted version.          Args]] - rationale - gateway/security/prompt_protection.py
- [[Scores the integrity of a session's context.      Usage          scorer = Cont]] - rationale - gateway/security/context_integrity.py
- [[Simple in-process event bus with async support]] - rationale - gateway/ingest_api/event_bus.py
- [[Subscribe to all events]] - rationale - gateway/ingest_api/event_bus.py
- [[Suppress noisy uvicorn warning spam for malformed probe traffic.]] - rationale - gateway/ingest_api/lifespan.py
- [[Unsubscribe from events]] - rationale - gateway/ingest_api/event_bus.py
- [[_DropInvalidHTTPRequestFilter]] - code - gateway/ingest_api/lifespan.py
- [[_build_per_bot_telegram_tokens()]] - code - gateway/ingest_api/lifespan.py
- [[_ensure_agentshroud_config_resolvable()]] - code - gateway/tests/conftest.py
- [[_install_uvicorn_warning_filter()]] - code - gateway/ingest_api/lifespan.py
- [[check_monitor_mode_warnings()]] - code - gateway/ingest_api/config.py
- [[get_module_mode()]] - code - gateway/ingest_api/config.py
- [[install_log_handler()]] - code - gateway/web/dashboard_endpoints.py
- [[lifespan()_1]] - code - gateway/ingest_api/lifespan.py
- [[lifespan.py]] - code - gateway/ingest_api/lifespan.py
- [[prompt_protection.py]] - code - gateway/security/prompt_protection.py
- [[resolve_config_path()]] - code - gateway/ingest_api/config.py
- [[test_api_alerts_endpoint_emits_bus_event()]] - code - gateway/tests/test_alert_telegram_relay.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MiddlewareManager
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 16 edges to [[_COMMUNITY_Canvas Skill]]
- 10 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 9 edges to [[_COMMUNITY_Quick Reference Commands]]
- 8 edges to [[_COMMUNITY_hermesskillsi-bsREADME]]
- 8 edges to [[_COMMUNITY_lifespan.py]]
- 7 edges to [[_COMMUNITY_FetchOutcome]]
- 7 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 6 edges to [[_COMMUNITY_Browser — Secure Browser Automation (SKILL)]]
- 6 edges to [[_COMMUNITY_chatbotmain.py]]
- 6 edges to [[_COMMUNITY_SessionManager]]
- 5 edges to [[_COMMUNITY_AsyncMock]]
- 5 edges to [[_COMMUNITY_gen.py]]
- 5 edges to [[_COMMUNITY_migrate-cve-registry-ghsa.py]]
- 4 edges to [[_COMMUNITY_TestProcScans]]
- 4 edges to [[_COMMUNITY_._run_and_read()]]
- 4 edges to [[_COMMUNITY_TrustManager]]
- 4 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 4 edges to [[_COMMUNITY_EgressPolicy]]
- 4 edges to [[_COMMUNITY_AgentShroud Phase 3 - Quick Start Guide]]
- 4 edges to [[_COMMUNITY__sleep()]]
- 4 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 4 edges to [[_COMMUNITY_Colima & Docker Operations Guide — AgentShroud]]
- 4 edges to [[_COMMUNITY_jira_weekly_review.py]]
- 4 edges to [[_COMMUNITY_plan_remediation()]]
- 3 edges to [[_COMMUNITY_.agentsskillsi-twSKILL]]
- 3 edges to [[_COMMUNITY_test_agent_cve_registry.py]]
- 3 edges to [[_COMMUNITY_iCloud Services]]
- 3 edges to [[_COMMUNITY__wrap_response()]]
- 3 edges to [[_COMMUNITY_EgressFilterConfig]]
- 2 edges to [[_COMMUNITY_main.rs]]
- 2 edges to [[_COMMUNITY_AgentRegistry]]
- 2 edges to [[_COMMUNITY_AgentShroud Phase Review — 2026-02-23]]
- 2 edges to [[_COMMUNITY_test_egress_callback_stale.py]]
- 2 edges to [[_COMMUNITY_TrustConfig]]
- 2 edges to [[_COMMUNITY_WebProxyConfig]]
- 2 edges to [[_COMMUNITY_TestRunningImageResolution]]
- 2 edges to [[_COMMUNITY_test_soc_bots.py]]
- 2 edges to [[_COMMUNITY_AgentShroud (system, C4 context)]]
- 2 edges to [[_COMMUNITY_KeyVault]]
- 2 edges to [[_COMMUNITY_AgentShroud Access Control Matrix]]
- 2 edges to [[_COMMUNITY_GroupApprovalRouter]]
- 2 edges to [[_COMMUNITY_RateLimiter]]
- 2 edges to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]
- 2 edges to [[_COMMUNITY_test_security_audit.py]]
- 2 edges to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 2 edges to [[_COMMUNITY_AgentShroud Docker Configuration]]
- 2 edges to [[_COMMUNITY_test_security_integration.py]]
- 2 edges to [[_COMMUNITY_ModuleStatsCollector]]
- 2 edges to [[_COMMUNITY__FakeHTTPResponse]]
- 2 edges to [[_COMMUNITY_ProxyDashboard]]
- 2 edges to [[_COMMUNITY_test_redteam_probes.py]]
- 2 edges to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 2 edges to [[_COMMUNITY_compute_scorecard()]]
- 1 edge to [[_COMMUNITY_soc.js]]
- 1 edge to [[_COMMUNITY_brand-guidelines]]
- 1 edge to [[_COMMUNITY_TestNormalizeForSpeech]]
- 1 edge to [[_COMMUNITY_encrypted_store.py]]
- 1 edge to [[_COMMUNITY_test_a2a_proxy.py]]
- 1 edge to [[_COMMUNITY_Function Details]]
- 1 edge to [[_COMMUNITY_iCloud Services Setup - Complete Guide]]
- 1 edge to [[_COMMUNITY__make_cve()]]
- 1 edge to [[_COMMUNITY_DNSFilterConfig]]
- 1 edge to [[_COMMUNITY_AgentShroud Falco Detection Rules]]
- 1 edge to [[_COMMUNITY_.mcp.json]]
- 1 edge to [[_COMMUNITY_.scan()]]
- 1 edge to [[_COMMUNITY_ControlCenter]]
- 1 edge to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_TestEgressTelegramNotify]]
- 1 edge to [[_COMMUNITY_hermesSOUL]]
- 1 edge to [[_COMMUNITY_postmortem]]

## Top bridge nodes
- [[lifespan.py]] - degree 103, connects to 58 communities
- [[lifespan()_1]] - degree 83, connects to 45 communities
- [[EventBus]] - degree 27, connects to 7 communities
- [[_DropInvalidHTTPRequestFilter]] - degree 14, connects to 7 communities
- [[FastAPI_1]] - degree 11, connects to 7 communities