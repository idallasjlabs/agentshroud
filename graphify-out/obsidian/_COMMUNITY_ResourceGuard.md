---
type: community
members: 51
---

# ResourceGuard

**Members:** 51 nodes

## Members
- [[dot-__del__()]] - code - gateway/security/resource_guard.py
- [[dot-__init__()_58]] - code - gateway/security/resource_guard.py
- [[dot-_alert_high_usage()]] - code - gateway/security/resource_guard.py
- [[dot-_check_system_resources()]] - code - gateway/security/resource_guard.py
- [[dot-_cleanup_expired_usage()]] - code - gateway/security/resource_guard.py
- [[dot-_get_disk_io_stats()]] - code - gateway/security/resource_guard.py
- [[dot-_monitor_resources()]] - code - gateway/security/resource_guard.py
- [[dot-_start_monitoring_task()]] - code - gateway/security/resource_guard.py
- [[dot-add_alert_callback()_1]] - code - gateway/security/resource_guard.py
- [[dot-check_cpu_limit()]] - code - gateway/security/resource_guard.py
- [[dot-check_disk_write_limit()]] - code - gateway/security/resource_guard.py
- [[dot-check_memory_limit()]] - code - gateway/security/resource_guard.py
- [[dot-check_resource()]] - code - gateway/security/resource_guard.py
- [[dot-cleanup_temp_files()]] - code - gateway/security/resource_guard.py
- [[dot-get_usage_stats()]] - code - gateway/security/resource_guard.py
- [[dot-register_temp_file()]] - code - gateway/security/resource_guard.py
- [[dot-start_request_tracking()]] - code - gateway/security/resource_guard.py
- [[dot-stop()_3]] - code - gateway/security/resource_guard.py
- [[dot-stop_monitoring()]] - code - gateway/security/resource_guard.py
- [[dot-test_check_cpu_limit_returns_false_on_exception()]] - code - gateway/tests/test_round2_hardening.py
- [[dot-test_check_disk_write_limit_returns_false_on_exception()]] - code - gateway/tests/test_round2_hardening.py
- [[dot-test_check_memory_limit_returns_false_on_exception()]] - code - gateway/tests/test_round2_hardening.py
- [[dot-test_stop_cancels_monitor_task_and_idempotent()]] - code - gateway/tests/test_resource_guard_wiring.py
- [[Add a callback function to be called when resource alerts are triggered.]] - rationale - gateway/security/resource_guard.py
- [[Any_21]] - code
- [[Background task to monitor resource usage and trigger alerts.]] - rationale - gateway/security/resource_guard.py
- [[Best-effort cleanup for test contexts that don't call stop().]] - rationale - gateway/security/resource_guard.py
- [[Check if agent has exceeded CPU time limit.]] - rationale - gateway/security/resource_guard.py
- [[Check if agent has exceeded disk write limit.]] - rationale - gateway/security/resource_guard.py
- [[Check if agent has exceeded memory limit.]] - rationale - gateway/security/resource_guard.py
- [[Check if resource usage is allowed for an agent. Args agent_id Unique agent…]] - rationale - gateway/security/resource_guard.py
- [[Check system-wide resource usage for anomalies (synchronous).]] - rationale - gateway/security/resource_guard.py
- [[Clean up old usage data (older than 5 minutes).]] - rationale - gateway/security/resource_guard.py
- [[Clean up temporary files for an agent.]] - rationale - gateway/security/resource_guard.py
- [[Current resource usage metrics.]] - rationale - gateway/security/resource_guard.py
- [[Get current disk IO statistics.]] - rationale - gateway/security/resource_guard.py
- [[Get current usage statistics.]] - rationale - gateway/security/resource_guard.py
- [[Monitor and limit resource usage per agentrequest.]] - rationale - gateway/security/resource_guard.py
- [[Register a temporary file for tracking.]] - rationale - gateway/security/resource_guard.py
- [[ResourceGuard]] - code - gateway/security/resource_guard.py
- [[ResourceUsage]] - code - gateway/security/resource_guard.py
- [[Start background monitoring task.]] - rationale - gateway/security/resource_guard.py
- [[Start tracking resources for a specific agentrequest.]] - rationale - gateway/security/resource_guard.py
- [[Stop background monitoring task cleanly.]] - rationale - gateway/security/resource_guard.py
- [[Stop background monitoring.]] - rationale - gateway/security/resource_guard.py
- [[TestResourceGuardFailClosed]] - code - gateway/tests/test_round2_hardening.py
- [[TestResourceGuardLifecycle]] - code - gateway/tests/test_resource_guard_wiring.py
- [[The lifespan must stop the background monitor task on shutdown.]] - rationale - gateway/tests/test_resource_guard_wiring.py
- [[Trigger a resource usage alert synchronously.]] - rationale - gateway/security/resource_guard.py
- [[Verify resource check methods return False (deny) on exception.]] - rationale - gateway/tests/test_round2_hardening.py
- [[asyncio_21]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ResourceGuard
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_ResourceLimits]]
- 8 edges to [[_COMMUNITY_test_resource_guard_limits.py]]
- 4 edges to [[_COMMUNITY_TestResourceGuard]]
- 2 edges to [[_COMMUNITY_TestResourceGuardAlertBridge]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_EnvironmentGuard]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_local_parity.py]]
- 1 edge to [[_COMMUNITY_test_security_audit.py]]
- 1 edge to [[_COMMUNITY_deep_security_test]]

## Top bridge nodes
- [[ResourceGuard]] - degree 59, connects to 11 communities
- [[TestResourceGuardFailClosed]] - degree 6, connects to 1 community
- [[TestResourceGuardLifecycle]] - degree 5, connects to 1 community
- [[dot-__init__()_58]] - degree 4, connects to 1 community
- [[ResourceUsage]] - degree 3, connects to 1 community
