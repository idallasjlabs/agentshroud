---
type: community
members: 20
---

# CompetitiveIntelReport

**Members:** 20 nodes

## Members
- [[dot-__init__()_197]] - code - gateway/security/intel_report.py
- [[dot-_compute_content_hash()]] - code - gateway/security/intel_report.py
- [[dot-_load_latest_file()]] - code - gateway/security/intel_report.py
- [[dot-load_latest()]] - code - gateway/security/intel_report.py
- [[dot-report_id_not_empty()]] - code - gateway/security/intel_report.py
- [[dot-save()_1]] - code - gateway/security/intel_report.py
- [[dot-source_not_empty()]] - code - gateway/security/intel_report.py
- [[dot-verify_integrity()]] - code - gateway/security/intel_report.py
- [[CompetitiveIntelReport]] - code - gateway/security/intel_report.py
- [[Compute SHA-256 over the canonical content fields of a report. Fields included…]] - rationale - gateway/security/intel_report.py
- [[Derive content_hash from the canonical content fields. Only computed when…]] - rationale - gateway/security/intel_report.py
- [[Load the most recently saved report. Args verify If True, raise…]] - rationale - gateway/security/intel_report.py
- [[Path_65]] - code
- [[Persist report to the store, linking it to the previous report. Sets…]] - rationale - gateway/security/intel_report.py
- [[Return True iff the stored content_hash matches recomputation.]] - rationale - gateway/security/intel_report.py
- [[Return the most recent JSON file in the store, or None.]] - rationale - gateway/security/intel_report.py
- [[Schema for a Hermes-generated competitive intelligence report. The…]] - rationale - gateway/security/intel_report.py
- [[_compute_hash()]] - code - gateway/security/intel_report.py
- [[field_validator_3]] - code
- [[model_validator]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/CompetitiveIntelReport
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_IntelReportStore]]
- 5 edges to [[_COMMUNITY_pydantic]]
- 3 edges to [[_COMMUNITY_DraftEntry]]
- 1 edge to [[_COMMUNITY_TestCompetitiveIntelReportSchema]]
- 1 edge to [[_COMMUNITY_make_httpx_fetcher]]
- 1 edge to [[_COMMUNITY_test_citation_verifier.py]]
- 1 edge to [[_COMMUNITY_dot-_verify_url]]

## Top bridge nodes
- [[CompetitiveIntelReport]] - degree 21, connects to 7 communities
- [[dot-load_latest()]] - degree 5, connects to 2 communities
- [[_compute_hash()]] - degree 5, connects to 1 community
- [[dot-_load_latest_file()]] - degree 5, connects to 1 community
- [[dot-save()_1]] - degree 5, connects to 1 community
