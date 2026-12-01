---
type: community
members: 6
---

# .rewrite_path

**Members:** 6 nodes

## Members
- [[dot-_apply_path_rewriting()]] - code - gateway/security/path_isolation.py
- [[dot-_is_base_directory_access()]] - code - gateway/security/path_isolation.py
- [[dot-rewrite_path()]] - code - gateway/security/path_isolation.py
- [[Apply path rewriting rules to isolate paths per user.]] - rationale - gateway/security/path_isolation.py
- [[Check if path is trying to access the base AgentShroud directory.]] - rationale - gateway/security/path_isolation.py
- [[Rewrite a path to isolate it to the user's namespace. Args path Original file…]] - rationale - gateway/security/path_isolation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/rewrite_path
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_PathIsolationManager]]
- 1 edge to [[_COMMUNITY_PathRewriteResult]]
- 1 edge to [[_COMMUNITY_dot-_sanitize_user_id]]

## Top bridge nodes
- [[dot-rewrite_path()]] - degree 7, connects to 3 communities
- [[dot-_apply_path_rewriting()]] - degree 4, connects to 1 community
- [[dot-_is_base_directory_access()]] - degree 3, connects to 1 community
