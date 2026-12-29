---
type: community
members: 27
---

# test_security_integration.py

**Members:** 27 nodes

## Members
- [[._check_request_rate()]] - code - gateway/security/killswitch_monitor.py
- [[._check_system_resources()]] - code - gateway/security/killswitch_monitor.py
- [[._check_token_usage()]] - code - gateway/security/killswitch_monitor.py
- [[._check_tool_call_rate()]] - code - gateway/security/killswitch_monitor.py
- [[._clean_old_metrics()]] - code - gateway/security/killswitch_monitor.py
- [[._count_recent_events()]] - code - gateway/security/killswitch_monitor.py
- [[._get_system_stats()]] - code - gateway/security/killswitch_monitor.py
- [[._log_heartbeat_result()]] - code - gateway/security/killswitch_monitor.py
- [[._send_anomaly_alert()]] - code - gateway/security/killswitch_monitor.py
- [[._send_heartbeat_alert()]] - code - gateway/security/killswitch_monitor.py
- [[.anomaly_detection()]] - code - gateway/security/killswitch_monitor.py
- [[.get_status()]] - code - gateway/security/killswitch_monitor.py
- [[.heartbeat_check()]] - code - gateway/security/killswitch_monitor.py
- [[Any_52]] - code - gateway/security/killswitch_monitor.py
- [[Check if request rate is abnormal.]] - rationale - gateway/security/killswitch_monitor.py
- [[Check if system resource usage is abnormal.]] - rationale - gateway/security/killswitch_monitor.py
- [[Check if the agent is responding within expected parameters.          Returns]] - rationale - gateway/security/killswitch_monitor.py
- [[Check if token usage is abnormal.]] - rationale - gateway/security/killswitch_monitor.py
- [[Check if tool call rate is abnormal.]] - rationale - gateway/security/killswitch_monitor.py
- [[Count events in the last N seconds.]] - rationale - gateway/security/killswitch_monitor.py
- [[Detect unusual patterns that might indicate rogue behavior.          Args]] - rationale - gateway/security/killswitch_monitor.py
- [[Get current kill switch monitor status.          Returns             Dict conta]] - rationale - gateway/security/killswitch_monitor.py
- [[Get current system statistics.]] - rationale - gateway/security/killswitch_monitor.py
- [[Log heartbeat result to file.]] - rationale - gateway/security/killswitch_monitor.py
- [[Remove metrics older than cutoff_time.]] - rationale - gateway/security/killswitch_monitor.py
- [[Send alert for anomaly detection.]] - rationale - gateway/security/killswitch_monitor.py
- [[Send alert for heartbeat failure.]] - rationale - gateway/security/killswitch_monitor.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_security_integrationpy
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_test_voice_stt_model_ab.py]]
- 8 edges to [[_COMMUNITY_AWS Cloud Management & FinOps Agent]]
- 2 edges to [[_COMMUNITY_test_claude_via_openai_path.py]]
- 1 edge to [[_COMMUNITY_URLAnalyzer]]

## Top bridge nodes
- [[Any_52]] - degree 21, connects to 3 communities
- [[._count_recent_events()]] - degree 7, connects to 2 communities
- [[.anomaly_detection()]] - degree 11, connects to 1 community
- [[._get_system_stats()]] - degree 7, connects to 1 community
- [[.heartbeat_check()]] - degree 6, connects to 1 community