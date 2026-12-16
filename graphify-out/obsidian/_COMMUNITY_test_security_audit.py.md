---
type: community
members: 106
---

# test_security_audit.py

**Members:** 106 nodes

## Members
- [[dot-test_agent_isolation_module()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_all_modules_have_copyright()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_all_security_modules_importable()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_clamav_binary_not_found()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_clamav_parse_clean()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_clamav_parse_infected()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_dockerfile_exists()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_network_validator_init()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_no_eval_or_exec_in_security()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_no_hardcoded_secrets_in_source()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_parse_clean_output()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_empty_output()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_has_timestamp()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_infected_files_details()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_infected_output()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_scanner_name()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_parse_signatures()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_run_not_found()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_security_toolchain_clamav()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_security_toolchain_falco()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_security_toolchain_trivy()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_security_toolchain_wazuh()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_summary_clean()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_error()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_summary_infected()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_trivy_binary_not_found()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_update_db_not_found()]] - code - gateway/tests/test_security_toolchain.py
- [[All security modules should have copyright header.]] - rationale - gateway/tests/test_security_audit.py
- [[Any_7]] - code
- [[Build a minimal SecurityPipeline with passthrough PII + optional clamav.]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[ClamAV scan_bytes returns error → fail-open CRITICAL log, FORWARD.]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[Clean base64 payload → FORWARD.]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[Dockerfile should be present for reproducible builds.]] - rationale - gateway/tests/test_security_audit.py
- [[Enum_2]] - code
- [[Every security module should import without error.]] - rationale - gateway/tests/test_security_audit.py
- [[Generate a summary dict suitable for the health report. Args report Parsed…]] - rationale - gateway/security/clamav_scanner.py
- [[Malware-infected base64 payload → BLOCK with signature in block_reason.]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[No clamav_scanner configured → step skipped, no error.]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[No hardcoded secrets in Python source files.]] - rationale - gateway/tests/test_security_audit.py
- [[Parse clamscan output into structured results. Args output Raw stdout from…]] - rationale - gateway/security/clamav_scanner.py
- [[Path_4]] - code
- [[PipelineAction]] - code - gateway/proxy/pipeline.py
- [[Run ClamAV scan and return parsed results. Args target Directory or file to…]] - rationale - gateway/security/clamav_scanner.py
- [[Save a ClamAV report to the log directory.]] - rationale - gateway/security/clamav_scanner.py
- [[Security modules should not call eval() or exec(). Uses AST analysis so the…]] - rationale - gateway/tests/test_security_audit.py
- [[Short base64 (64 groups of 4) skips ClamAV scan.]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[Stream bytes to clamdscan for inline malware scanning. Uses ``clamdscan…]] - rationale - gateway/security/clamav_scanner.py
- [[Test container hardening and runtime security.]] - rationale - gateway/tests/test_security_audit.py
- [[Test replacement for asyncio.wait_for — awaits coroutine directly.]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[Test replacement for asyncio.wait_for — raises TimeoutError. Closes the un-…]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[Test supply chain security measures.]] - rationale - gateway/tests/test_security_audit.py
- [[TestClamAVParser]] - code - gateway/tests/test_security_toolchain.py
- [[TestClamAVRun]] - code - gateway/tests/test_security_toolchain.py
- [[TestClamAVSummary]] - code - gateway/tests/test_security_toolchain.py
- [[TestContainerSecurity]] - code - gateway/tests/test_security_audit.py
- [[TestSupplyChain]] - code - gateway/tests/test_security_audit.py
- [[Tests for ClamAV inline pipeline integration. Covers - scan_bytes() happy…]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[True if clamd accepts connections on its socket. Connects rather than testing…]] - rationale - gateway/security/clamav_scanner.py
- [[Update ClamAV virus database using freshclam. Args freshclam_bin Path to…]] - rationale - gateway/security/clamav_scanner.py
- [[Wrap bytes in a long-enough base64 chunk to trigger the scan (= 64 groups of…]] - rationale - gateway/tests/test_clamav_pipeline.py
- [[_b64_payload()]] - code - gateway/tests/test_clamav_pipeline.py
- [[_instant_wait_for()]] - code - gateway/tests/test_clamav_pipeline.py
- [[_make_pipeline()]] - code - gateway/tests/test_clamav_pipeline.py
- [[_passthrough()]] - code - gateway/tests/test_clamav_pipeline.py
- [[_run_capture()]] - code - gateway/tests/test_clamav_pipeline.py
- [[_timeout_wait_for()]] - code - gateway/tests/test_clamav_pipeline.py
- [[asyncio_7]] - code
- [[clamav_scanner.py]] - code - gateway/security/clamav_scanner.py
- [[clamd_available()]] - code - gateway/security/clamav_scanner.py
- [[clamd_sock_path()]] - code - gateway/tests/test_clamav_pipeline.py
- [[clamdscan' when the resident clamd can take the scan, else 'clamscan'.]] - rationale - gateway/security/clamav_scanner.py
- [[fake_run()]] - code - gateway/tests/test_clamav_pipeline.py
- [[fixture_11]] - code
- [[generate_summary()]] - code - gateway/security/clamav_scanner.py
- [[parametrize_2]] - code
- [[parse_clamscan_output()]] - code - gateway/security/clamav_scanner.py
- [[pipeline.py]] - code - gateway/proxy/pipeline.py
- [[preferred_scan_binary()]] - code - gateway/security/clamav_scanner.py
- [[run_clamscan()]] - code - gateway/security/clamav_scanner.py
- [[save_report()]] - code - gateway/security/clamav_scanner.py
- [[scan_bytes()]] - code - gateway/security/clamav_scanner.py
- [[str_1]] - code
- [[test_apt_repo_signatures_are_verified()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_clamav_comes_from_forky_and_nothing_else_does()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_clamav_pipeline.py]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_clamd_available_false_for_stale_socket_left_by_killed_daemon()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_clamd_available_false_when_socket_missing()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_clamd_available_true_when_daemon_listening()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_clamd_socket_constant_matches_both_images_clamd_conf()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_gateway_upgrades_pip_past_the_vendored_certifi_advisory()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_pipeline_clamav_clean_payload()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_pipeline_clamav_error_fail_open()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_pipeline_clamav_malware_blocked()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_pipeline_clamav_not_configured()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_pipeline_short_base64_not_scanned()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_preferred_scan_binary_falls_back_when_daemon_dead()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_preferred_scan_binary_uses_daemon_when_listening()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_run_clamscan_clamdscan_command_has_no_clamscan_only_flags()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_run_clamscan_clamscan_command_unchanged()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_scan_bytes_binary_not_found()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_scan_bytes_clean()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_scan_bytes_empty_input()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_scan_bytes_infected()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_scan_bytes_timeout()]] - code - gateway/tests/test_clamav_pipeline.py
- [[test_security_audit.py]] - code - gateway/tests/test_security_audit.py
- [[update_virus_db()]] - code - gateway/security/clamav_scanner.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_security_auditpy
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 9 edges to [[_COMMUNITY_test_security_toolchain.py]]
- 7 edges to [[_COMMUNITY_AsyncMock]]
- 6 edges to [[_COMMUNITY_asyncio_1]]
- 5 edges to [[_COMMUNITY_test_e2e_watchtower.py]]
- 4 edges to [[_COMMUNITY_test_telegram_pipeline.py]]
- 4 edges to [[_COMMUNITY_test_ws_e_rt2_inbound_encoding.py]]
- 4 edges to [[_COMMUNITY_PIISanitizer]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_run_trivy_scan]]
- 3 edges to [[_COMMUNITY_TrustManager]]
- 3 edges to [[_COMMUNITY_OAuthSecurityValidator]]
- 3 edges to [[_COMMUNITY_NetworkValidator]]
- 3 edges to [[_COMMUNITY_ResourceGuard]]
- 3 edges to [[_COMMUNITY_MetadataGuard]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_AgentRegistry]]
- 2 edges to [[_COMMUNITY_AlertDispatcher]]
- 2 edges to [[_COMMUNITY_TestOutboundInfoFilter]]
- 2 edges to [[_COMMUNITY_TestAuth]]
- 2 edges to [[_COMMUNITY_TestPromptGuard]]
- 2 edges to [[_COMMUNITY_TrustLevel]]
- 2 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_AuditChain]]
- 2 edges to [[_COMMUNITY_EnvironmentGuard]]
- 2 edges to [[_COMMUNITY_SubagentMonitor]]
- 2 edges to [[_COMMUNITY_WebProxyConfig]]
- 2 edges to [[_COMMUNITY_test_canary.py]]
- 1 edge to [[_COMMUNITY_EncryptedStore]]
- 1 edge to [[_COMMUNITY_EgressPolicy]]
- 1 edge to [[_COMMUNITY_test_key_vault.py]]
- 1 edge to [[_COMMUNITY_GitGuard]]
- 1 edge to [[_COMMUNITY_TestPIIDetection]]
- 1 edge to [[_COMMUNITY_KeyVault]]
- 1 edge to [[_COMMUNITY_EgressEvent]]
- 1 edge to [[_COMMUNITY_TokenValidator]]
- 1 edge to [[_COMMUNITY_TestFileSandbox]]
- 1 edge to [[_COMMUNITY_BrowserSecurityGuard]]
- 1 edge to [[_COMMUNITY_FileSandboxConfig]]
- 1 edge to [[_COMMUNITY_ServerConfig]]
- 1 edge to [[_COMMUNITY_PromptGuard]]
- 1 edge to [[_COMMUNITY_DriftDetector]]
- 1 edge to [[_COMMUNITY_web_proxy.py]]
- 1 edge to [[_COMMUNITY_FileSandbox]]
- 1 edge to [[_COMMUNITY_ToolResultInjectionScanner]]
- 1 edge to [[_COMMUNITY_LogSanitizer]]
- 1 edge to [[_COMMUNITY_ContextGuard]]
- 1 edge to [[_COMMUNITY_TestCryptography]]
- 1 edge to [[_COMMUNITY_ContainerSnapshot]]
- 1 edge to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_dot-_relay]]
- 1 edge to [[_COMMUNITY_ingest_apiconfig.py]]
- 1 edge to [[_COMMUNITY_test_observatory_mode.py]]
- 1 edge to [[_COMMUNITY_test_redteam_probes.py]]
- 1 edge to [[_COMMUNITY_parse_trivy_output]]
- 1 edge to [[_COMMUNITY_FalcoAlertWatcher]]
- 1 edge to [[_COMMUNITY_get_wazuh_summary]]

## Top bridge nodes
- [[test_security_audit.py]] - degree 54, connects to 38 communities
- [[pipeline.py]] - degree 28, connects to 19 communities
- [[PipelineAction]] - degree 35, connects to 5 communities
- [[clamav_scanner.py]] - degree 13, connects to 3 communities
- [[run_clamscan()]] - degree 11, connects to 3 communities
