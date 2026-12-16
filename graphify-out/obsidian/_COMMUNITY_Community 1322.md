---
type: community
members: 9
---

# Community 1322

**Members:** 9 nodes

## Members
- [[.test_capped_at_five()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_four_when_sbom_and_clean_trivy()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_one_when_sbom_exists()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_zero_when_no_sbom_no_trivy()]] - code - gateway/tests/test_scanner_integration.py
- [[Score domain 1 Image Integrity (0-5). 1=SBOM exists, 2=Trivy ran, 3=zero…]] - rationale - gateway/security/scanner_integration.py
- [[TestScoreImageIntegrity_1]] - code - gateway/tests/test_scanner_integration.py
- [[_score_image_integrity()]] - code - gateway/security/scanner_integration.py
- [[_trivy_clean()]] - code - gateway/tests/test_scanner_integration.py
- [[_trivy_not_run()]] - code - gateway/tests/test_scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1322
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Community 233]]
- 3 edges to [[_COMMUNITY_Community 515]]
- 3 edges to [[_COMMUNITY_Community 189]]
- 2 edges to [[_COMMUNITY_Community 154]]
- 2 edges to [[_COMMUNITY_Community 516]]
- 1 edge to [[_COMMUNITY_Community 578]]
- 1 edge to [[_COMMUNITY_Community 66]]

## Top bridge nodes
- [[_score_image_integrity()]] - degree 10, connects to 5 communities
- [[_trivy_clean()]] - degree 7, connects to 5 communities
- [[_trivy_not_run()]] - degree 7, connects to 5 communities
- [[TestScoreImageIntegrity_1]] - degree 5, connects to 1 community