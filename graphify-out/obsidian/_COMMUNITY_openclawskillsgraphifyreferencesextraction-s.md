---
type: community
members: 5
---

# openclaw/skills/graphify/references/extraction-s

**Members:** 5 nodes

## Members
- [[.test_empty_dir_returns_false()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_fresh_file_returns_true()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_old_file_returns_false()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[.test_stat_error_returns_false()]] - code - gateway/tests/test_scanner_integration_coverage.py
- [[TestIsFresh]] - code - gateway/tests/test_scanner_integration_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/openclaw/skills/graphify/references/extraction-s
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_SCLClient]]
- 1 edge to [[_COMMUNITY_is_overloaded()]]
- 1 edge to [[_COMMUNITY_mcp-proxy-wrapper.js]]

## Top bridge nodes
- [[.test_old_file_returns_false()]] - degree 3, connects to 2 communities
- [[TestIsFresh]] - degree 5, connects to 1 community
- [[.test_fresh_file_returns_true()]] - degree 2, connects to 1 community