---
type: community
members: 12
---

# _inject_fetcher

**Members:** 12 nodes

## Members
- [[dot-test_all_unverified_yields_empty_report()]] - code - gateway/tests/test_intel_endpoint.py
- [[dot-test_keeps_verified_drops_unverified()]] - code - gateway/tests/test_intel_endpoint.py
- [[dot-test_missing_required_field_returns_422()]] - code - gateway/tests/test_intel_endpoint.py
- [[dot-test_persisted_report_is_retrievable_and_chain_valid()]] - code - gateway/tests/test_intel_endpoint.py
- [[dot-test_requires_auth()_3]] - code - gateway/tests/test_intel_endpoint.py
- [[dot-test_too_many_candidate_urls_rejected()]] - code - gateway/tests/test_intel_endpoint.py
- [[dot-test_too_many_entries_rejected()]] - code - gateway/tests/test_intel_endpoint.py
- [[Point the endpoint's verifier at a deterministic fake fetcher.]] - rationale - gateway/tests/test_intel_endpoint.py
- [[TestSubmitAuth]] - code - gateway/tests/test_intel_endpoint.py
- [[TestSubmitEndpoint]] - code - gateway/tests/test_intel_endpoint.py
- [[_draft()]] - code - gateway/tests/test_intel_endpoint.py
- [[_inject_fetcher()]] - code - gateway/tests/test_intel_endpoint.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_inject_fetcher
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_make_httpx_fetcher]]
- 1 edge to [[_COMMUNITY_test_citation_verifier.py]]
- 1 edge to [[_COMMUNITY_DraftEntry]]

## Top bridge nodes
- [[_inject_fetcher()]] - degree 10, connects to 3 communities
- [[_draft()]] - degree 8, connects to 1 community
- [[TestSubmitEndpoint]] - degree 7, connects to 1 community
- [[TestSubmitAuth]] - degree 2, connects to 1 community
