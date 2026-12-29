---
type: community
members: 14
---

# AgentShroud User Guide

**Members:** 14 nodes

## Members
- [[.test_baseline_three_when_openscap_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_defined_when_all_passing_no_report_on_disk()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_defined_when_oscap_binary_present()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_five_when_openscap_clean()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_four_when_openscap_running_with_failures()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_managed_when_has_failures()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_zero_when_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[Score domain 10 Compliance Auditing (0-5).      0=not run, 2=has failures, 3=ze]] - rationale - gateway/security/scanner_integration.py
- [[Score domain 4 Container Hardening (0-5).      Baseline of 3 because docker-com]] - rationale - gateway/security/scanner_integration.py
- [[TestScoreComplianceAuditing]] - code - gateway/tests/test_scanner_integration.py
- [[TestScoreContainerHardening]] - code - gateway/tests/test_scanner_integration.py
- [[_openscap_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[_score_compliance_auditing()]] - code - gateway/security/scanner_integration.py
- [[_score_container_hardening()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_User_Guide
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_ADR-006 Multi-Runtime Container Support]]
- 3 edges to [[_COMMUNITY_TestOpProxyEndpoint]]
- 3 edges to [[_COMMUNITY_app_main.c]]
- 3 edges to [[_COMMUNITY_Community 2069]]

## Top bridge nodes
- [[_score_compliance_auditing()]] - degree 9, connects to 3 communities
- [[_score_container_hardening()]] - degree 7, connects to 3 communities
- [[_openscap_not_run()]] - degree 7, connects to 3 communities
- [[TestScoreComplianceAuditing]] - degree 5, connects to 1 community
- [[TestScoreContainerHardening]] - degree 4, connects to 1 community