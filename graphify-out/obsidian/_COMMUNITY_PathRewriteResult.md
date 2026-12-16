---
type: community
members: 10
---

# PathRewriteResult

**Members:** 10 nodes

## Members
- [[dot-test_basic_result()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_blocked_result()]] - code - gateway/tests/test_path_isolation.py
- [[PathRewriteResult]] - code - gateway/security/path_isolation.py
- [[Result of path rewriting operation.]] - rationale - gateway/security/path_isolation.py
- [[Test PathRewriteResult dataclass.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test basic result creation.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test blocked result creation.]] - rationale - gateway/tests/test_path_isolation.py
- [[TestPathRewriteResult]] - code - gateway/tests/test_path_isolation.py
- [[path_isolation.py]] - code - gateway/security/path_isolation.py
- [[test_path_isolation.py]] - code - gateway/tests/test_path_isolation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/PathRewriteResult
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_PathIsolationManager]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_TestPathIsolationManager]]
- 1 edge to [[_COMMUNITY_middleware.py]]
- 1 edge to [[_COMMUNITY_test_all_modules_enforce.py]]

## Top bridge nodes
- [[path_isolation.py]] - degree 6, connects to 4 communities
- [[test_path_isolation.py]] - degree 7, connects to 3 communities
- [[PathRewriteResult]] - degree 7, connects to 1 community
