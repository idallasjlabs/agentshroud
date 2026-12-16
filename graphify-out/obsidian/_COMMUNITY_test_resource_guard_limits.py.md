---
type: community
members: 29
---

# test_resource_guard_limits.py

**Members:** 29 nodes

## Members
- [[dot-check_vram_headroom()]] - code - gateway/security/resource_guard.py
- [[dot-test_cleanup_keeps_fresh_agents()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_cleanup_removes_stale_agents()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_cleanup_tolerates_missing_file()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_cleanup_unlinks_existing_and_clears_registry()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_disabled_when_threshold_zero()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_get_resource_guard_is_lazy_singleton()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_passes_with_sufficient_headroom()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_register_blocks_over_limit()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_register_under_limit()]] - code - gateway/tests/test_resource_guard_limits.py
- [[dot-test_rejects_insufficient_headroom()]] - code - gateway/tests/test_resource_guard_limits.py
- [[Behavior tests for ResourceGuard per-agent limit checks and VRAM pre-flight.…]] - rationale - gateway/tests/test_resource_guard_limits.py
- [[Exception_17]] - code
- [[Get the global resource guard instance, creating it lazily on first call.]] - rationale - gateway/security/resource_guard.py
- [[Pre-flight VRAM headroom check before dispatching a long-context local-model…]] - rationale - gateway/security/resource_guard.py
- [[Raised when a local-model call is rejected because estimated VRAM usage would…]] - rationale - gateway/security/resource_guard.py
- [[Resource Exhaustion Guard - Security Hardening Module Monitor and limit…]] - rationale - gateway/security/resource_guard.py
- [[TestExpiredUsageCleanup]] - code - gateway/tests/test_resource_guard_limits.py
- [[TestGlobalAccessor]] - code - gateway/tests/test_resource_guard_limits.py
- [[TestTempFiles]] - code - gateway/tests/test_resource_guard_limits.py
- [[TestVramHeadroom]] - code - gateway/tests/test_resource_guard_limits.py
- [[VRAMHeadroomError]] - code - gateway/security/resource_guard.py
- [[VRAMHeadroomError must be a distinct exception, not a subclass of…]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[fixture_96]] - code
- [[get_resource_guard()]] - code - gateway/security/resource_guard.py
- [[guard()_4]] - code - gateway/tests/test_resource_guard_limits.py
- [[resource_guard.py]] - code - gateway/security/resource_guard.py
- [[test_resource_guard_limits.py]] - code - gateway/tests/test_resource_guard_limits.py
- [[test_vram_headroom_error_is_not_resource_warning()]] - code - gateway/tests/test_llm_proxy_local_parity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_resource_guard_limitspy
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_ResourceGuard]]
- 3 edges to [[_COMMUNITY_LLMProxy]]
- 2 edges to [[_COMMUNITY_patch_1]]
- 1 edge to [[_COMMUNITY_dot-_get_disk_io_stats]]
- 1 edge to [[_COMMUNITY_setup_resource_guard]]
- 1 edge to [[_COMMUNITY_middleware.py]]
- 1 edge to [[_COMMUNITY_TestResourceGuard]]

## Top bridge nodes
- [[resource_guard.py]] - degree 11, connects to 6 communities
- [[test_resource_guard_limits.py]] - degree 13, connects to 2 communities
- [[VRAMHeadroomError]] - degree 10, connects to 2 communities
- [[get_resource_guard()]] - degree 5, connects to 1 community
- [[guard()_4]] - degree 4, connects to 1 community
