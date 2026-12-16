---
type: community
members: 26
---

# ResourceLimits

**Members:** 26 nodes

## Members
- [[dot-test_cpu_limit_check()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_disk_write_limit()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_memory_limit_check()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_prompt_guard_large_input()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_resource_guard_init()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_session_rate_limit()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_setup_resource_guard_returns_real_guard_with_default_limits()]] - code - gateway/tests/test_resource_guard_wiring.py
- [[dot-test_setup_with_custom_limits_overrides_defaults()]] - code - gateway/tests/test_resource_guard_wiring.py
- [[dot-test_subagent_monitor_loaded()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_usage_stats()]] - code - gateway/tests/test_security_audit.py
- [[Configuration for resource limits.]] - rationale - gateway/security/resource_guard.py
- [[Large inputs shouldn't crash prompt guard.]] - rationale - gateway/tests/test_security_audit.py
- [[ResourceGuard is instantiated at startup and reachable on app_state.]] - rationale - gateway/tests/test_resource_guard_wiring.py
- [[ResourceGuard ↔ AlertDispatcher wiring tests. Covers the post-review fix where…]] - rationale - gateway/tests/test_resource_guard_wiring.py
- [[ResourceLimits]] - code - gateway/security/resource_guard.py
- [[Setup resource guard with custom limits.]] - rationale - gateway/security/resource_guard.py
- [[Small context request passes VRAM headroom check.]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[Test resource limits and DoS prevention.]] - rationale - gateway/tests/test_security_audit.py
- [[TestResourceGuardWiring]] - code - gateway/tests/test_resource_guard_wiring.py
- [[TestResourceProtection]] - code - gateway/tests/test_security_audit.py
- [[VRAM check is skipped when max_vram_headroom_mb=0 (disabled).]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[setup_resource_guard()]] - code - gateway/security/resource_guard.py
- [[t_resource()]] - code - gateway/ingest_api/main.py
- [[test_resource_guard_vram_headroom_check_allows_small_context()]] - code - gateway/tests/test_llm_proxy_local_parity.py
- [[test_resource_guard_vram_headroom_check_disabled_when_threshold_zero()]] - code - gateway/tests/test_llm_proxy_local_parity.py
- [[test_resource_guard_wiring.py]] - code - gateway/tests/test_resource_guard_wiring.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ResourceLimits
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_ResourceGuard]]
- 6 edges to [[_COMMUNITY_test_resource_guard_limits.py]]
- 5 edges to [[_COMMUNITY_TestResourceGuard]]
- 4 edges to [[_COMMUNITY_deep_security_test]]
- 3 edges to [[_COMMUNITY_test_llm_proxy_local_parity.py]]
- 2 edges to [[_COMMUNITY_test_security_audit.py]]
- 2 edges to [[_COMMUNITY_SubagentMonitor]]
- 2 edges to [[_COMMUNITY_PromptGuard]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_TestResourceGuardAlertBridge]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[ResourceLimits]] - degree 29, connects to 7 communities
- [[TestResourceProtection]] - degree 16, connects to 5 communities
- [[setup_resource_guard()]] - degree 9, connects to 3 communities
- [[test_resource_guard_wiring.py]] - degree 7, connects to 2 communities
- [[test_resource_guard_vram_headroom_check_allows_small_context()]] - degree 4, connects to 2 communities
