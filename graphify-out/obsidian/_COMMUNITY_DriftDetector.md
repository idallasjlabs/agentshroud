---
type: community
members: 22
---

# DriftDetector

**Members:** 22 nodes

## Members
- [[dot-__init__()_232]] - code - gateway/security/drift_detector.py
- [[dot-_init_db()_2]] - code - gateway/security/drift_detector.py
- [[dot-acknowledge_alert()]] - code - gateway/security/drift_detector.py
- [[dot-close()_23]] - code - gateway/security/drift_detector.py
- [[dot-get_alerts()]] - code - gateway/security/drift_detector.py
- [[dot-set_baseline()]] - code - gateway/security/drift_detector.py
- [[dot-test_drift_detector_baseline()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_drift_detector_concurrent_writes()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_drift_detector_detects_change()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_drift_no_false_positive()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_simultaneous_baseline_and_config_change()]] - code - gateway/tests/test_security_hardening.py
- [[Concurrent baseline updates — SQLite is single-threaded by default. This…]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Detect configuration drift from known-good baselines.]] - rationale - gateway/security/drift_detector.py
- [[Drift detector catches container config changes during operation.]] - rationale - gateway/tests/test_security_integration.py
- [[DriftDetector]] - code - gateway/security/drift_detector.py
- [[Mark an alert as acknowledged.]] - rationale - gateway/security/drift_detector.py
- [[Retrieve stored drift alerts.]] - rationale - gateway/security/drift_detector.py
- [[Store a known-good baseline configuration. Returns config hash.]] - rationale - gateway/security/drift_detector.py
- [[TestDriftDetectorHardened]] - code - gateway/tests/test_security_hardening.py
- [[Tests for drift detector hardening.]] - rationale - gateway/tests/test_security_hardening.py
- [[Verify drift is detected even with rapid changes.]] - rationale - gateway/tests/test_security_hardening.py
- [[test_drift_detection_in_pipeline()]] - code - gateway/tests/test_security_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/DriftDetector
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_ContainerSnapshot]]
- 4 edges to [[_COMMUNITY_AlertDispatcher]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY_drift_detector.py]]
- 2 edges to [[_COMMUNITY_ContextGuard]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_AgentRegistry]]
- 2 edges to [[_COMMUNITY_PIIConfig]]
- 1 edge to [[_COMMUNITY_test_security_audit.py]]

## Top bridge nodes
- [[DriftDetector]] - degree 29, connects to 9 communities
- [[TestDriftDetectorHardened]] - degree 5, connects to 2 communities
- [[dot-test_drift_detector_concurrent_writes()]] - degree 4, connects to 2 communities
- [[test_drift_detection_in_pipeline()]] - degree 4, connects to 2 communities
- [[dot-test_drift_detector_baseline()]] - degree 3, connects to 2 communities
