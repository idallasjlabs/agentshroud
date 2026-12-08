---
type: community
members: 110
---

# test_security_audit.py

**Members:** 110 nodes

## Members
- [[dot-__init__()_230]] - code - gateway/security/alert_dispatcher.py
- [[dot-__init__()_231]] - code - gateway/security/drift_detector.py
- [[dot-_format_alert_message()]] - code - gateway/security/alert_dispatcher.py
- [[dot-_init_db()_2]] - code - gateway/security/drift_detector.py
- [[dot-_is_duplicate()]] - code - gateway/security/alert_dispatcher.py
- [[dot-_is_rate_limited()]] - code - gateway/security/alert_dispatcher.py
- [[dot-_log_alert()]] - code - gateway/security/alert_dispatcher.py
- [[dot-_make_dispatcher()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-_send_notification()]] - code - gateway/security/alert_dispatcher.py
- [[dot-acknowledge_alert()]] - code - gateway/security/drift_detector.py
- [[dot-check_drift()]] - code - gateway/security/drift_detector.py
- [[dot-cleanup_seen()]] - code - gateway/security/alert_dispatcher.py
- [[dot-close()_23]] - code - gateway/security/drift_detector.py
- [[dot-config_hash()]] - code - gateway/security/drift_detector.py
- [[dot-dispatch()]] - code - gateway/security/alert_dispatcher.py
- [[dot-from_dict()_11]] - code - gateway/security/drift_detector.py
- [[dot-get_alerts()]] - code - gateway/security/drift_detector.py
- [[dot-get_baseline()]] - code - gateway/security/drift_detector.py
- [[dot-get_digest()]] - code - gateway/security/alert_dispatcher.py
- [[dot-get_stats()_19]] - code - gateway/security/alert_dispatcher.py
- [[dot-set_baseline()]] - code - gateway/security/drift_detector.py
- [[dot-setup_method()_38]] - code - gateway/tests/test_security_hardening.py
- [[dot-teardown_method()_7]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_acknowledge_alert()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_alert_dedup()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_alert_dispatcher_concurrent_dispatch()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_alert_dispatcher_init()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_alert_dispatcher_write()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_alerts_persisted()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_canary_system_importable()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_cleanup_seen()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_config_hash_changes()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_config_hash_consistency()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_context_guard_session_isolation_under_load()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_critical_alert_notified()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_dedup()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_drift_detector_baseline()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_drift_detector_concurrent_writes()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_drift_detector_detects_change()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_drift_no_false_positive()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_get_digest()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_get_stats()_2]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_health_report_importable()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_high_alert_notified()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_image_change()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_log_to_jsonl()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_low_alert_buffered()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_medium_alert_buffered()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_new_capability()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_new_env_var()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_new_mount()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_no_baseline_no_alerts()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_no_drift()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_notify_failure()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_privileged_escalation()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_prompt_guard_concurrent_scans()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_rate_limiting()]] - code - gateway/tests/test_security_toolchain.py
- [[dot-test_read_only_disabled()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_removed_capability()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_seccomp_drift()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_set_and_get_baseline()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_simultaneous_baseline_and_config_change()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_trust_manager_rapid_updates()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-to_dict()_15]] - code - gateway/security/drift_detector.py
- [[AlertDispatcher]] - code - gateway/security/alert_dispatcher.py
- [[Any_91]] - code
- [[Append alert to JSONL log file.]] - rationale - gateway/security/alert_dispatcher.py
- [[Check if alert was already seen within dedup window.]] - rationale - gateway/security/alert_dispatcher.py
- [[Check if we've exceeded the rate limit.]] - rationale - gateway/security/alert_dispatcher.py
- [[Compare current config against baseline, return any drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[Concurrent alert dispatch shouldn't lose or corrupt alerts.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Concurrent baseline updates — SQLite is single-threaded by default. This…]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Concurrent prompt scans shouldn't interfere with each other.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[ContainerSnapshot]] - code - gateway/security/drift_detector.py
- [[Detect configuration drift from known-good baselines.]] - rationale - gateway/security/drift_detector.py
- [[Dispatch an alert based on severity. Args alert Alert dict with at least…]] - rationale - gateway/security/alert_dispatcher.py
- [[Dispatches security alerts with dedup and rate limiting.]] - rationale - gateway/security/alert_dispatcher.py
- [[Drift Detection — detect unauthorized container config changes. Snapshots…]] - rationale - gateway/security/drift_detector.py
- [[Drift detector catches container config changes during operation.]] - rationale - gateway/tests/test_security_integration.py
- [[DriftAlert]] - code - gateway/security/drift_detector.py
- [[DriftDetector]] - code - gateway/security/drift_detector.py
- [[Duplicate alerts should be deduplicated.]] - rationale - gateway/tests/test_security_audit.py
- [[Format alert as human-readable message.]] - rationale - gateway/security/alert_dispatcher.py
- [[Get buffered alerts for daily digest. Args clear Clear buffer after…]] - rationale - gateway/security/alert_dispatcher.py
- [[Get dispatcher statistics.]] - rationale - gateway/security/alert_dispatcher.py
- [[Mark an alert as acknowledged.]] - rationale - gateway/security/drift_detector.py
- [[POST alert to apialerts with bounded retry + backoff. Returns True on first…]] - rationale - gateway/security/alert_dispatcher.py
- [[Path_77]] - code
- [[Rapid trust score updates shouldn't corrupt state.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Remove expired entries from seen IDs cache. Returns Number of entries removed.]] - rationale - gateway/security/alert_dispatcher.py
- [[Retrieve baseline snapshot for a container.]] - rationale - gateway/security/drift_detector.py
- [[Retrieve stored drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[SHA-256 hash of the config for quick comparison.]] - rationale - gateway/security/drift_detector.py
- [[Sessions shouldn't leak data under concurrent access.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Store a known-good baseline configuration. Returns config hash.]] - rationale - gateway/security/drift_detector.py
- [[Test audit chain integrity and tamper detection.]] - rationale - gateway/tests/test_security_audit.py
- [[Test thread safety and race conditions in security modules.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[TestAlertDispatcher]] - code - gateway/tests/test_security_toolchain.py
- [[TestAuditTrail_2]] - code - gateway/tests/test_security_audit.py
- [[TestConcurrency_1]] - code - gateway/tests/test_security_audit_advanced.py
- [[TestDriftDetector]] - code - gateway/tests/test_security_hardening.py
- [[TestDriftDetectorHardened]] - code - gateway/tests/test_security_hardening.py
- [[Tests for drift detector hardening.]] - rationale - gateway/tests/test_security_hardening.py
- [[Verify drift is detected even with rapid changes.]] - rationale - gateway/tests/test_security_hardening.py
- [[analyze()_1]] - code - gateway/tests/test_security_audit_advanced.py
- [[dispatch()]] - code - gateway/tests/test_security_audit_advanced.py
- [[drift_detector.py_2]] - code - gateway/security/drift_detector.py
- [[scan()_4]] - code - gateway/tests/test_security_audit_advanced.py
- [[test_drift_detection_in_pipeline()]] - code - gateway/tests/test_security_integration.py
- [[test_security_audit.py]] - code - gateway/tests/test_security_audit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_security_auditpy
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_lifespan.py]]
- 6 edges to [[_COMMUNITY_AgentRegistry]]
- 4 edges to [[_COMMUNITY_deep_security_test]]
- 4 edges to [[_COMMUNITY_MiddlewareManager]]
- 4 edges to [[_COMMUNITY_test_security_toolchain.py]]
- 3 edges to [[_COMMUNITY_TrustManager]]
- 3 edges to [[_COMMUNITY_OAuthSecurityValidator]]
- 3 edges to [[_COMMUNITY_ResourceGuard]]
- 3 edges to [[_COMMUNITY_ContextGuard]]
- 3 edges to [[_COMMUNITY_PromptGuard]]
- 3 edges to [[_COMMUNITY_middleware.py]]
- 3 edges to [[_COMMUNITY_test_alert_dispatcher_retry.py]]
- 3 edges to [[_COMMUNITY_lifespan]]
- 2 edges to [[_COMMUNITY_EncryptedStore]]
- 2 edges to [[_COMMUNITY_KeyVault]]
- 2 edges to [[_COMMUNITY_FileSandbox]]
- 2 edges to [[_COMMUNITY_parse_clamscan_output]]
- 2 edges to [[_COMMUNITY_SessionManager]]
- 2 edges to [[_COMMUNITY_web_proxy.py]]
- 2 edges to [[_COMMUNITY_MetadataGuard]]
- 2 edges to [[_COMMUNITY_SubagentMonitor]]
- 2 edges to [[_COMMUNITY_test_clamav_pipeline.py]]
- 1 edge to [[_COMMUNITY_EgressPolicy]]
- 1 edge to [[_COMMUNITY_TestSupplyChain]]
- 1 edge to [[_COMMUNITY_GitGuard]]
- 1 edge to [[_COMMUNITY_TestPIIDetection]]
- 1 edge to [[_COMMUNITY_EgressEvent]]
- 1 edge to [[_COMMUNITY_TokenValidator]]
- 1 edge to [[_COMMUNITY_TestFileSandbox]]
- 1 edge to [[_COMMUNITY_BrowserSecurityGuard]]
- 1 edge to [[_COMMUNITY_ServerConfig]]
- 1 edge to [[_COMMUNITY_TestPromptGuard]]
- 1 edge to [[_COMMUNITY_NetworkValidator]]
- 1 edge to [[_COMMUNITY_LogSanitizer]]
- 1 edge to [[_COMMUNITY_TestContextGuard]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_run_trivy_scan]]
- 1 edge to [[_COMMUNITY_parse_trivy_output]]
- 1 edge to [[_COMMUNITY_get_wazuh_summary]]

## Top bridge nodes
- [[test_security_audit.py]] - degree 54, connects to 35 communities
- [[AlertDispatcher]] - degree 29, connects to 6 communities
- [[DriftDetector]] - degree 29, connects to 5 communities
- [[ContainerSnapshot]] - degree 37, connects to 4 communities
- [[TestConcurrency_1]] - degree 13, connects to 4 communities
