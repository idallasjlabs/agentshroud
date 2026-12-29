---
type: community
members: 20
---

# test_security_toolchain.py

**Members:** 20 nodes

## Members
- [[.test_first_attempt_keeps_default_resolver()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_forces_af_inet_inside_block_and_restores_after()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_hang_is_cut_by_deadline()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_propagates_fn_exception()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_raises_timeout_when_fn_hangs()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_restores_even_when_block_raises()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_retry_attempts_force_ipv4()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_returns_value_when_fn_finishes_in_time()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[A fetch that never returns must not hang the unattended run.      2026-10-16 th]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[Every Docker Hub failure on marvin was on IPv6; curl -4 was 100% clean.]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[Force AF_INET for name resolution inside the block.      Every Docker Hub failur]] - rationale - scripts/discover_upstream_versions.py
- [[One attempt of ``fetch`` hard-bounded, IPv4-only after the first failure.]] - rationale - scripts/discover_upstream_versions.py
- [[Run ``fn`` in a daemon thread; raise ``TimeoutError`` if it outlives ``seconds``]] - rationale - scripts/discover_upstream_versions.py
- [[TestCallWithDeadline]] - code - gateway/tests/test_discover_upstream_versions.py
- [[TestGuardedFetch]] - code - gateway/tests/test_discover_upstream_versions.py
- [[TestIPv4Only]] - code - gateway/tests/test_discover_upstream_versions.py
- [[_T]] - code - scripts/discover_upstream_versions.py
- [[_call_with_deadline()]] - code - scripts/discover_upstream_versions.py
- [[_guarded_fetch()]] - code - scripts/discover_upstream_versions.py
- [[_ipv4_only()]] - code - scripts/discover_upstream_versions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_security_toolchainpy
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_LLMProxy]]
- 3 edges to [[_COMMUNITY_asyncio]]
- 2 edges to [[_COMMUNITY_vTaskDelay()]]
- 1 edge to [[_COMMUNITY_Phase 2 Development Tools]]
- 1 edge to [[_COMMUNITY_Shutdown & Recovery]]

## Top bridge nodes
- [[_guarded_fetch()]] - degree 10, connects to 3 communities
- [[_call_with_deadline()]] - degree 8, connects to 2 communities
- [[TestCallWithDeadline]] - degree 5, connects to 1 community
- [[_ipv4_only()]] - degree 5, connects to 1 community
- [[TestIPv4Only]] - degree 4, connects to 1 community