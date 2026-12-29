---
type: community
members: 24
---

# Community 301

**Members:** 24 nodes

## Members
- [[.process_inbound()_6]] - code - gateway/tests/test_progressive_lockdown.py
- [[.stop()_10]] - code - gateway/security/falco_monitor.py
- [[.test_attach_lockdown_replaces_instance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_falco_critical_escalates_instance_shared_with_telegram()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_lifespan_sets_one_shared_instance_for_telegram_and_falco()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_proxy_falls_back_to_private_instance_when_standalone()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_proxy_uses_injected_instance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[FakePipelineResult]] - code - gateway/tests/test_progressive_lockdown.py
- [[FalcoAlertWatcher]] - code - gateway/security/falco_monitor.py
- [[PassthroughPipeline]] - code - gateway/tests/test_progressive_lockdown.py
- [[Tail Falco alert files and trigger progressive lockdown on CRITICAL alerts.]] - rationale - gateway/security/falco_monitor.py
- [[TelegramAPIProxy_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestLifespanWiring]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestTelegramProxyInjection]] - code - gateway/tests/test_progressive_lockdown.py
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
TABLE source_file, type FROM #community/Community_301
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_Community 122]]
- 12 edges to [[_COMMUNITY_Community 226]]
- 5 edges to [[_COMMUNITY_Community 81]]
- 5 edges to [[_COMMUNITY_Community 198]]
- 4 edges to [[_COMMUNITY_Community 65]]
- 2 edges to [[_COMMUNITY_Community 57]]
- 2 edges to [[_COMMUNITY_Community 784]]
- 1 edge to [[_COMMUNITY_Community 924]]
- 1 edge to [[_COMMUNITY_Community 15]]

## Top bridge nodes
- [[FalcoAlertWatcher]] - degree 34, connects to 6 communities
- [[PassthroughPipeline]] - degree 11, connects to 4 communities
- [[TelegramAPIProxy_1]] - degree 11, connects to 4 communities
- [[TestTelegramProxyInjection]] - degree 8, connects to 4 communities
- [[TestLifespanWiring]] - degree 7, connects to 4 communities