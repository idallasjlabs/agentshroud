---
type: community
members: 40
---

# lifespan.py

**Members:** 40 nodes

## Members
- [[NOTE Gateway-side Slack Socket Mode listener removed.]] - rationale - gateway/ingest_api/lifespan.py
- [[dot-filter()]] - code - gateway/ingest_api/lifespan.py
- [[dot-test_lifespan_uvicorn_warning_filter_drops_invalid_http_noise()]] - code - gateway/tests/test_config_validation.py
- [[Application lifespan management for the AgentShroud Gateway]] - rationale - gateway/ingest_api/lifespan.py
- [[Attach BufferHandler to the root agentshroud logger.]] - rationale - gateway/web/dashboard_endpoints.py
- [[FastAPI_3]] - code
- [[FastAPI lifespan - startup and shutdown]] - rationale - gateway/ingest_api/lifespan.py
- [[Fully initialized async client with lifespan.]] - rationale - gateway/tests/test_e2e.py
- [[Install warning filter once for uvicorn logger.]] - rationale - gateway/ingest_api/lifespan.py
- [[Lifespan filter should suppress repeated malformed HTTP warning noise.]] - rationale - gateway/tests/test_config_validation.py
- [[LogRecord_1]] - code
- [[Resolve each configured bot's OWN Telegram token, distinct from the default.…]] - rationale - gateway/ingest_api/lifespan.py
- [[Suppress noisy uvicorn warning spam for malformed probe traffic.]] - rationale - gateway/ingest_api/lifespan.py
- [[_DropInvalidHTTPRequestFilter]] - code - gateway/ingest_api/lifespan.py
- [[_alert_sanitize()]] - code - gateway/ingest_api/lifespan.py
- [[_audit_chain_heartbeat()]] - code - gateway/ingest_api/lifespan.py
- [[_build_per_bot_telegram_tokens()]] - code - gateway/ingest_api/lifespan.py
- [[_check_trivy_report()]] - code - gateway/ingest_api/lifespan.py
- [[_handle()_2]] - code - gateway/ingest_api/lifespan.py
- [[_handle()_3]] - code - gateway/ingest_api/lifespan.py
- [[_install_uvicorn_warning_filter()]] - code - gateway/ingest_api/lifespan.py
- [[_on_config_reload()]] - code - gateway/ingest_api/lifespan.py
- [[_op_authenticate()]] - code - gateway/ingest_api/lifespan.py
- [[_pipe()_1]] - code - gateway/ingest_api/lifespan.py
- [[_pipe()_2]] - code - gateway/ingest_api/lifespan.py
- [[_prewarm_op()]] - code - gateway/ingest_api/lifespan.py
- [[_report_sanitize()]] - code - gateway/ingest_api/lifespan.py
- [[_resource_alert_bridge()_1]] - code - gateway/ingest_api/lifespan.py
- [[_run_canvas_proxy()]] - code - gateway/ingest_api/lifespan.py
- [[_run_hermes_api_forwarder()]] - code - gateway/ingest_api/lifespan.py
- [[_run_hermes_dashboard_forwarder()]] - code - gateway/ingest_api/lifespan.py
- [[_run_initial_scan_if_needed()]] - code - gateway/ingest_api/lifespan.py
- [[_run_security_scheduler()]] - code - gateway/ingest_api/lifespan.py
- [[_verify_bot_image()]] - code - gateway/ingest_api/lifespan.py
- [[_wazuh_periodic()]] - code - gateway/ingest_api/lifespan.py
- [[client()_8]] - code - gateway/tests/test_e2e.py
- [[fixture_56]] - code
- [[install_log_handler()]] - code - gateway/web/dashboard_endpoints.py
- [[lifespan()]] - code - gateway/ingest_api/lifespan.py
- [[lifespan.py]] - code - gateway/ingest_api/lifespan.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/lifespanpy
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 9 edges to [[_COMMUNITY_middleware.py]]
- 7 edges to [[_COMMUNITY_ingest_apimain.py]]
- 7 edges to [[_COMMUNITY_MCPProxy]]
- 7 edges to [[_COMMUNITY_AgentRegistry]]
- 7 edges to [[_COMMUNITY_TrustLevel]]
- 5 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 5 edges to [[_COMMUNITY_MCPPolicyEngine]]
- 5 edges to [[_COMMUNITY_PrivacyPolicyEnforcer]]
- 4 edges to [[_COMMUNITY_TrustManager]]
- 4 edges to [[_COMMUNITY_run]]
- 4 edges to [[_COMMUNITY_test_key_vault.py]]
- 4 edges to [[_COMMUNITY_RateLimitGuard]]
- 4 edges to [[_COMMUNITY_DataExfilVolumeGuard]]
- 4 edges to [[_COMMUNITY_PIISanitizer]]
- 4 edges to [[_COMMUNITY_FalcoAlertWatcher]]
- 4 edges to [[_COMMUNITY_HTTPConnectProxy]]
- 4 edges to [[_COMMUNITY_WebProxyConfig]]
- 4 edges to [[_COMMUNITY_test_dns_canvas_coverage.py]]
- 4 edges to [[_COMMUNITY_test_security_audit.py]]
- 4 edges to [[_COMMUNITY_test_all_modules_enforce.py]]
- 4 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY_UserSessionManager]]
- 3 edges to [[_COMMUNITY_TestOutboundInfoFilter]]
- 3 edges to [[_COMMUNITY_DataLedger]]
- 3 edges to [[_COMMUNITY_PromptGuard]]
- 3 edges to [[_COMMUNITY_app]]
- 3 edges to [[_COMMUNITY_daily_cve_report.py]]
- 2 edges to [[_COMMUNITY_EncryptedStore]]
- 2 edges to [[_COMMUNITY_DelegationPrivilege]]
- 2 edges to [[_COMMUNITY_AlertDispatcher]]
- 2 edges to [[_COMMUNITY_EgressPolicy]]
- 2 edges to [[_COMMUNITY_EnvelopeSigner]]
- 2 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 2 edges to [[_COMMUNITY_EgressFilter]]
- 2 edges to [[_COMMUNITY_TestConfigValidation]]
- 2 edges to [[_COMMUNITY_ReportStore]]
- 2 edges to [[_COMMUNITY_SSHProxy]]
- 2 edges to [[_COMMUNITY_ConfigIntegrityMonitor]]
- 2 edges to [[_COMMUNITY_LLMProxy]]
- 2 edges to [[_COMMUNITY_KeyVault]]
- 2 edges to [[_COMMUNITY_OutputSchemaEnforcer]]
- 2 edges to [[_COMMUNITY_GroupRegistry]]
- 2 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 2 edges to [[_COMMUNITY_test_ws_e_rt2_inbound_encoding.py]]
- 2 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 2 edges to [[_COMMUNITY_AuditStore]]
- 2 edges to [[_COMMUNITY_HeuristicClassifier]]
- 2 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 2 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 2 edges to [[_COMMUNITY_AlertTelegramRelay]]
- 2 edges to [[_COMMUNITY_DriftDetector]]
- 2 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_EgressTelegramNotifier]]
- 2 edges to [[_COMMUNITY_NetworkValidator]]
- 2 edges to [[_COMMUNITY_DifferentialPIIDetector]]
- 2 edges to [[_COMMUNITY_ToolResultInjectionScanner]]
- 2 edges to [[_COMMUNITY_CanaryTripwire]]
- 2 edges to [[_COMMUNITY_DNSBlocklist]]
- 2 edges to [[_COMMUNITY_ContextGuard]]
- 2 edges to [[_COMMUNITY_CronStateMonitor]]
- 2 edges to [[_COMMUNITY_ResourceGuard]]
- 2 edges to [[_COMMUNITY_read_secret]]
- 2 edges to [[_COMMUNITY_test_config_hot_reload.py]]
- 2 edges to [[_COMMUNITY_test_canary.py]]
- 2 edges to [[_COMMUNITY_dashboard_endpoints.py]]
- 2 edges to [[_COMMUNITY_get_wazuh_summary]]
- 2 edges to [[_COMMUNITY_EgressFilterConfig]]
- 1 edge to [[_COMMUNITY_BufferHandler]]
- 1 edge to [[_COMMUNITY_ProxyResult]]
- 1 edge to [[_COMMUNITY__t]]
- 1 edge to [[_COMMUNITY_TrustConfig]]
- 1 edge to [[_COMMUNITY_test_dashboard_endpoints.py]]
- 1 edge to [[_COMMUNITY_test_main_simple.py]]
- 1 edge to [[_COMMUNITY_test_soc_egress_endpoints.py]]
- 1 edge to [[_COMMUNITY_canvas_proxy.py]]
- 1 edge to [[_COMMUNITY_test_image_verifier.py]]
- 1 edge to [[_COMMUNITY_test_lifespan_prune.py]]
- 1 edge to [[_COMMUNITY_get_trivy_summary]]
- 1 edge to [[_COMMUNITY_test_security_toolchain.py]]
- 1 edge to [[_COMMUNITY_web_proxy.py]]
- 1 edge to [[_COMMUNITY_KillSwitchConfig]]
- 1 edge to [[_COMMUNITY_EdgeStore]]
- 1 edge to [[_COMMUNITY_parse_trivy_output]]
- 1 edge to [[_COMMUNITY_test_hermes_forwarder_drops_non_http]]

## Top bridge nodes
- [[lifespan.py]] - degree 137, connects to 77 communities
- [[lifespan()]] - degree 119, connects to 68 communities
- [[client()_8]] - degree 5, connects to 2 communities
- [[install_log_handler()]] - degree 5, connects to 2 communities
- [[_DropInvalidHTTPRequestFilter]] - degree 6, connects to 1 community
