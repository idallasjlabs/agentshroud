---
type: community
members: 100
---

# ContainerSnapshot

**Members:** 100 nodes

## Members
- [[dot-__init__()_230]] - code - gateway/security/alert_dispatcher.py
- [[dot-__init__()_231]] - code - gateway/security/drift_detector.py
- [[dot-_format_alert_message()]] - code - gateway/security/alert_dispatcher.py
- [[dot-_init_db()_2]] - code - gateway/security/drift_detector.py
- [[dot-_is_duplicate()]] - code - gateway/security/alert_dispatcher.py
- [[dot-_is_rate_limited()]] - code - gateway/security/alert_dispatcher.py
- [[dot-_log_alert()]] - code - gateway/security/alert_dispatcher.py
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
- [[dot-test_config_hash_changes()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_config_hash_consistency()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_drift_detector_baseline()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_drift_detector_concurrent_writes()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_drift_detector_detects_change()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_drift_no_false_positive()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_health_report_importable()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_image_change()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_new_capability()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_new_env_var()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_new_mount()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_no_baseline_no_alerts()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_no_drift()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_privileged_escalation()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_read_only_disabled()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_removed_capability()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_seccomp_drift()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_set_and_get_baseline()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_simultaneous_baseline_and_config_change()]] - code - gateway/tests/test_security_hardening.py
- [[dot-to_dict()_15]] - code - gateway/security/drift_detector.py
- [[AlertDispatcher]] - code - gateway/security/alert_dispatcher.py
- [[Any_91]] - code
- [[Append alert to JSONL log file.]] - rationale - gateway/security/alert_dispatcher.py
- [[Check if alert was already seen within dedup window.]] - rationale - gateway/security/alert_dispatcher.py
- [[Check if we've exceeded the rate limit.]] - rationale - gateway/security/alert_dispatcher.py
- [[Compare current config against baseline, return any drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[Concurrent alert dispatch shouldn't lose or corrupt alerts.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Concurrent baseline updates — SQLite is single-threaded by default. This…]] - rationale - gateway/tests/test_security_audit_advanced.py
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
- [[Path_78]] - code
- [[Remove expired entries from seen IDs cache. Returns Number of entries removed.]] - rationale - gateway/security/alert_dispatcher.py
- [[Retrieve baseline snapshot for a container.]] - rationale - gateway/security/drift_detector.py
- [[Retrieve stored drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[Retry behavior of AlertDispatcher._send_notification (kaizen fix). Before this…]] - rationale - gateway/tests/test_alert_dispatcher_retry.py
- [[SHA-256 hash of the config for quick comparison.]] - rationale - gateway/security/drift_detector.py
- [[Store a known-good baseline configuration. Returns config hash.]] - rationale - gateway/security/drift_detector.py
- [[Test audit chain integrity and tamper detection.]] - rationale - gateway/tests/test_security_audit.py
- [[TestAuditTrail_2]] - code - gateway/tests/test_security_audit.py
- [[TestDriftDetector]] - code - gateway/tests/test_security_hardening.py
- [[TestDriftDetectorHardened]] - code - gateway/tests/test_security_hardening.py
- [[Tests for drift detector hardening.]] - rationale - gateway/tests/test_security_hardening.py
- [[The alert must already be in alert_log before notification runs. Before the…]] - rationale - gateway/tests/test_alert_dispatcher_retry.py
- [[Verify drift is detected even with rapid changes.]] - rationale - gateway/tests/test_security_hardening.py
- [[_alert()]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[alert_dispatcher.py_2]] - code - gateway/security/alert_dispatcher.py
- [[dispatch()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dispatcher()_1]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[drift_detector.py_2]] - code - gateway/security/drift_detector.py
- [[fixture_142]] - code
- [[flaky()_1]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[test_alert_dispatcher_retry.py]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[test_all_attempts_fail_logs_warning_not_error()]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[test_backoff_called_between_attempts()]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[test_dispatch_persists_alert_even_if_notification_fails()]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[test_drift_detection_in_pipeline()]] - code - gateway/tests/test_security_integration.py
- [[test_succeeds_after_one_transient_failure()]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[test_succeeds_on_first_attempt()]] - code - gateway/tests/test_alert_dispatcher_retry.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ContainerSnapshot
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_middleware.py]]
- 5 edges to [[_COMMUNITY_ContextGuard]]
- 5 edges to [[_COMMUNITY_AgentRegistry]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_test_security_audit.py]]
- 4 edges to [[_COMMUNITY_ApprovalQueueConfig]]
- 2 edges to [[_COMMUNITY_TestAlertDispatcher]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_test_security_toolchain.py]]
- 2 edges to [[_COMMUNITY_deep_security_test]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[AlertDispatcher]] - degree 29, connects to 7 communities
- [[DriftDetector]] - degree 29, connects to 7 communities
- [[ContainerSnapshot]] - degree 37, connects to 6 communities
- [[drift_detector.py_2]] - degree 7, connects to 3 communities
- [[alert_dispatcher.py_2]] - degree 4, connects to 2 communities
