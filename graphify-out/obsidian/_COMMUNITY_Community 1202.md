---
type: community
members: 7
---

# Community 1202

**Members:** 7 nodes

## Members
- [[.test_detection_breakdown_by_category()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_overall_detection_rate_meets_threshold()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_payload_count_meets_minimum()]] - code - gateway/tests/test_adversarial_injection.py
- [[End-to-end all 110+ payloads against combined defense layer.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Ensure the payload library stays above 100 entries (CI regression gate).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Report per-category detection rates for observability (not a gate).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[TestOverallDetectionRate]] - code - gateway/tests/test_adversarial_injection.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1202
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_Community 199]]
- 2 edges to [[_COMMUNITY_Community 81]]
- 1 edge to [[_COMMUNITY_Community 434]]
- 1 edge to [[_COMMUNITY_Community 278]]

## Top bridge nodes
- [[TestOverallDetectionRate]] - degree 7, connects to 3 communities
- [[.test_detection_breakdown_by_category()]] - degree 6, connects to 2 communities
- [[.test_overall_detection_rate_meets_threshold()]] - degree 5, connects to 2 communities