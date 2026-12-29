---
type: community
members: 83
---

# AgentShroud Phase 3 - Quick Start Guide

**Members:** 83 nodes

## Members
- [[.__init__()_86]] - code - gateway/security/drift_detector.py
- [[._format_alert_message()]] - code - gateway/security/alert_dispatcher.py
- [[._init_db()_1]] - code - gateway/security/drift_detector.py
- [[._is_duplicate()]] - code - gateway/security/alert_dispatcher.py
- [[._is_rate_limited()]] - code - gateway/security/alert_dispatcher.py
- [[._log_alert()]] - code - gateway/security/alert_dispatcher.py
- [[._send_notification()]] - code - gateway/security/alert_dispatcher.py
- [[.acknowledge_alert()]] - code - gateway/security/drift_detector.py
- [[.check_drift()]] - code - gateway/security/drift_detector.py
- [[.cleanup_seen()]] - code - gateway/security/alert_dispatcher.py
- [[.close()_9]] - code - gateway/security/drift_detector.py
- [[.config_hash()]] - code - gateway/security/drift_detector.py
- [[.dispatch()]] - code - gateway/security/alert_dispatcher.py
- [[.from_dict()_5]] - code - gateway/security/drift_detector.py
- [[.get_alerts()]] - code - gateway/security/drift_detector.py
- [[.get_baseline()]] - code - gateway/security/drift_detector.py
- [[.get_digest()]] - code - gateway/security/alert_dispatcher.py
- [[.get_stats()_12]] - code - gateway/security/alert_dispatcher.py
- [[.set_baseline()]] - code - gateway/security/drift_detector.py
- [[.setup_method()_30]] - code - gateway/tests/test_security_hardening.py
- [[.teardown_method()_7]] - code - gateway/tests/test_security_hardening.py
- [[.test_acknowledge_alert()]] - code - gateway/tests/test_security_hardening.py
- [[.test_alert_dedup()]] - code - gateway/tests/test_security_audit.py
- [[.test_alert_dispatcher_concurrent_dispatch()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_alert_dispatcher_init()]] - code - gateway/tests/test_security_audit.py
- [[.test_alert_dispatcher_write()]] - code - gateway/tests/test_security_audit.py
- [[.test_alerts_persisted()]] - code - gateway/tests/test_security_hardening.py
- [[.test_canary_system_importable()]] - code - gateway/tests/test_security_audit.py
- [[.test_config_hash_changes()]] - code - gateway/tests/test_security_hardening.py
- [[.test_config_hash_consistency()]] - code - gateway/tests/test_security_hardening.py
- [[.test_drift_detector_baseline()]] - code - gateway/tests/test_security_audit.py
- [[.test_drift_detector_concurrent_writes()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_drift_detector_detects_change()]] - code - gateway/tests/test_security_audit.py
- [[.test_drift_no_false_positive()]] - code - gateway/tests/test_security_audit.py
- [[.test_health_report_importable()]] - code - gateway/tests/test_security_audit.py
- [[.test_image_change()]] - code - gateway/tests/test_security_hardening.py
- [[.test_new_capability()]] - code - gateway/tests/test_security_hardening.py
- [[.test_new_env_var()]] - code - gateway/tests/test_security_hardening.py
- [[.test_new_mount()]] - code - gateway/tests/test_security_hardening.py
- [[.test_no_baseline_no_alerts()]] - code - gateway/tests/test_security_hardening.py
- [[.test_no_drift()]] - code - gateway/tests/test_security_hardening.py
- [[.test_privileged_escalation()]] - code - gateway/tests/test_security_hardening.py
- [[.test_read_only_disabled()]] - code - gateway/tests/test_security_hardening.py
- [[.test_removed_capability()]] - code - gateway/tests/test_security_hardening.py
- [[.test_seccomp_drift()]] - code - gateway/tests/test_security_hardening.py
- [[.test_set_and_get_baseline()]] - code - gateway/tests/test_security_hardening.py
- [[.test_simultaneous_baseline_and_config_change()]] - code - gateway/tests/test_security_hardening.py
- [[.to_dict()_7]] - code - gateway/security/drift_detector.py
- [[AlertDispatcher]] - code - gateway/security/alert_dispatcher.py
- [[Any_41]] - code - gateway/security/alert_dispatcher.py
- [[Append alert to JSONL log file.]] - rationale - gateway/security/alert_dispatcher.py
- [[Check if alert was already seen within dedup window.]] - rationale - gateway/security/alert_dispatcher.py
- [[Check if we've exceeded the rate limit.]] - rationale - gateway/security/alert_dispatcher.py
- [[Compare current config against baseline, return any drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[Concurrent alert dispatch shouldn't lose or corrupt alerts.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Concurrent baseline updates — SQLite is single-threaded by default.         This]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[ContainerSnapshot]] - code - gateway/security/drift_detector.py
- [[Detect configuration drift from known-good baselines.]] - rationale - gateway/security/drift_detector.py
- [[Dispatch an alert based on severity.          Args             alert Alert dic]] - rationale - gateway/security/alert_dispatcher.py
- [[Dispatches security alerts with dedup and rate limiting.]] - rationale - gateway/security/alert_dispatcher.py
- [[Drift detector catches container config changes during operation.]] - rationale - gateway/tests/test_security_integration.py
- [[DriftAlert]] - code - gateway/security/drift_detector.py
- [[DriftDetector]] - code - gateway/security/drift_detector.py
- [[Duplicate alerts should be deduplicated.]] - rationale - gateway/tests/test_security_audit.py
- [[Format alert as human-readable message.]] - rationale - gateway/security/alert_dispatcher.py
- [[Get buffered alerts for daily digest.          Args             clear Clear bu]] - rationale - gateway/security/alert_dispatcher.py
- [[Get dispatcher statistics.]] - rationale - gateway/security/alert_dispatcher.py
- [[Mark an alert as acknowledged.]] - rationale - gateway/security/drift_detector.py
- [[POST alert to apialerts with bounded retry + backoff.          Returns True on]] - rationale - gateway/security/alert_dispatcher.py
- [[Path_26]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[Remove expired entries from seen IDs cache.          Returns             Number]] - rationale - gateway/security/alert_dispatcher.py
- [[Retrieve baseline snapshot for a container.]] - rationale - gateway/security/drift_detector.py
- [[Retrieve stored drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[SHA-256 hash of the config for quick comparison.]] - rationale - gateway/security/drift_detector.py
- [[Store a known-good baseline configuration. Returns config hash.]] - rationale - gateway/security/drift_detector.py
- [[Test audit chain integrity and tamper detection.]] - rationale - gateway/tests/test_security_audit.py
- [[TestAuditTrail_1]] - code - gateway/tests/test_security_audit.py
- [[TestDriftDetector]] - code - gateway/tests/test_security_hardening.py
- [[Verify drift is detected even with rapid changes.]] - rationale - gateway/tests/test_security_hardening.py
- [[alert_dispatcher.py]] - code - gateway/security/alert_dispatcher.py
- [[dispatcher()]] - code - gateway/tests/test_alert_dispatcher_retry.py
- [[drift_detector.py]] - code - gateway/security/drift_detector.py
- [[test_drift_detection_in_pipeline()]] - code - gateway/tests/test_security_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Phase_3_-_Quick_Start_Guide
SORT file.name ASC
```

## Connections to other communities
- 60 edges to [[_COMMUNITY_TestNewPatternsV080]]
- 22 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 20 edges to [[_COMMUNITY_Canvas Skill]]
- 13 edges to [[_COMMUNITY_Quick Reference Commands]]
- 5 edges to [[_COMMUNITY_chatbotmain.py]]
- 5 edges to [[_COMMUNITY_ProxyDashboard]]
- 5 edges to [[_COMMUNITY_Step-by-Step Installation]]
- 5 edges to [[_COMMUNITY_test_agent_cve_registry.py]]
- 4 edges to [[_COMMUNITY_MiddlewareManager]]
- 4 edges to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 3 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 3 edges to [[_COMMUNITY_MCPServerConfig]]
- 3 edges to [[_COMMUNITY_KeyRotationManager]]
- 3 edges to [[_COMMUNITY_Function Details]]
- 3 edges to [[_COMMUNITY_DNSFilterConfig]]
- 3 edges to [[_COMMUNITY_test_config_hot_reload.py]]
- 3 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 2 edges to [[_COMMUNITY_AsyncMock]]
- 2 edges to [[_COMMUNITY_SSH Proxy Threat Model (6 threats)]]
- 2 edges to [[_COMMUNITY_api.py]]
- 1 edge to [[_COMMUNITY_Community 1662]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_test_security_integration.py]]
- 1 edge to [[_COMMUNITY_AgentShroud Blue Team Security Auditor]]
- 1 edge to [[_COMMUNITY_ControlCenter]]
- 1 edge to [[_COMMUNITY_xurl — Agent Skill Reference]]
- 1 edge to [[_COMMUNITY_container-net-diag.sh]]
- 1 edge to [[_COMMUNITY__make_token()]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY_TestScoreMalwareDefense]]

## Top bridge nodes
- [[AlertDispatcher]] - degree 70, connects to 17 communities
- [[DriftDetector]] - degree 62, connects to 13 communities
- [[TestAuditTrail_1]] - degree 43, connects to 12 communities
- [[ContainerSnapshot]] - degree 61, connects to 11 communities
- [[TestDriftDetector]] - degree 35, connects to 7 communities