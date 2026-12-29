---
type: community
members: 46
---

# AgentShroud Phase 3 - Quick Start Guide

**Members:** 46 nodes

## Members
- [[.check_drift()]] - code - gateway/security/drift_detector.py
- [[.config_hash()]] - code - gateway/security/drift_detector.py
- [[.from_dict()_5]] - code - gateway/security/drift_detector.py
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
- [[ContainerSnapshot]] - code - gateway/security/drift_detector.py
- [[Drift detector catches container config changes during operation.]] - rationale - gateway/tests/test_security_integration.py
- [[DriftAlert]] - code - gateway/security/drift_detector.py
- [[Duplicate alerts should be deduplicated.]] - rationale - gateway/tests/test_security_audit.py
- [[Retrieve baseline snapshot for a container.]] - rationale - gateway/security/drift_detector.py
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
TABLE source_file, type FROM #community/AgentShroud_Phase_3_-_Quick_Start_Guide
SORT file.name ASC
```

## Connections to other communities
- 35 edges to [[_COMMUNITY_Canvas Skill]]
- 12 edges to [[_COMMUNITY_chatbotmain.py]]
- 9 edges to [[_COMMUNITY_TestNewPatternsV080]]
- 5 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 4 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 3 edges to [[_COMMUNITY_PWA Icon 192x192 (AgentShroud logo mark)]]
- 3 edges to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 3 edges to [[_COMMUNITY__make_token()]]
- 3 edges to [[_COMMUNITY_ProxyDashboard]]
- 3 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 3 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 2 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 2 edges to [[_COMMUNITY_xurl — Agent Skill Reference]]
- 2 edges to [[_COMMUNITY_Browser — Secure Browser Automation]]
- 1 edge to [[_COMMUNITY_Community 1662]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_Quick Reference Commands]]
- 1 edge to [[_COMMUNITY_archive_old_events()]]
- 1 edge to [[_COMMUNITY_AuditExporter]]
- 1 edge to [[_COMMUNITY_Validation Runner Specialist]]
- 1 edge to [[_COMMUNITY_test_forward_stream.py]]
- 1 edge to [[_COMMUNITY_ReportStore]]
- 1 edge to [[_COMMUNITY_AlertTelegramRelay]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation (SKILL)]]

## Top bridge nodes
- [[TestAuditTrail_1]] - degree 43, connects to 17 communities
- [[ContainerSnapshot]] - degree 61, connects to 14 communities
- [[TestDriftDetector]] - degree 35, connects to 8 communities
- [[.test_simultaneous_baseline_and_config_change()]] - degree 4, connects to 2 communities
- [[test_drift_detection_in_pipeline()]] - degree 4, connects to 2 communities