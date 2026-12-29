---
type: community
members: 57
---

# test_daily_cve_report.py

**Members:** 57 nodes

## Members
- [[.__init__()_86]] - code - gateway/security/drift_detector.py
- [[._init_db()_1]] - code - gateway/security/drift_detector.py
- [[.acknowledge_alert()]] - code - gateway/security/drift_detector.py
- [[.check_drift()]] - code - gateway/security/drift_detector.py
- [[.close()_9]] - code - gateway/security/drift_detector.py
- [[.config_hash()]] - code - gateway/security/drift_detector.py
- [[.from_dict()_5]] - code - gateway/security/drift_detector.py
- [[.get_alerts()]] - code - gateway/security/drift_detector.py
- [[.get_baseline()]] - code - gateway/security/drift_detector.py
- [[.set_baseline()]] - code - gateway/security/drift_detector.py
- [[.setup_method()_30]] - code - gateway/tests/test_security_hardening.py
- [[.teardown_method()_7]] - code - gateway/tests/test_security_hardening.py
- [[.test_acknowledge_alert()]] - code - gateway/tests/test_security_hardening.py
- [[.test_alert_dedup()]] - code - gateway/tests/test_security_audit.py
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
- [[Compare current config against baseline, return any drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[Concurrent baseline updates — SQLite is single-threaded by default.         This]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[ContainerSnapshot]] - code - gateway/security/drift_detector.py
- [[Detect configuration drift from known-good baselines.]] - rationale - gateway/security/drift_detector.py
- [[Drift detector catches container config changes during operation.]] - rationale - gateway/tests/test_security_integration.py
- [[DriftAlert]] - code - gateway/security/drift_detector.py
- [[DriftDetector]] - code - gateway/security/drift_detector.py
- [[Duplicate alerts should be deduplicated.]] - rationale - gateway/tests/test_security_audit.py
- [[Mark an alert as acknowledged.]] - rationale - gateway/security/drift_detector.py
- [[Retrieve baseline snapshot for a container.]] - rationale - gateway/security/drift_detector.py
- [[Retrieve stored drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[SHA-256 hash of the config for quick comparison.]] - rationale - gateway/security/drift_detector.py
- [[Store a known-good baseline configuration. Returns config hash.]] - rationale - gateway/security/drift_detector.py
- [[Test audit chain integrity and tamper detection.]] - rationale - gateway/tests/test_security_audit.py
- [[TestAuditTrail_1]] - code - gateway/tests/test_security_audit.py
- [[TestDriftDetector]] - code - gateway/tests/test_security_hardening.py
- [[Verify drift is detected even with rapid changes.]] - rationale - gateway/tests/test_security_hardening.py
- [[drift_detector.py]] - code - gateway/security/drift_detector.py
- [[test_drift_detection_in_pipeline()]] - code - gateway/tests/test_security_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_daily_cve_reportpy
SORT file.name ASC
```

## Connections to other communities
- 52 edges to [[_COMMUNITY_api.py]]
- 16 edges to [[_COMMUNITY_Canvas Skill]]
- 13 edges to [[_COMMUNITY_PipelineAction]]
- 6 edges to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 5 edges to [[_COMMUNITY_test_trust_manager.py]]
- 5 edges to [[_COMMUNITY_chatbotmain.py]]
- 5 edges to [[_COMMUNITY_TestNewPatternsV080]]
- 4 edges to [[_COMMUNITY_ProxyDashboard]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY_Browser — Secure Browser Automation (SKILL)]]
- 3 edges to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 2 edges to [[_COMMUNITY_Blue Team Security Assessment — AgentShroud v0.8]]
- 2 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 2 edges to [[_COMMUNITY_TestSSRFDetection]]
- 2 edges to [[_COMMUNITY_TestOriginAwareAuthorization]]
- 2 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 2 edges to [[_COMMUNITY__make_token()]]
- 1 edge to [[_COMMUNITY_Community 1662]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_TestEgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_The 8D Investigation Process]]
- 1 edge to [[_COMMUNITY_ReportStore]]
- 1 edge to [[_COMMUNITY_xurl — Agent Skill Reference]]
- 1 edge to [[_COMMUNITY_PHASE_3A_3B_IMPLEMENTATION]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY_test_agent_cve_registry.py]]

## Top bridge nodes
- [[DriftDetector]] - degree 66, connects to 13 communities
- [[TestAuditTrail_1]] - degree 43, connects to 13 communities
- [[ContainerSnapshot]] - degree 64, connects to 12 communities
- [[TestDriftDetector]] - degree 35, connects to 11 communities
- [[.test_drift_detector_concurrent_writes()]] - degree 4, connects to 1 community