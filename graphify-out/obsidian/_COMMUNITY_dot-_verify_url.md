---
type: community
members: 6
---

# ._verify_url

**Members:** 6 nodes

## Members
- [[dot-_verify_url()]] - code - gateway/security/citation_verifier.py
- [[A verified source backing a competitor claim. A Citation is only created by the…]] - rationale - gateway/security/intel_report.py
- [[BaseModel_2]] - code
- [[Citation]] - code - gateway/security/intel_report.py
- [[Re-fetch url and return a Citation iff it is allowlisted + live. SSRF…]] - rationale - gateway/security/citation_verifier.py
- [[_fetch()]] - code - gateway/security/citation_verifier.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_verify_url
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_DraftEntry]]
- 2 edges to [[_COMMUNITY_make_httpx_fetcher]]
- 1 edge to [[_COMMUNITY_test_citation_verifier.py]]
- 1 edge to [[_COMMUNITY_CompetitiveIntelReport]]
- 1 edge to [[_COMMUNITY_pydantic]]
- 1 edge to [[_COMMUNITY_TestCompetitiveIntelReportSchema]]
- 1 edge to [[_COMMUNITY_EgressFilterConfig]]

## Top bridge nodes
- [[Citation]] - degree 6, connects to 3 communities
- [[dot-_verify_url()]] - degree 6, connects to 2 communities
- [[_fetch()]] - degree 3, connects to 2 communities
- [[BaseModel_2]] - degree 3, connects to 2 communities
