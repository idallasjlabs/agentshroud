---
type: community
members: 11
---

# Development Workflow: Read-Only Filesystem Strat

**Members:** 11 nodes

## Members
- [[.setup_method()_8]] - code - gateway/tests/test_main_endpoints.py
- [[.teardown_method()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_clamav_default_target_passes_allowlist()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_clamav_invalid_target_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_openscap_default_profile_passes_regex()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_openscap_invalid_profile_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_openscap_semicolon_profile_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_trivy_default_scan_type_passes_allowlist()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_trivy_invalid_scan_type_returns_400()]] - code - gateway/tests/test_main_endpoints.py
- [[Allowlist validation on ClamAV target, Trivy scan type, OpenSCAP profile.]] - rationale - gateway/tests/test_main_endpoints.py
- [[TestScanParameterAllowlists]] - code - gateway/tests/test_main_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Development_Workflow_Read-Only_Filesystem_Strat
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_Canvas Skill]]
- 1 edge to [[_COMMUNITY_Skill Technical Illustrator (TI)]]
- 1 edge to [[_COMMUNITY_TrustManager]]

## Top bridge nodes
- [[TestScanParameterAllowlists]] - degree 13, connects to 3 communities