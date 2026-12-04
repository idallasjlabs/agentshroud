---
type: community
members: 31
---

# lifespan.py

**Members:** 31 nodes

## Members
- [[NOTE Gateway-side Slack Socket Mode listener removed.]] - rationale - gateway/ingest_api/lifespan.py
- [[Application lifespan management for the AgentShroud Gateway]] - rationale - gateway/ingest_api/lifespan.py
- [[Attach BufferHandler to the root agentshroud logger.]] - rationale - gateway/web/dashboard_endpoints.py
- [[FastAPI_3]] - code
- [[FastAPI lifespan - startup and shutdown]] - rationale - gateway/ingest_api/lifespan.py
- [[Install warning filter once for uvicorn logger.]] - rationale - gateway/ingest_api/lifespan.py
- [[Resolve each configured bot's OWN Telegram token, distinct from the default.…]] - rationale - gateway/ingest_api/lifespan.py
- [[_alert_sanitize()]] - code - gateway/ingest_api/lifespan.py
- [[_audit_chain_heartbeat()]] - code - gateway/ingest_api/lifespan.py
- [[_build_per_bot_telegram_tokens()]] - code - gateway/ingest_api/lifespan.py
- [[_check_trivy_report()]] - code - gateway/ingest_api/lifespan.py
- [[_handle()_3]] - code - gateway/ingest_api/lifespan.py
- [[_handle()_4]] - code - gateway/ingest_api/lifespan.py
- [[_install_uvicorn_warning_filter()]] - code - gateway/ingest_api/lifespan.py
- [[_on_config_reload()]] - code - gateway/ingest_api/lifespan.py
- [[_op_authenticate()]] - code - gateway/ingest_api/lifespan.py
- [[_pipe()_2]] - code - gateway/ingest_api/lifespan.py
- [[_pipe()_3]] - code - gateway/ingest_api/lifespan.py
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
- [[install_log_handler()]] - code - gateway/web/dashboard_endpoints.py
- [[lifespan()]] - code - gateway/ingest_api/lifespan.py
- [[lifespan.py]] - code - gateway/ingest_api/lifespan.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/lifespanpy
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_GatewayConfig]]
- 7 edges to [[_COMMUNITY_ingest_apimain.py]]
- 7 edges to [[_COMMUNITY_load_config]]
- 7 edges to [[_COMMUNITY_MiddlewareManager]]
- 7 edges to [[_COMMUNITY_AgentRegistry]]
- 7 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 7 edges to [[_COMMUNITY_TrustLevel]]
- 7 edges to [[_COMMUNITY_WebProxy]]
- 6 edges to [[_COMMUNITY_KeyVault]]
- 5 edges to [[_COMMUNITY_TrustManager]]
- 5 edges to [[_COMMUNITY_PrivacyPolicyEnforcer]]
- 4 edges to [[_COMMUNITY_RateLimitGuard]]
- 4 edges to [[_COMMUNITY_DataExfilVolumeGuard]]
- 4 edges to [[_COMMUNITY_test_security_toolchain.py]]
- 4 edges to [[_COMMUNITY_MCPProxy]]
- 4 edges to [[_COMMUNITY_test_ws_e_rt2_inbound_encoding.py]]
- 4 edges to [[_COMMUNITY_PipelineAction]]
- 4 edges to [[_COMMUNITY_SecurityConfig]]
- 4 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 4 edges to [[_COMMUNITY_test_dns_canvas_coverage.py]]
- 3 edges to [[_COMMUNITY_PIIConfig]]
- 3 edges to [[_COMMUNITY_UserSessionManager]]
- 3 edges to [[_COMMUNITY_TestOutboundInfoFilter]]
- 3 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 3 edges to [[_COMMUNITY_PromptGuard]]
- 3 edges to [[_COMMUNITY_app]]
- 3 edges to [[_COMMUNITY_daily_cve_report.py]]
- 2 edges to [[_COMMUNITY_EncryptedStore]]
- 2 edges to [[_COMMUNITY_DelegationManager]]
- 2 edges to [[_COMMUNITY_EgressPolicy]]
- 2 edges to [[_COMMUNITY_EnvelopeSigner]]
- 2 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 2 edges to [[_COMMUNITY_SSHProxy]]
- 2 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 2 edges to [[_COMMUNITY_AlertDispatcher]]
- 2 edges to [[_COMMUNITY_MemoryLifecycleConfig]]
- 2 edges to [[_COMMUNITY_SecurityPipeline]]
- 2 edges to [[_COMMUNITY_ReportStore]]
- 2 edges to [[_COMMUNITY_CanaryTripwire]]
- 2 edges to [[_COMMUNITY_HeuristicClassifier]]
- 2 edges to [[_COMMUNITY_TestParanoidConfig]]
- 2 edges to [[_COMMUNITY_ConfigIntegrityMonitor]]
- 2 edges to [[_COMMUNITY_LLMProxy]]
- 2 edges to [[_COMMUNITY_OutputSchemaEnforcer]]
- 2 edges to [[_COMMUNITY_GroupRegistry]]
- 2 edges to [[_COMMUNITY_test_memory_lifecycle.py]]
- 2 edges to [[_COMMUNITY_EgressApprovalQueue]]
- 2 edges to [[_COMMUNITY_EgressFilter]]
- 2 edges to [[_COMMUNITY_AuditStore]]
- 2 edges to [[_COMMUNITY_MemoryLifecycleManager]]
- 2 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 2 edges to [[_COMMUNITY_AlertTelegramRelay]]
- 2 edges to [[_COMMUNITY_MemoryIntegrityMonitor]]
- 2 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_EgressTelegramNotifier]]
- 2 edges to [[_COMMUNITY_NetworkValidator]]
- 2 edges to [[_COMMUNITY_DifferentialPIIDetector]]
- 2 edges to [[_COMMUNITY_HTTPConnectProxy]]
- 2 edges to [[_COMMUNITY_DNSBlocklist]]
- 2 edges to [[_COMMUNITY_CronStateMonitor]]
- 2 edges to [[_COMMUNITY_ContextGuard]]
- 2 edges to [[_COMMUNITY_DriftDetector]]
- 2 edges to [[_COMMUNITY_PermissionLevel]]
- 2 edges to [[_COMMUNITY_ResourceGuard]]
- 2 edges to [[_COMMUNITY_test_config_hot_reload.py]]
- 2 edges to [[_COMMUNITY_test_canary.py]]
- 2 edges to [[_COMMUNITY_get_wazuh_summary]]
- 2 edges to [[_COMMUNITY_read_secret]]
- 2 edges to [[_COMMUNITY_dashboard_endpoints.py]]
- 2 edges to [[_COMMUNITY_EgressFilterConfig]]
- 1 edge to [[_COMMUNITY_BufferHandler]]
- 1 edge to [[_COMMUNITY_test_dashboard_endpoints.py]]
- 1 edge to [[_COMMUNITY_get_trivy_summary]]
- 1 edge to [[_COMMUNITY__t]]
- 1 edge to [[_COMMUNITY_test_main_simple.py]]
- 1 edge to [[_COMMUNITY_test_soc_egress_endpoints.py]]
- 1 edge to [[_COMMUNITY_canvas_proxy.py]]
- 1 edge to [[_COMMUNITY_test_image_verifier.py]]
- 1 edge to [[_COMMUNITY_mcp_proxy.py]]
- 1 edge to [[_COMMUNITY_generate_report]]
- 1 edge to [[_COMMUNITY_KillSwitchConfig]]
- 1 edge to [[_COMMUNITY_parse_trivy_output]]
- 1 edge to [[_COMMUNITY_test_edge_e2e_sdk.py]]
- 1 edge to [[_COMMUNITY_SSHConfig]]
- 1 edge to [[_COMMUNITY_test_hermes_forwarder_drops_non_http]]

## Top bridge nodes
- [[lifespan.py]] - degree 137, connects to 79 communities
- [[lifespan()]] - degree 119, connects to 67 communities
- [[install_log_handler()]] - degree 5, connects to 2 communities
- [[_build_per_bot_telegram_tokens()]] - degree 4, connects to 1 community
- [[_install_uvicorn_warning_filter()]] - degree 4, connects to 1 community
