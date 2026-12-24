---
type: community
members: 12
---

# _retry

**Members:** 12 nodes

## Members
- [[dot-test_gives_up_after_attempts_and_reraises_last_error()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_passes_zero_based_attempt_index()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_returns_result_after_transient_failures()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_single_attempt_never_sleeps()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[Call ``fn(attempt)`` up to ``attempts`` times; re-raise the last error if all…]] - rationale - scripts/discover_upstream_versions.py
- [[TestRetry]] - code - gateway/tests/test_discover_upstream_versions.py
- [[Upstream fetches must survive a transient blip. 2026-10-16, dev host marvin…]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[_retry()]] - code - scripts/discover_upstream_versions.py
- [[_run()_3]] - code - scripts/discover_upstream_versions.py
- [[always_fails()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[flaky()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[fn()]] - code - gateway/tests/test_discover_upstream_versions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_retry
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY__guarded_fetch]]
- 2 edges to [[_COMMUNITY_discover_upstream_versions.py]]
- 1 edge to [[_COMMUNITY_test_discover_upstream_versions.py]]
- 1 edge to [[_COMMUNITY_discover]]
- 1 edge to [[_COMMUNITY_dot-_run]]

## Top bridge nodes
- [[_retry()]] - degree 10, connects to 4 communities
- [[TestRetry]] - degree 6, connects to 1 community
- [[_run()_3]] - degree 2, connects to 1 community
