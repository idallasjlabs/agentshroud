---
source_file: "gateway/security/resource_guard.py"
type: "code"
community: "Community 147"
location: "L85"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_147
---

# ResourceGuard

## Connections
- [[.__del__()]] - `method` [EXTRACTED]
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_147]] - `method` [EXTRACTED]
- [[._alert_high_usage()]] - `method` [EXTRACTED]
- [[._check_system_resources()]] - `method` [EXTRACTED]
- [[._cleanup_expired_usage()]] - `method` [EXTRACTED]
- [[._get_disk_io_stats()]] - `method` [EXTRACTED]
- [[._monitor_resources()]] - `method` [EXTRACTED]
- [[._start_monitoring_task()]] - `method` [EXTRACTED]
- [[.add_alert_callback()_1]] - `method` [EXTRACTED]
- [[.check_cpu_limit()]] - `method` [EXTRACTED]
- [[.check_disk_write_limit()]] - `method` [EXTRACTED]
- [[.check_memory_limit()]] - `method` [EXTRACTED]
- [[.check_resource()]] - `method` [EXTRACTED]
- [[.check_vram_headroom()]] - `method` [EXTRACTED]
- [[.cleanup_temp_files()]] - `method` [EXTRACTED]
- [[.get_usage_stats()]] - `method` [EXTRACTED]
- [[.register_temp_file()]] - `method` [EXTRACTED]
- [[.setup_method()_28]] - `calls` [EXTRACTED]
- [[.start_request_tracking()]] - `method` [EXTRACTED]
- [[.stop()_9]] - `method` [EXTRACTED]
- [[.stop_monitoring()]] - `method` [EXTRACTED]
- [[.test_bridge_registered_via_add_alert_callback_fires_through()]] - `calls` [EXTRACTED]
- [[.test_check_cpu_limit_returns_false_on_exception()]] - `calls` [EXTRACTED]
- [[.test_check_disk_write_limit_returns_false_on_exception()]] - `calls` [EXTRACTED]
- [[.test_check_memory_limit_returns_false_on_exception()]] - `calls` [EXTRACTED]
- [[.test_cpu_limit_check()]] - `calls` [EXTRACTED]
- [[.test_disk_write_limit()]] - `calls` [EXTRACTED]
- [[.test_memory_limit_check()]] - `calls` [EXTRACTED]
- [[.test_resource_guard_init()]] - `calls` [EXTRACTED]
- [[.test_stop_cancels_monitor_task()]] - `calls` [EXTRACTED]
- [[.test_stop_cancels_monitor_task_and_idempotent()]] - `calls` [EXTRACTED]
- [[.test_usage_stats()]] - `calls` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[Monitor and limit resource usage per agentrequest.]] - `rationale_for` [EXTRACTED]
- [[TestResourceGuard]] - `uses` [INFERRED]
- [[TestResourceGuardAlertBridge]] - `uses` [INFERRED]
- [[TestResourceGuardFailClosed]] - `uses` [INFERRED]
- [[TestResourceGuardLifecycle]] - `uses` [INFERRED]
- [[TestResourceGuardWiring]] - `uses` [INFERRED]
- [[TestResourceProtection]] - `uses` [INFERRED]
- [[deep_security_test()]] - `uses` [INFERRED]
- [[get_resource_guard()]] - `calls` [EXTRACTED]
- [[guard()_4]] - `uses` [INFERRED]
- [[ingest_apimain.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[resource_guard.py]] - `contains` [EXTRACTED]
- [[setup_resource_guard()]] - `calls` [EXTRACTED]
- [[t_resource()]] - `calls` [EXTRACTED]
- [[test_llm_proxy_local_parity.py]] - `imports` [EXTRACTED]
- [[test_resource_guard.py]] - `imports` [EXTRACTED]
- [[test_resource_guard_limits.py]] - `imports` [EXTRACTED]
- [[test_resource_guard_vram_estimate_128k_tokens_triggers_rejection()]] - `calls` [EXTRACTED]
- [[test_resource_guard_vram_headroom_check_allows_small_context()]] - `calls` [EXTRACTED]
- [[test_resource_guard_vram_headroom_check_disabled_when_threshold_zero()]] - `calls` [EXTRACTED]
- [[test_resource_guard_vram_headroom_check_raises_on_insufficient_vram()]] - `calls` [EXTRACTED]
- [[test_resource_guard_wiring.py]] - `imports` [EXTRACTED]
- [[test_round2_hardening.py]] - `imports` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_147