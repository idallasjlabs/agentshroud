---
type: community
members: 39
---

# WebProxy

**Members:** 39 nodes

## Members
- [[._apply_path_rewriting()]] - code - gateway/security/path_isolation.py
- [[._check_cross_user_access()]] - code - gateway/security/path_isolation.py
- [[._cleanup_user_directory()]] - code - gateway/security/path_isolation.py
- [[._ensure_user_directory()]] - code - gateway/security/path_isolation.py
- [[._get_user_temp_dir()]] - code - gateway/security/path_isolation.py
- [[._is_base_directory_access()]] - code - gateway/security/path_isolation.py
- [[._sanitize_user_id()]] - code - gateway/security/path_isolation.py
- [[.cleanup_abandoned_directories()]] - code - gateway/security/path_isolation.py
- [[.end_user_session()]] - code - gateway/security/path_isolation.py
- [[.get_user_temp_path()]] - code - gateway/security/path_isolation.py
- [[.register_user_session()]] - code - gateway/security/path_isolation.py
- [[.rewrite_path()]] - code - gateway/security/path_isolation.py
- [[.test_basic_result()]] - code - gateway/tests/test_path_isolation.py
- [[.test_blocked_result()]] - code - gateway/tests/test_path_isolation.py
- [[.test_custom_config()_2]] - code - gateway/tests/test_path_isolation.py
- [[.test_default_config()_5]] - code - gateway/tests/test_path_isolation.py
- [[Apply path rewriting rules to isolate paths per user.]] - rationale - gateway/security/path_isolation.py
- [[Check if path is trying to access another user's isolated namespace.          Re]] - rationale - gateway/security/path_isolation.py
- [[Check if path is trying to access the base AgentShroud directory.]] - rationale - gateway/security/path_isolation.py
- [[Clean up a user's isolated directory.]] - rationale - gateway/security/path_isolation.py
- [[Clean up abandoned user directories based on max age.]] - rationale - gateway/security/path_isolation.py
- [[End a user session and optionally clean up their isolated directory.]] - rationale - gateway/security/path_isolation.py
- [[Ensure user's isolated directory exists.]] - rationale - gateway/security/path_isolation.py
- [[Get a path within the user's isolated temp directory.]] - rationale - gateway/security/path_isolation.py
- [[Get the isolated temp directory path for a user.]] - rationale - gateway/security/path_isolation.py
- [[PathRewriteResult]] - code - gateway/security/path_isolation.py
- [[Register a new user session and create their isolated directory.]] - rationale - gateway/security/path_isolation.py
- [[Result of path rewriting operation.]] - rationale - gateway/security/path_isolation.py
- [[Rewrite a path to isolate it to the user's namespace.          Args]] - rationale - gateway/security/path_isolation.py
- [[Sanitize user ID to prevent path traversal attacks.]] - rationale - gateway/security/path_isolation.py
- [[Test PathRewriteResult dataclass.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test basic result creation.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test blocked result creation.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test custom configuration values._1]] - rationale - gateway/tests/test_path_isolation.py
- [[Test default configuration values._4]] - rationale - gateway/tests/test_path_isolation.py
- [[Test path isolation configuration.]] - rationale - gateway/tests/test_path_isolation.py
- [[TestPathIsolationConfig]] - code - gateway/tests/test_path_isolation.py
- [[TestPathRewriteResult]] - code - gateway/tests/test_path_isolation.py
- [[test_path_isolation.py]] - code - gateway/tests/test_path_isolation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/WebProxy
SORT file.name ASC
```

## Connections to other communities
- 19 edges to [[_COMMUNITY_Canvas Skill]]
- 2 edges to [[_COMMUNITY_soc.js]]

## Top bridge nodes
- [[PathRewriteResult]] - degree 8, connects to 2 communities
- [[._get_user_temp_dir()]] - degree 8, connects to 1 community
- [[.rewrite_path()]] - degree 7, connects to 1 community
- [[TestPathIsolationConfig]] - degree 7, connects to 1 community
- [[TestPathRewriteResult]] - degree 7, connects to 1 community