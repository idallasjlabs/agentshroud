---
type: community
members: 30
---

# DraftEntry

**Members:** 30 nodes

## Members
- [[dot-_verifier()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-_verifier()_1]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_allowlisted_live_source_kept()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_dropped_count_is_tamper_evident()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_generated_at_is_preserved()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_host_confusion_urls_rejected_and_never_fetched()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_mixed_valid_and_invalid_keeps_only_valid()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_multiple_valid_citations_all_kept()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_no_candidate_urls_dropped()]] - code - gateway/tests/test_citation_verifier.py
- [[dot-test_off_allowlist_url_dropped_and_not_fetched()]] - code - gateway/tests/test_citation_verifier.py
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
- [[An unverified competitor claim submitted for citation checking.]] - rationale - gateway/security/citation_verifier.py
- [[CitationVerifier]] - code - gateway/security/citation_verifier.py
- [[DraftEntry]] - code - gateway/security/citation_verifier.py
- [[Return a CompetitorEntry with only its valid citations, or None. None means the…]] - rationale - gateway/security/citation_verifier.py
- [[TestVerifyEntry]] - code - gateway/tests/test_citation_verifier.py
- [[TestVerifyReport]] - code - gateway/tests/test_citation_verifier.py
- [[Verifies competitor claims against re-fetched, allowlisted sources.]] - rationale - gateway/security/citation_verifier.py
- [[Verify every draft claim; return a report of only verified claims. Claims…]] - rationale - gateway/security/citation_verifier.py
- [[parametrize_18]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/DraftEntry
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_test_citation_verifier.py]]
- 4 edges to [[_COMMUNITY_api.py]]
- 4 edges to [[_COMMUNITY_make_httpx_fetcher]]
- 3 edges to [[_COMMUNITY_CompetitiveIntelReport]]
- 3 edges to [[_COMMUNITY_dot-_verify_url]]
- 2 edges to [[_COMMUNITY_TestCompetitiveIntelReportSchema]]
- 2 edges to [[_COMMUNITY_IntelReportStore]]
- 1 edge to [[_COMMUNITY__inject_fetcher]]

## Top bridge nodes
- [[CitationVerifier]] - degree 21, connects to 7 communities
- [[DraftEntry]] - degree 26, connects to 3 communities
- [[TestVerifyReport]] - degree 11, connects to 3 communities
- [[dot-verify_entry()]] - degree 6, connects to 2 communities
- [[dot-_verifier()_1]] - degree 18, connects to 1 community
