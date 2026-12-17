---
type: community
members: 19
---

# Community 541

**Members:** 19 nodes

## Members
- [[.__init__()_96]] - code - gateway/security/falco_monitor.py
- [[._handle_critical()]] - code - gateway/security/falco_monitor.py
- [[._process_new_alerts()]] - code - gateway/security/falco_monitor.py
- [[.run()_9]] - code - gateway/security/falco_monitor.py
- [[.stop()_10]] - code - gateway/security/falco_monitor.py
- [[FalcoAlertWatcher]] - code - gateway/security/falco_monitor.py
- [[Path_13]] - code - gateway/security/falco_monitor.py
- [[Poll Falco alert files until stopped.]] - rationale - gateway/security/falco_monitor.py
- [[Tail Falco alert files and trigger progressive lockdown on CRITICAL alerts.]] - rationale - gateway/security/falco_monitor.py
- [[Watcher works without a lockdown module — only logs.]] - rationale - gateway/tests/test_falco_watcher.py
- [[_make_alert()]] - code - gateway/tests/test_falco_watcher.py
- [[test_critical_alert_triggers_lockdown()]] - code - gateway/tests/test_falco_watcher.py
- [[test_deduplication_same_alert_twice()]] - code - gateway/tests/test_falco_watcher.py
- [[test_falco_watcher.py]] - code - gateway/tests/test_falco_watcher.py
- [[test_missing_alert_dir_noop()]] - code - gateway/tests/test_falco_watcher.py
- [[test_multiple_critical_alerts()]] - code - gateway/tests/test_falco_watcher.py
- [[test_no_progressive_lockdown_configured()]] - code - gateway/tests/test_falco_watcher.py
- [[test_stop_halts_run_loop()]] - code - gateway/tests/test_falco_watcher.py
- [[test_warning_alert_not_blocked()]] - code - gateway/tests/test_falco_watcher.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_541
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_Community 1010]]
- 5 edges to [[_COMMUNITY_Community 358]]
- 4 edges to [[_COMMUNITY_Community 580]]
- 4 edges to [[_COMMUNITY_Community 226]]
- 2 edges to [[_COMMUNITY_Community 987]]
- 1 edge to [[_COMMUNITY_Community 5]]
- 1 edge to [[_COMMUNITY_Community 1030]]
- 1 edge to [[_COMMUNITY_Community 15]]

## Top bridge nodes
- [[FalcoAlertWatcher]] - degree 34, connects to 7 communities
- [[._process_new_alerts()]] - degree 4, connects to 1 community
- [[test_critical_alert_triggers_lockdown()]] - degree 4, connects to 1 community
- [[._handle_critical()]] - degree 3, connects to 1 community
- [[Path_13]] - degree 2, connects to 1 community