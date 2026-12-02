---
source_file: "gateway/security/killswitch_monitor.py"
type: "code"
community: "Community 458"
location: "L29"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_458
---

# KillSwitchMonitor

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_221]] - `method` [EXTRACTED]
- [[._check_request_rate()]] - `method` [EXTRACTED]
- [[._check_system_resources()_1]] - `method` [EXTRACTED]
- [[._check_token_usage()]] - `method` [EXTRACTED]
- [[._check_tool_call_rate()]] - `method` [EXTRACTED]
- [[._clean_old_metrics()]] - `method` [EXTRACTED]
- [[._count_recent_events()]] - `method` [EXTRACTED]
- [[._get_system_stats()]] - `method` [EXTRACTED]
- [[._log_heartbeat_result()]] - `method` [EXTRACTED]
- [[._log_verification_result()]] - `method` [EXTRACTED]
- [[._make_monitor()]] - `calls` [EXTRACTED]
- [[._send_anomaly_alert()]] - `method` [EXTRACTED]
- [[._send_heartbeat_alert()]] - `method` [EXTRACTED]
- [[._send_verification_alert()]] - `method` [EXTRACTED]
- [[._test_docker_available()]] - `method` [EXTRACTED]
- [[._test_killswitch_mode()]] - `method` [EXTRACTED]
- [[._test_script_exists()]] - `method` [EXTRACTED]
- [[._test_script_permissions()]] - `method` [EXTRACTED]
- [[._test_script_syntax()]] - `method` [EXTRACTED]
- [[.anomaly_detection()]] - `method` [EXTRACTED]
- [[.get_status()_2]] - `method` [EXTRACTED]
- [[.heartbeat_check()]] - `method` [EXTRACTED]
- [[.test_all_pass_when_script_valid()]] - `calls` [EXTRACTED]
- [[.test_anomaly_detection_excessive_tool_calls()]] - `calls` [EXTRACTED]
- [[.test_anomaly_detection_normal()]] - `calls` [EXTRACTED]
- [[.test_clean_old_metrics_drops_stale_entries()]] - `calls` [EXTRACTED]
- [[.test_docker_unavailable_is_fail()]] - `calls` [EXTRACTED]
- [[.test_dry_run_exercises_enabled_modes()]] - `calls` [EXTRACTED]
- [[.test_excessive_requests_flagged()]] - `calls` [EXTRACTED]
- [[.test_excessive_tokens_flagged()]] - `calls` [EXTRACTED]
- [[.test_excessive_tool_calls_flagged_and_alerted()]] - `calls` [EXTRACTED]
- [[.test_fail_when_script_missing_triggers_alert()]] - `calls` [EXTRACTED]
- [[.test_failure_increments_and_alerts_at_threshold()]] - `calls` [EXTRACTED]
- [[.test_get_status()]] - `calls` [EXTRACTED]
- [[.test_get_status_reports_verification_due()]] - `calls` [EXTRACTED]
- [[.test_get_system_stats_handles_psutil_error()]] - `calls` [EXTRACTED]
- [[.test_healthy_resets_miss_counter()]] - `calls` [EXTRACTED]
- [[.test_heartbeat_check()]] - `calls` [EXTRACTED]
- [[.test_init()]] - `calls` [EXTRACTED]
- [[.test_no_anomaly_when_within_limits()]] - `calls` [EXTRACTED]
- [[.test_slow_when_response_exceeds_timeout()]] - `calls` [EXTRACTED]
- [[.test_system_resource_cpu_anomaly()]] - `calls` [EXTRACTED]
- [[.test_system_resource_memory_anomaly()]] - `calls` [EXTRACTED]
- [[.test_verify_killswitch_script_not_exists()]] - `calls` [EXTRACTED]
- [[.verify_killswitch()]] - `method` [EXTRACTED]
- [[KillSwitchConfig]] - `uses` [INFERRED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[Monitor and verify kill switch functionality. Provides automated verification…]] - `rationale_for` [EXTRACTED]
- [[TestAnomalyDetection]] - `uses` [INFERRED]
- [[TestHeartbeat]] - `uses` [INFERRED]
- [[TestKillSwitchMonitor]] - `uses` [INFERRED]
- [[TestKillSwitchVerification]] - `uses` [INFERRED]
- [[TestStatusAndStats]] - `uses` [INFERRED]
- [[TestVerifyKillswitch]] - `uses` [INFERRED]
- [[killswitch_monitor.py]] - `contains` [EXTRACTED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[test_killswitch_monitor.py]] - `imports` [EXTRACTED]
- [[test_killswitch_monitor_behavior.py]] - `imports` [EXTRACTED]
- [[test_observatory_mode.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_458