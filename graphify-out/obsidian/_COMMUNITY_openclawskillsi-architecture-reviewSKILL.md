---
type: community
members: 5
---

# openclaw/skills/i-architecture-review/SKILL.md

**Members:** 5 nodes

## Members
- [[.test_bot_filter_matches_normalised_image()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_missing_dir_returns_empty()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_plain_name_and_mtime_timestamp()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_timestamp_suffix_strip_branch()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[TestTrivyImageSummaries]] - code - gateway/tests/test_scanner_integration_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/openclaw/skills/i-architecture-review/SKILLmd
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_SCLClient]]
- 1 edge to [[_COMMUNITY_is_overloaded()]]

## Top bridge nodes
- [[TestTrivyImageSummaries]] - degree 5, connects to 1 community
- [[.test_plain_name_and_mtime_timestamp()]] - degree 2, connects to 1 community
- [[.test_timestamp_suffix_strip_branch()]] - degree 2, connects to 1 community
- [[.test_bot_filter_matches_normalised_image()]] - degree 2, connects to 1 community