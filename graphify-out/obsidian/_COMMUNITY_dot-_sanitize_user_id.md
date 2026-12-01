---
type: community
members: 6
---

# ._sanitize_user_id

**Members:** 6 nodes

## Members
- [[dot-_check_cross_user_access()]] - code - gateway/security/path_isolation.py
- [[dot-_sanitize_user_id()]] - code - gateway/security/path_isolation.py
- [[dot-cleanup_abandoned_directories()]] - code - gateway/security/path_isolation.py
- [[Check if path is trying to access another user's isolated namespace. Returns…]] - rationale - gateway/security/path_isolation.py
- [[Clean up abandoned user directories based on max age.]] - rationale - gateway/security/path_isolation.py
- [[Sanitize user ID to prevent path traversal attacks.]] - rationale - gateway/security/path_isolation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_sanitize_user_id
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_PathIsolationManager]]
- 1 edge to [[_COMMUNITY_dot-rewrite_path]]

## Top bridge nodes
- [[dot-_check_cross_user_access()]] - degree 4, connects to 2 communities
- [[dot-_sanitize_user_id()]] - degree 5, connects to 1 community
- [[dot-cleanup_abandoned_directories()]] - degree 3, connects to 1 community
