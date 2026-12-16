---
type: community
members: 8
---

# TestAggregation

**Members:** 8 nodes

## Members
- [[dot-_line_at()]] - code - gateway/security/skill_guard.py
- [[dot-test_binary_content_is_scanned_not_crash()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_line_at_out_of_range_returns_empty()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_scan_rejects_non_string_content()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_severity_ordering()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_tree_blocks_on_any_critical()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_tree_flags_on_medium()]] - code - gateway/tests/test_skill_guard.py
- [[TestAggregation]] - code - gateway/tests/test_skill_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestAggregation
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_SkillGuard]]
- 3 edges to [[_COMMUNITY_ScanResult]]
- 1 edge to [[_COMMUNITY_scan.py]]
- 1 edge to [[_COMMUNITY_Severity]]
- 1 edge to [[_COMMUNITY_test_skill_guard.py]]

## Top bridge nodes
- [[TestAggregation]] - degree 12, connects to 5 communities
- [[dot-_line_at()]] - degree 3, connects to 2 communities
- [[dot-test_binary_content_is_scanned_not_crash()]] - degree 2, connects to 1 community
- [[dot-test_scan_rejects_non_string_content()]] - degree 2, connects to 1 community
- [[dot-test_tree_blocks_on_any_critical()]] - degree 2, connects to 1 community
