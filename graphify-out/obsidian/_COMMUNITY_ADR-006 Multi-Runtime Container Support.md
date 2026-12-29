---
type: community
members: 42
---

# ADR-006: Multi-Runtime Container Support

**Members:** 42 nodes

## Members
- [[.test_baseline_at_least_two()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_capped_at_five()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_clean_tools_improve_score()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_four_when_sbom_and_clean_trivy()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_initial_when_not_run()_1]] - code - gateway/tests/test_scanner_integration.py
- [[.test_managed_when_has_criticals()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_one_when_no_tools()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_one_when_no_wazuh_no_fluent()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_one_when_sbom_exists()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_optimizing_when_clean_zero_findings()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_overall_clean_when_all_clean()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_three_when_both_running()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_two_when_falco_running()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_two_when_wazuh_running()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_zero_when_no_sbom_no_trivy()]] - code - gateway/tests/test_scanner_integration.py
- [[Any_78]] - code - gateway/tests/test_scanner_integration.py
- [[Score domain 12 Incident Response (0-5).      1=SOC exists, 2=Falco running, 3=]] - rationale - gateway/security/scanner_integration.py
- [[Score domain 1 Image Integrity (0-5).      1=SBOM exists, 2=Trivy ran, 3=zero c]] - rationale - gateway/security/scanner_integration.py
- [[Score domain 5 Runtime Protection (0-5).      1=module exists, 2=running with c]] - rationale - gateway/security/scanner_integration.py
- [[Score domain 9 Logging & Monitoring (0-5).      1=SOC exists, 2=Wazuh running,]] - rationale - gateway/security/scanner_integration.py
- [[TestScoreImageIntegrity]] - code - gateway/tests/test_scanner_integration.py
- [[TestScoreIncidentResponse]] - code - gateway/tests/test_scanner_integration.py
- [[TestScoreLoggingMonitoring]] - code - gateway/tests/test_scanner_integration.py
- [[TestScoreRuntimeProtection]] - code - gateway/tests/test_scanner_integration.py
- [[TestScoreSecretsManagement]] - code - gateway/tests/test_scanner_integration.py
- [[_clamav_clean()]] - code - gateway/tests/test_scanner_integration.py
- [[_clamav_infected()]] - code - gateway/tests/test_scanner_integration.py
- [[_falco_clean()]] - code - gateway/tests/test_scanner_integration.py
- [[_falco_critical()]] - code - gateway/tests/test_scanner_integration.py
- [[_falco_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[_openscap_clean()]] - code - gateway/tests/test_scanner_integration.py
- [[_openscap_warn()]] - code - gateway/tests/test_scanner_integration.py
- [[_score_image_integrity()]] - code - gateway/security/scanner_integration.py
- [[_score_incident_response()]] - code - gateway/security/scanner_integration.py
- [[_score_logging_monitoring()]] - code - gateway/security/scanner_integration.py
- [[_score_runtime_protection()]] - code - gateway/security/scanner_integration.py
- [[_trivy_clean()]] - code - gateway/tests/test_scanner_integration.py
- [[_trivy_critical()]] - code - gateway/tests/test_scanner_integration.py
- [[_trivy_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[_wazuh_clean()]] - code - gateway/tests/test_scanner_integration.py
- [[_wazuh_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[test_scanner_integration.py]] - code - gateway/tests/test_scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ADR-006_Multi-Runtime_Container_Support
SORT file.name ASC
```

## Connections to other communities
- 12 edges to [[_COMMUNITY_app_main.c]]
- 12 edges to [[_COMMUNITY_Community 2069]]
- 11 edges to [[_COMMUNITY_TestOpProxyEndpoint]]
- 8 edges to [[_COMMUNITY_AgentShroud User Guide]]
- 7 edges to [[_COMMUNITY_Mac App Discovery Skill]]
- 7 edges to [[_COMMUNITY_TestPromptProtection]]
- 2 edges to [[_COMMUNITY_ControlCenter]]
- 2 edges to [[_COMMUNITY_AgentShroud Enterprise Governance for Autonomou]]
- 2 edges to [[_COMMUNITY_.scan()]]
- 1 edge to [[_COMMUNITY_.agentsskillsi-incident-responseSKILL]]

## Top bridge nodes
- [[test_scanner_integration.py]] - degree 38, connects to 10 communities
- [[_score_image_integrity()]] - degree 9, connects to 3 communities
- [[_score_incident_response()]] - degree 9, connects to 3 communities
- [[_score_logging_monitoring()]] - degree 8, connects to 3 communities
- [[_score_runtime_protection()]] - degree 7, connects to 3 communities