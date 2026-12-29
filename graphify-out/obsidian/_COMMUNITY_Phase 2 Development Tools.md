---
type: community
members: 8
---

# Phase 2: Development Tools

**Members:** 8 nodes

## Members
- [[.test_gives_up_after_attempts_and_reraises_last_error()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_passes_zero_based_attempt_index()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_returns_result_after_transient_failures()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_single_attempt_never_sleeps()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[Call ``fn(attempt)`` up to ``attempts`` times; re-raise the last error if all fa]] - rationale - scripts/discover_upstream_versions.py
- [[TestRetry]] - code - gateway/tests/test_discover_upstream_versions.py
- [[Upstream fetches must survive a transient blip.      2026-10-16, dev host marvin]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[_retry()]] - code - scripts/discover_upstream_versions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Phase_2_Development_Tools
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_LLMProxy]]
- 1 edge to [[_COMMUNITY_test_security_toolchain.py]]
- 1 edge to [[_COMMUNITY_Shutdown & Recovery]]
- 1 edge to [[_COMMUNITY_vTaskDelay()]]

## Top bridge nodes
- [[_retry()]] - degree 10, connects to 4 communities
- [[TestRetry]] - degree 6, connects to 1 community