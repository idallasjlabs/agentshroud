---
type: community
members: 43
---

# Community 147

**Members:** 43 nodes

## Members
- [[.__del__()]] - code - gateway/security/resource_guard.py
- [[.check_cpu_limit()]] - code - gateway/security/resource_guard.py
- [[.check_memory_limit()]] - code - gateway/security/resource_guard.py
- [[.cleanup_temp_files()]] - code - gateway/security/resource_guard.py
- [[.register_temp_file()]] - code - gateway/security/resource_guard.py
- [[.setup_method()_28]] - code - gateway/tests/test_resource_guard.py
- [[.start_request_tracking()]] - code - gateway/security/resource_guard.py
- [[.stop()_9]] - code - gateway/security/resource_guard.py
- [[.test_check_cpu_limit_returns_false_on_exception()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_check_disk_write_limit_returns_false_on_exception()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_check_memory_limit_returns_false_on_exception()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_cpu_limit_check()]] - code - gateway/tests/test_security_audit.py
- [[.test_disk_write_limit()]] - code - gateway/tests/test_security_audit.py
- [[.test_memory_limit_check()]] - code - gateway/tests/test_security_audit.py
- [[.test_prompt_guard_large_input()]] - code - gateway/tests/test_security_audit.py
- [[.test_resource_guard_init()]] - code - gateway/tests/test_security_audit.py
- [[.test_subagent_monitor_loaded()]] - code - gateway/tests/test_security_audit.py
- [[.test_usage_stats()]] - code - gateway/tests/test_security_audit.py
- [[128k token request at 4 bytestoken KV cache triggers rejection at 4096 MB…]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[Best-effort cleanup for test contexts that don't call stop().]] - rationale - gateway/security/resource_guard.py
- [[Check if agent has exceeded CPU time limit.]] - rationale - gateway/security/resource_guard.py
- [[Check if agent has exceeded memory limit.]] - rationale - gateway/security/resource_guard.py
- [[Clean up temporary files for an agent.]] - rationale - gateway/security/resource_guard.py
- [[Configuration for resource limits.]] - rationale - gateway/security/resource_guard.py
- [[Large inputs shouldn't crash prompt guard.]] - rationale - gateway/tests/test_security_audit.py
- [[Monitor and limit resource usage per agentrequest.]] - rationale - gateway/security/resource_guard.py
- [[Register a temporary file for tracking.]] - rationale - gateway/security/resource_guard.py
- [[ResourceGuard]] - code - gateway/security/resource_guard.py
- [[ResourceLimits]] - code - gateway/security/resource_guard.py
- [[Small context request passes VRAM headroom check.]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[Start tracking resources for a specific agentrequest.]] - rationale - gateway/security/resource_guard.py
- [[Stop background monitoring task cleanly.]] - rationale - gateway/security/resource_guard.py
- [[Test resource limits and DoS prevention.]] - rationale - gateway/tests/test_security_audit.py
- [[TestResourceGuardFailClosed]] - code - gateway/tests/test_round2_hardening.py
- [[TestResourceProtection]] - code - gateway/tests/test_security_audit.py
- [[VRAM check is skipped when max_vram_headroom_mb=0 (disabled).]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[Verify resource check methods return False (deny) on exception.]] - rationale - gateway/tests/test_round2_hardening.py
- [[check_vram_headroom raises VRAMHeadroomError when estimated VRAM exceeds budget.]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[t_resource()]] - code - gateway/ingest_api/main.py
- [[test_resource_guard_vram_estimate_128k_tokens_triggers_rejection()]] - code - gateway/tests/test_llm_proxy_local_parity.py
- [[test_resource_guard_vram_headroom_check_allows_small_context()]] - code - gateway/tests/test_llm_proxy_local_parity.py
- [[test_resource_guard_vram_headroom_check_disabled_when_threshold_zero()]] - code - gateway/tests/test_llm_proxy_local_parity.py
- [[test_resource_guard_vram_headroom_check_raises_on_insufficient_vram()]] - code - gateway/tests/test_llm_proxy_local_parity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_147
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_Community 545]]
- 10 edges to [[_COMMUNITY_Community 344]]
- 9 edges to [[_COMMUNITY_Community 1096]]
- 8 edges to [[_COMMUNITY_Community 362]]
- 6 edges to [[_COMMUNITY_Community 20]]
- 3 edges to [[_COMMUNITY_Community 78]]
- 3 edges to [[_COMMUNITY_Community 105]]
- 2 edges to [[_COMMUNITY_Community 1173]]
- 2 edges to [[_COMMUNITY_Community 74]]
- 2 edges to [[_COMMUNITY_Community 6]]
- 2 edges to [[_COMMUNITY_Community 1]]
- 2 edges to [[_COMMUNITY_Community 30]]
- 2 edges to [[_COMMUNITY_Community 485]]
- 1 edge to [[_COMMUNITY_Community 71]]
- 1 edge to [[_COMMUNITY_Community 135]]
- 1 edge to [[_COMMUNITY_Community 25]]
- 1 edge to [[_COMMUNITY_Community 2190]]
- 1 edge to [[_COMMUNITY_Community 2191]]

## Top bridge nodes
- [[ResourceGuard]] - degree 59, connects to 15 communities
- [[ResourceLimits]] - degree 29, connects to 8 communities
- [[TestResourceProtection]] - degree 16, connects to 4 communities
- [[test_resource_guard_vram_estimate_128k_tokens_triggers_rejection()]] - degree 5, connects to 2 communities
- [[test_resource_guard_vram_headroom_check_raises_on_insufficient_vram()]] - degree 5, connects to 2 communities