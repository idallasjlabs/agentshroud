---
type: community
members: 85
---

# .agents/skills/i-cr/SKILL.md

**Members:** 85 nodes

## Members
- [[.__call__()_16]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.__init__()_198]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[.__init__()_221]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.mock_auth()]] - code - gateway/tests/test_egress_approval.py
- [[.mock_forwarder()]] - code - gateway/tests/test_session_isolation.py
- [[.mock_pipeline()]] - code - gateway/tests/test_session_isolation.py
- [[.test_approval_decision()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_approval_queue_list()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_bots_inventory_matches_the_real_container_name()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_close_stops_resource_guard()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_close_swallows_stop_errors()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_google_proxy_json_body_passthrough()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_google_proxy_non_json_body_passthrough()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_mcp_proxy_endpoint()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_no_sanitizer_passthrough()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_owner_recipient_body_preserved()]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[.test_sanitized_with_redactions()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_sanitized_without_redactions()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_sanitizer_error_fails_open()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_send_owner_endpoint_also_bypasses_pii()]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[.test_status_endpoint()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_store_error_returns_empty()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_unknown_recipient_body_still_scrubbed()]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[emailsend-owner delegates to email_send and also skips PII for the owner.]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[AsyncMock]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Create a mock forwarder.]] - rationale - gateway/tests/test_session_isolation.py
- [[Create a mock security pipeline.]] - rationale - gateway/tests/test_session_isolation.py
- [[JSON upstream responses must stay JSON.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Minimal async callable for monkeypatching.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Mock authentication dependency.]] - rationale - gateway/tests/test_egress_approval.py
- [[Owner-allowlisted recipient receives body verbatim; pii_redacted=False.]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[Plain-text upstream errors must not turn into gateway 500s.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Regression tests for v1beta proxy response handling.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test mcpproxy endpoint.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test status endpoint.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test MCP proxy endpoint basic functionality.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test approval queue endpoints.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test basic status endpoint functionality.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test listing pending approvals.]] - rationale - gateway/tests/test_main_endpoints.py
- [[Test making approval decisions.]] - rationale - gateway/tests/test_main_endpoints.py
- [[TestApprovalEndpoints]] - code - gateway/tests/test_main_endpoints.py
- [[TestClient with a stubbed proxy IP that passes the network allowlist.]] - rationale - gateway/tests/test_v1_models_synthetic.py
- [[TestGoogleAPIProxy]] - code - gateway/tests/test_main_endpoints.py
- [[TestHealthCheckDetailBotsInventory]] - code - gateway/tests/test_main_endpoints.py
- [[TestMCPProxyEndpoint]] - code - gateway/tests/test_main_endpoints.py
- [[TestOwnerEmailBypassesPii]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[TestProcessToolResult]] - code - gateway/tests/test_middleware_coverage.py
- [[TestStatusEndpoint]] - code - gateway/tests/test_main_endpoints.py
- [[Unknown recipient's body is PII-scrubbed before approval queue submission.]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[bypass_auth()_1]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[client()_7]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[client()_19]] - code - gateway/tests/test_v1_models_synthetic.py
- [[health_check_detail's per-bot inventory must key the Docker lookup by     each b]] - rationale - gateway/tests/test_main_endpoints.py
- [[test_audit_export_cef()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_audit_export_exporter_raises()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_audit_export_json_dict_payload()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_cve_report_queued()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_approve_missing_or_raises()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_approve_mode_mapping()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_history_revoke()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_history_with_bot_filter()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_pending_non_list_and_missing()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_pending_queue_raises()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_pending_with_bot_filter()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_rule_override_scoped()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_rule_remove()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_rules_fallback_empty()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_egress_rules_source_tagging()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_email_owner_bypasses_pii.py]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[test_launch_scan_background_exec_failure()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_launch_scan_background_success()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_log_audit_appends_to_audit_store()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_rollback_gateway_paths()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_run_scanner_validation_and_launch()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_ssh_compose_success()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_ssh_compose_timeout_and_exception()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_upgrade_bot_paths()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_upgrade_gateway_paths()]] - code - gateway/tests/test_soc_router_coverage.py
- [[test_v1_images_edits_is_refused_and_never_reaches_llm()]] - code - gateway/tests/test_v1_models_synthetic.py
- [[test_v1_images_generations_passes_flux_503_through()]] - code - gateway/tests/test_v1_models_synthetic.py
- [[test_v1_images_generations_routes_to_flux_not_llm()]] - code - gateway/tests/test_v1_models_synthetic.py
- [[test_v1_messages_still_goes_through_proxy()]] - code - gateway/tests/test_v1_models_synthetic.py
- [[test_v1_models_get_returns_synthetic_200()]] - code - gateway/tests/test_v1_models_synthetic.py
- [[test_v1_models_post_still_goes_through_proxy()]] - code - gateway/tests/test_v1_models_synthetic.py
- [[test_v1_models_synthetic.py]] - code - gateway/tests/test_v1_models_synthetic.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/agents/skills/i-cr/SKILLmd
SORT file.name ASC
```

## Connections to other communities
- 30 edges to [[_COMMUNITY_EncryptedStore]]
- 26 edges to [[_COMMUNITY_test_llm_proxy_local_parity.py]]
- 25 edges to [[_COMMUNITY_ApprovalRequest]]
- 13 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 10 edges to [[_COMMUNITY_lifespan.py]]
- 9 edges to [[_COMMUNITY_DraftEntry]]
- 8 edges to [[_COMMUNITY_WebProxyConfig]]
- 8 edges to [[_COMMUNITY_load_config()]]
- 7 edges to [[_COMMUNITY_TrustManager]]
- 7 edges to [[_COMMUNITY_Canvas Skill]]
- 7 edges to [[_COMMUNITY_Skill Technical Illustrator (TI)]]
- 7 edges to [[_COMMUNITY_iCloud Services Setup - Complete Guide]]
- 6 edges to [[_COMMUNITY__make_proxy()]]
- 5 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 5 edges to [[_COMMUNITY_ModeRequest]]
- 5 edges to [[_COMMUNITY_Community 1996]]
- 4 edges to [[_COMMUNITY_version_routes.py]]
- 4 edges to [[_COMMUNITY_AgentShroud Phase Review — 2026-02-23]]
- 4 edges to [[_COMMUNITY_oracle — best use]]
- 4 edges to [[_COMMUNITY_Gateway ManagementControl-Plane API (v1.3.0)]]
- 4 edges to [[_COMMUNITY_MemoryIntegrityMonitor]]
- 3 edges to [[_COMMUNITY_TestPerAgentUpstreamChecks]]
- 3 edges to [[_COMMUNITY__sleep()]]
- 3 edges to [[_COMMUNITY_TestNormalizeForSpeech]]
- 3 edges to [[_COMMUNITY_TeamsConfig]]
- 3 edges to [[_COMMUNITY_FileSandbox]]
- 3 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 3 edges to [[_COMMUNITY_DelegationManager]]
- 3 edges to [[_COMMUNITY_LLMProxy]]
- 2 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 2 edges to [[_COMMUNITY_TestProcScans]]
- 2 edges to [[_COMMUNITY_AgentShroud Falco Detection Rules]]
- 2 edges to [[_COMMUNITY_voice_task]]
- 2 edges to [[_COMMUNITY_Colima & Docker Operations Guide — AgentShroud]]
- 2 edges to [[_COMMUNITY_Kill Switch]]
- 2 edges to [[_COMMUNITY_KeyVaultConfig]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_test_dashboard.py]]
- 1 edge to [[_COMMUNITY_KillSwitchMonitor]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_migrate-cve-registry-ghsa.py]]
- 1 edge to [[_COMMUNITY_Decision Framework]]
- 1 edge to [[_COMMUNITY_test_security_audit.py]]
- 1 edge to [[_COMMUNITY_DNSFilterConfig]]
- 1 edge to [[_COMMUNITY_TestRunningImageResolution]]
- 1 edge to [[_COMMUNITY_test_daily_cve_report.py]]
- 1 edge to [[_COMMUNITY_🟢 INFO (nice to have)]]
- 1 edge to [[_COMMUNITY_TestVersionRoutes]]

## Top bridge nodes
- [[AsyncMock]] - degree 249, connects to 42 communities
- [[TestProcessToolResult]] - degree 9, connects to 5 communities
- [[TestApprovalEndpoints]] - degree 6, connects to 3 communities
- [[TestGoogleAPIProxy]] - degree 6, connects to 3 communities
- [[TestStatusEndpoint]] - degree 5, connects to 3 communities