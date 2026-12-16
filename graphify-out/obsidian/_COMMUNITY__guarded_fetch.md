---
type: community
members: 28
---

# _guarded_fetch

**Members:** 28 nodes

## Members
- [[dot-test_first_attempt_keeps_default_resolver()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_forces_af_inet_inside_block_and_restores_after()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_hang_is_cut_by_deadline()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_propagates_fn_exception()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_raises_timeout_when_fn_hangs()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_restores_even_when_block_raises()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_retry_attempts_force_ipv4()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_returns_value_when_fn_finishes_in_time()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[A fetch that never returns must not hang the unattended run. 2026-10-16 the…]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[Every Docker Hub failure on marvin was on IPv6; curl -4 was 100% clean.]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[Force AF_INET for name resolution inside the block. Every Docker Hub failure…]] - rationale - scripts/discover_upstream_versions.py
- [[One attempt of ``fetch`` hard-bounded, IPv4-only after the first failure.]] - rationale - scripts/discover_upstream_versions.py
- [[Run ``fn`` in a daemon thread; raise ``TimeoutError`` if it outlives…]] - rationale - scripts/discover_upstream_versions.py
- [[TestCallWithDeadline]] - code - gateway/tests/test_discover_upstream_versions.py
- [[TestGuardedFetch]] - code - gateway/tests/test_discover_upstream_versions.py
- [[TestIPv4Only]] - code - gateway/tests/test_discover_upstream_versions.py
- [[_T]] - code
- [[_call_with_deadline()]] - code - scripts/discover_upstream_versions.py
- [[_getaddrinfo_v4()]] - code - scripts/discover_upstream_versions.py
- [[_guarded_fetch()]] - code - scripts/discover_upstream_versions.py
- [[_ipv4_only()]] - code - scripts/discover_upstream_versions.py
- [[boom()_15]] - code - gateway/tests/test_discover_upstream_versions.py
- [[fetch()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[fetch()_1]] - code - gateway/tests/test_discover_upstream_versions.py
- [[recorder()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[recorder()_1]] - code - gateway/tests/test_discover_upstream_versions.py
- [[recorder()_2]] - code - gateway/tests/test_discover_upstream_versions.py
- [[recorder()_3]] - code - gateway/tests/test_discover_upstream_versions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_guarded_fetch
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_test_discover_upstream_versions.py]]
- 3 edges to [[_COMMUNITY_discover_upstream_versions.py]]
- 2 edges to [[_COMMUNITY__retry]]
- 2 edges to [[_COMMUNITY_dot-_run]]
- 2 edges to [[_COMMUNITY_discover]]

## Top bridge nodes
- [[_guarded_fetch()]] - degree 10, connects to 3 communities
- [[_call_with_deadline()]] - degree 9, connects to 3 communities
- [[_ipv4_only()]] - degree 6, connects to 1 community
- [[TestCallWithDeadline]] - degree 5, connects to 1 community
- [[recorder()_2]] - degree 5, connects to 1 community
