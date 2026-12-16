---
type: community
members: 9
---

# Severity

**Members:** 9 nodes

## Members
- [[dot-test_at_limit_file_scans_normally()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_clean_skill_allows()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_clean_skill_tree_allows()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_empty_content_allows()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_oversized_file_blocks()]] - code - gateway/tests/test_skill_guard.py
- [[Ordered severity ladder (``IntEnum`` so comparisons work).]] - rationale - gateway/security/skill_guard.py
- [[Severity]] - code - gateway/security/skill_guard.py
- [[TestCleanSkill]] - code - gateway/tests/test_skill_guard.py
- [[TestOversizedUnscannable]] - code - gateway/tests/test_skill_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Severity
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_SkillGuard]]
- 3 edges to [[_COMMUNITY_test_skill_guard.py]]
- 2 edges to [[_COMMUNITY_scan.py]]
- 1 edge to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 1 edge to [[_COMMUNITY_ScanResult]]
- 1 edge to [[_COMMUNITY_TestAggregation]]

## Top bridge nodes
- [[Severity]] - degree 12, connects to 6 communities
- [[TestCleanSkill]] - degree 7, connects to 3 communities
- [[TestOversizedUnscannable]] - degree 5, connects to 2 communities
- [[dot-test_clean_skill_allows()]] - degree 2, connects to 1 community
- [[dot-test_clean_skill_tree_allows()]] - degree 2, connects to 1 community
