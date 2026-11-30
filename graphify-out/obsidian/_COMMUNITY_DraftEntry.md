---
type: community
members: 48
---

# DraftEntry

**Members:** 48 nodes

## Members
- [[dot-__call__()_15]] - code - gateway/tests/test_citation_verifier.py
- [[dot-__init__()_232]] - code - gateway/tests/test_citation_verifier.py
- [[dot-_verifier()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-_verifier()_1]] - code - gateway/tests/test_citation_verifier.py
- [[dot-_verify_url()]] - code - gateway/security/citation_verifier.py
- [[dot-ok()_1]] - code - gateway/security/citation_verifier.py
- [[dot-test_allowlisted_live_source_kept()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_dropped_count_is_tamper_evident()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_generated_at_is_preserved()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_host_confusion_urls_rejected_and_never_fetched()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_mixed_valid_and_invalid_keeps_only_valid()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_multiple_valid_citations_all_kept()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_no_candidate_urls_dropped()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_not_ok_on_non_2xx()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_not_ok_without_content()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_off_allowlist_url_dropped_and_not_fetched()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_ok_requires_2xx_and_content()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_report_all_unverified_is_empty()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_report_keeps_verified_and_counts_dropped()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_self_asserted_verified_is_ignored()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_source_without_content_dropped()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_ssrf_unsafe_urls_rejected_before_fetch()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_unparseable_url_dropped()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_unreachable_source_dropped()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_verified_report_persists_with_intact_hashchain()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_wildcard_allowlist_match_kept()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-verify_entry()]] - code - gateway/security/citation_verifier.py
- [[dot-verify_report()]] - code - gateway/security/citation_verifier.py
- [[A source counts as proven only on a 2xx with non-empty content.]] - rationale - gateway/security/citation_verifier.py
- [[An unverified competitor claim submitted for citation checking.]] - rationale - gateway/security/citation_verifier.py
- [[CitationVerifier]] - code - gateway/security/citation_verifier.py
- [[Deterministic fetcher maps url - (status, sha_or_None). Records calls.]] - rationale - gateway/tests/test_citation_verifier.py
- [[DraftEntry]] - code - gateway/security/citation_verifier.py
- [[FetchOutcome]] - code - gateway/security/citation_verifier.py
- [[Re-fetch url and return a Citation iff it is allowlisted + live. SSRF…]] - rationale - gateway/security/citation_verifier.py
- [[Result of re-fetching a candidate citation URL through the web proxy.]] - rationale - gateway/security/citation_verifier.py
- [[Return a CompetitorEntry with only its valid citations, or None. None means the…]] - rationale - gateway/security/citation_verifier.py
- [[TestFetchOutcome]] - code - gateway/tests/test_citation_verifier.py
- [[TestVerifyEntry]] - code - gateway/tests/test_citation_verifier.py
- [[TestVerifyReport]] - code - gateway/tests/test_citation_verifier.py
- [[Tests for the citation verifier (SCRUM-75). The verifier ENFORCES that every…]] - rationale - gateway/tests/test_citation_verifier.py
- [[Verifies competitor claims against re-fetched, allowlisted sources.]] - rationale - gateway/security/citation_verifier.py
- [[Verify every draft claim; return a report of only verified claims. Claims…]] - rationale - gateway/security/citation_verifier.py
- [[_FakeFetcher_1]] - code - gateway/tests/test_citation_verifier.py
- [[_fetch()]] - code - gateway/security/citation_verifier.py
- [[parametrize_35]] - code
- [[test_citation_verifier.py]] - code - gateway/tests/test_citation_verifier.py
- [[test_default_allowlist_uses_permanent_egress_domains()]] - code - gateway/tests/test_citation_verifier.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/DraftEntry
SORT file.name ASC
```

## Connections to other communities
- 16 edges to [[_COMMUNITY_IntelReportStore]]
- 5 edges to [[_COMMUNITY_make_httpx_fetcher]]
- 5 edges to [[_COMMUNITY_test_intel_endpoint.py]]
- 4 edges to [[_COMMUNITY_api.py]]
- 1 edge to [[_COMMUNITY_EgressFilter]]

## Top bridge nodes
- [[CitationVerifier]] - degree 21, connects to 4 communities
- [[DraftEntry]] - degree 26, connects to 2 communities
- [[test_citation_verifier.py]] - degree 16, connects to 2 communities
- [[FetchOutcome]] - degree 11, connects to 2 communities
- [[dot-_verify_url()]] - degree 6, connects to 2 communities
