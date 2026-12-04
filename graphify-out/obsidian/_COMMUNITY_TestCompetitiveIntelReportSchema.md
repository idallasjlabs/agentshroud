---
type: community
members: 13
---

# TestCompetitiveIntelReportSchema

**Members:** 13 nodes

## Members
- [[dot-test_empty_report_id_rejected()]] - code - gateway/tests/test_intel_pipeline.py
- [[dot-test_empty_source_rejected()]] - code - gateway/tests/test_intel_pipeline.py
- [[dot-test_full_valid_report()]] - code - gateway/tests/test_intel_pipeline.py
- [[dot-test_minimal_valid_report()]] - code - gateway/tests/test_intel_pipeline.py
- [[dot-test_missing_required_fields_raises()]] - code - gateway/tests/test_intel_pipeline.py
- [[dot-test_negative_security_score_rejected()]] - code - gateway/tests/test_intel_pipeline.py
- [[dot-test_report_roundtrips_via_json()]] - code - gateway/tests/test_intel_pipeline.py
- [[dot-test_report_serialises_to_json()]] - code - gateway/tests/test_intel_pipeline.py
- [[dot-test_security_score_above_max_rejected()]] - code - gateway/tests/test_intel_pipeline.py
- [[A single competitor record in a competitive intel report.]] - rationale - gateway/security/intel_report.py
- [[CompetitorEntry]] - code - gateway/security/intel_report.py
- [[TestCompetitiveIntelReportSchema]] - code - gateway/tests/test_intel_pipeline.py
- [[Tests for Pydantic model validation.]] - rationale - gateway/tests/test_intel_pipeline.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestCompetitiveIntelReportSchema
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_pydantic]]
- 2 edges to [[_COMMUNITY_DraftEntry]]
- 1 edge to [[_COMMUNITY_CompetitiveIntelReport]]
- 1 edge to [[_COMMUNITY_make_httpx_fetcher]]
- 1 edge to [[_COMMUNITY_dot-_verify_url]]

## Top bridge nodes
- [[CompetitorEntry]] - degree 12, connects to 4 communities
- [[TestCompetitiveIntelReportSchema]] - degree 13, connects to 2 communities
