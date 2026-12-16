---
type: community
members: 56
---

# Community 95

**Members:** 56 nodes

## Members
- [[.__init__()_181]] - code - gateway/security/drift_detector.py
- [[._init_db()_1]] - code - gateway/security/drift_detector.py
- [[.acknowledge_alert()]] - code - gateway/security/drift_detector.py
- [[.check_drift()]] - code - gateway/security/drift_detector.py
- [[.close()_15]] - code - gateway/security/drift_detector.py
- [[.config_hash()]] - code - gateway/security/drift_detector.py
- [[.from_dict()_4]] - code - gateway/security/drift_detector.py
- [[.get_alerts()]] - code - gateway/security/drift_detector.py
- [[.get_baseline()]] - code - gateway/security/drift_detector.py
- [[.set_baseline()]] - code - gateway/security/drift_detector.py
- [[.setup_method()_12]] - code - gateway/tests/test_security_hardening.py
- [[.teardown_method()_2]] - code - gateway/tests/test_security_hardening.py
- [[.test_acknowledge_alert()]] - code - gateway/tests/test_security_hardening.py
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
- [[.to_dict()_5]] - code - gateway/security/drift_detector.py
- [[Compare current config against baseline, return any drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[Concurrent baseline updates — SQLite is single-threaded by default. This…]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[ContainerSnapshot]] - code - gateway/security/drift_detector.py
- [[Detect configuration drift from known-good baselines.]] - rationale - gateway/security/drift_detector.py
- [[Drift detector catches container config changes during operation.]] - rationale - gateway/tests/test_security_integration.py
- [[DriftAlert]] - code - gateway/security/drift_detector.py
- [[DriftDetector]] - code - gateway/security/drift_detector.py
- [[Mark an alert as acknowledged.]] - rationale - gateway/security/drift_detector.py
- [[Retrieve baseline snapshot for a container.]] - rationale - gateway/security/drift_detector.py
- [[Retrieve stored drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[SHA-256 hash of the config for quick comparison.]] - rationale - gateway/security/drift_detector.py
- [[Store a known-good baseline configuration. Returns config hash.]] - rationale - gateway/security/drift_detector.py
- [[Test audit chain integrity and tamper detection.]] - rationale - gateway/tests/test_security_audit.py
- [[TestAuditTrail_2]] - code - gateway/tests/test_security_audit.py
- [[TestDriftDetector]] - code - gateway/tests/test_security_hardening.py
- [[TestDriftDetectorHardened]] - code - gateway/tests/test_security_hardening.py
- [[Tests for drift detector hardening.]] - rationale - gateway/tests/test_security_hardening.py
- [[Verify drift is detected even with rapid changes.]] - rationale - gateway/tests/test_security_hardening.py
- [[test_drift_detection_in_pipeline()]] - code - gateway/tests/test_security_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_95
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_Community 6]]
- 6 edges to [[_COMMUNITY_Community 276]]
- 5 edges to [[_COMMUNITY_Community 135]]
- 3 edges to [[_COMMUNITY_Community 105]]
- 2 edges to [[_COMMUNITY_Community 78]]
- 1 edge to [[_COMMUNITY_Community 71]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 0]]
- 1 edge to [[_COMMUNITY_Community 18]]
- 1 edge to [[_COMMUNITY_Community 25]]

## Top bridge nodes
- [[DriftDetector]] - degree 29, connects to 8 communities
- [[ContainerSnapshot]] - degree 37, connects to 5 communities
- [[TestAuditTrail_2]] - degree 13, connects to 2 communities
- [[TestDriftDetector]] - degree 20, connects to 1 community
- [[TestDriftDetectorHardened]] - degree 5, connects to 1 community