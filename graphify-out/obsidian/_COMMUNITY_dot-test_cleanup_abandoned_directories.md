---
type: community
members: 5
---

# .test_cleanup_abandoned_directories

**Members:** 5 nodes

## Members
- [[dot-test_cleanup_abandoned_directories()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_dont_cleanup_active_user_directories()]] - code - gateway/tests/test_path_isolation.py
- [[Test cleanup of abandoned user directories.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test that active user directories are not cleaned up.]] - rationale - gateway/tests/test_path_isolation.py
- [[patch_3]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_cleanup_abandoned_directories
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TestPathIsolationManager]]

## Top bridge nodes
- [[dot-test_cleanup_abandoned_directories()]] - degree 3, connects to 1 community
- [[dot-test_dont_cleanup_active_user_directories()]] - degree 3, connects to 1 community
