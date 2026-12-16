---
type: community
members: 20
---

# Community 620

**Members:** 20 nodes

## Members
- [[.__init__()_2]] - code - gateway/security/falco_monitor.py
- [[.run()]] - code - gateway/security/falco_monitor.py
- [[.stop()]] - code - gateway/security/falco_monitor.py
- [[FalcoAlertWatcher]] - code - gateway/security/falco_monitor.py
- [[Path]] - code
- [[Poll Falco alert files until stopped.]] - rationale - gateway/security/falco_monitor.py
- [[Tail Falco alert files and trigger progressive lockdown on CRITICAL alerts.…]] - rationale - gateway/security/falco_monitor.py
- [[Tests for FalcoAlertWatcher — enforcement bridge from Falco alerts to…]] - rationale - gateway/tests/test_falco_watcher.py
- [[Watcher works without a lockdown module — only logs.]] - rationale - gateway/tests/test_falco_watcher.py
- [[_make_alert()]] - code - gateway/tests/test_falco_watcher.py
- [[asyncio_1]] - code
- [[counting_poll()]] - code - gateway/tests/test_falco_watcher.py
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
TABLE source_file, type FROM #community/Community_620
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_Community 177]]
- 3 edges to [[_COMMUNITY_Community 715]]
- 1 edge to [[_COMMUNITY_Community 0]]
- 1 edge to [[_COMMUNITY_Community 18]]
- 1 edge to [[_COMMUNITY_Community 27]]

## Top bridge nodes
- [[FalcoAlertWatcher]] - degree 20, connects to 4 communities
- [[test_falco_watcher.py]] - degree 11, connects to 1 community
- [[test_critical_alert_triggers_lockdown()]] - degree 5, connects to 1 community
- [[.run()]] - degree 3, connects to 1 community
- [[Path]] - degree 2, connects to 1 community