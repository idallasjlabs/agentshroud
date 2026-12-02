---
type: community
members: 12
---

# Community 1101

**Members:** 12 nodes

## Members
- [[.__init__()_47]] - code - gateway/tests/test_differential_pii_detector.py
- [[._detector_with_fake()]] - code - gateway/tests/test_differential_pii_detector.py
- [[.test_bare_city_name_not_flagged_but_street_address_is()]] - code - gateway/tests/test_differential_pii_detector.py
- [[.test_core_ssn_unioned_when_presidio_misses_it()]] - code - gateway/tests/test_differential_pii_detector.py
- [[.test_presidio_analyze_restricted_to_pii_entities()]] - code - gateway/tests/test_differential_pii_detector.py
- [[.test_presidio_exception_falls_back_to_regex()]] - code - gateway/tests/test_differential_pii_detector.py
- [[.test_presidio_result_becomes_pii_hit()]] - code - gateway/tests/test_differential_pii_detector.py
- [[Exercise the Presidio detection path with an injected fake analyzer. The real…]] - rationale - gateway/tests/test_differential_pii_detector.py
- [[TestPresidioPathContract]] - code - gateway/tests/test_differential_pii_detector.py
- [[_FakeRecognizerResult_1]] - code - gateway/tests/test_differential_pii_detector.py
- [[_analyze()]] - code - gateway/tests/test_differential_pii_detector.py
- [[_boom()_15]] - code - gateway/tests/test_differential_pii_detector.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1101
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_Community 577]]
- 1 edge to [[_COMMUNITY_Community 1019]]

## Top bridge nodes
- [[TestPresidioPathContract]] - degree 10, connects to 2 communities
- [[._detector_with_fake()]] - degree 7, connects to 1 community
- [[.test_presidio_result_becomes_pii_hit()]] - degree 4, connects to 1 community
- [[.test_bare_city_name_not_flagged_but_street_address_is()]] - degree 3, connects to 1 community
- [[.test_core_ssn_unioned_when_presidio_misses_it()]] - degree 3, connects to 1 community