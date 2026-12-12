---
type: community
members: 38
---

# compute_scorecard

**Members:** 38 nodes

## Members
- [[dot-_all_not_run_patches()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_all_domains_have_required_fields()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_clean_tools_improve_score()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_compliance_new_keys_present()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_compute_weighted_subscore_full_score()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_compute_weighted_subscore_zero_for_empty_map()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_disa_stig_domain_map_valid()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_eu_ai_act_domain_map_valid()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_iso_42001_domain_map_valid()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_maturity_labels_valid()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_network_segmentation_baseline_three()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_nist_csf_domain_map_valid()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_overall_maturity_present()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_returns_thirty_three_domains()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_scorecard_domain_ids_are_sequential()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_secrets_management_baseline_two()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_standard_basis_present()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_timestamp_present()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_totals_present()]] - code - gateway/tests/test_scanner_integration.py
- [[dot-test_version_is_v090()]] - code - gateway/tests/test_scanner_integration.py
- [[Compute the 33-domain Security Scorecard. Domains 1–21 Container…]] - rationale - gateway/security/scanner_integration.py
- [[DISA STIG domain map references only valid domain IDs.]] - rationale - gateway/tests/test_scanner_integration.py
- [[Determine composite compliance level using the weakest-link rule. All 7 sub-…]] - rationale - gateway/security/scanner_integration.py
- [[Determine the highest achieved IEC 62443 Security Level. SL 1 All IEC-mapped…]] - rationale - gateway/security/scanner_integration.py
- [[EU AI Act domain map references only valid domain IDs.]] - rationale - gateway/tests/test_scanner_integration.py
- [[ISO 42001 domain map references only valid domain IDs.]] - rationale - gateway/tests/test_scanner_integration.py
- [[NIST CSF domain map references only valid domain IDs.]] - rationale - gateway/tests/test_scanner_integration.py
- [[New compliance sub-scores (EU AI Act, ISO 42001, NIST CSF, DISA STIG) appear in…]] - rationale - gateway/tests/test_scanner_integration.py
- [[Return weighted sub-score as 0.0–100.0 percentage.]] - rationale - gateway/security/scanner_integration.py
- [[Score domain 21 Container Runtime Isolation (0-5). CIS Section 5. 0=privileged…]] - rationale - gateway/security/scanner_integration.py
- [[TestComputeScorecard_1]] - code - gateway/tests/test_scanner_integration.py
- [[_compute_weighted_subscore returns 0.0 for an empty domain map.]] - rationale - gateway/tests/test_scanner_integration.py
- [[_compute_weighted_subscore returns 100.0 when all domains score 5.]] - rationale - gateway/tests/test_scanner_integration.py
- [[_compute_weighted_subscore()]] - code - gateway/security/scanner_integration.py
- [[_determine_compliance_level()]] - code - gateway/security/scanner_integration.py
- [[_determine_iec_sl()]] - code - gateway/security/scanner_integration.py
- [[_score_container_runtime_isolation()]] - code - gateway/security/scanner_integration.py
- [[compute_scorecard()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/compute_scorecard
SORT file.name ASC
```

## Connections to other communities
- 27 edges to [[_COMMUNITY_scanner_integration.py]]
- 12 edges to [[_COMMUNITY_test_scanner_integration.py]]
- 4 edges to [[_COMMUNITY__score_compliance_auditing]]
- 3 edges to [[_COMMUNITY__score_image_integrity]]
- 3 edges to [[_COMMUNITY_test_scorecard_integrity.py]]
- 2 edges to [[_COMMUNITY_get_trivy_summary]]
- 2 edges to [[_COMMUNITY_Any]]
- 2 edges to [[_COMMUNITY_socrouter.py]]
- 1 edge to [[_COMMUNITY_get_sbom]]
- 1 edge to [[_COMMUNITY_get_falco_summary]]
- 1 edge to [[_COMMUNITY_get_wazuh_summary]]

## Top bridge nodes
- [[compute_scorecard()]] - degree 61, connects to 11 communities
- [[dot-test_clean_tools_improve_score()]] - degree 8, connects to 4 communities
- [[dot-_all_not_run_patches()]] - degree 18, connects to 3 communities
- [[_compute_weighted_subscore()]] - degree 6, connects to 2 communities
- [[TestComputeScorecard_1]] - degree 21, connects to 1 community
