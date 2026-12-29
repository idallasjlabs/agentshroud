---
type: community
members: 57
---

# TeamsConfig

**Members:** 57 nodes

## Members
- [[.__init__()_93]] - code - gateway/security/falco_monitor.py
- [[.__init__()_202]] - code - gateway/tests/test_progressive_lockdown.py
- [[._handle_critical()]] - code - gateway/security/falco_monitor.py
- [[._process_new_alerts()]] - code - gateway/security/falco_monitor.py
- [[._run_owner_cmd()]] - code - gateway/tests/test_progressive_lockdown.py
- [[._run_owner_cmd()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[.is_owner()_3]] - code - gateway/tests/test_progressive_lockdown.py
- [[.process_inbound()_6]] - code - gateway/tests/test_progressive_lockdown.py
- [[.run()_9]] - code - gateway/security/falco_monitor.py
- [[.stop()_10]] - code - gateway/security/falco_monitor.py
- [[.test_attach_lockdown_replaces_instance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_falco_critical_escalates_instance_shared_with_telegram()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_lifespan_sets_one_shared_instance_for_telegram_and_falco()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_locked_includes_unlock_hint()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_locked_lists_suspended_user()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_locked_no_active_lockdowns()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_locked_shows_all_non_normal_users()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_owner_messages_pass_despite_collab_suspension()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_proxy_falls_back_to_private_instance_when_standalone()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_proxy_uses_injected_instance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_suspended_drop_notice_respects_cooldown()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_suspended_user_gets_drop_notice()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_unlock_clears_suspended_drop_cooldown()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_unlock_known_user_succeeds()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_unlock_unknown_user_reports_no_state()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_unlock_without_user_id_shows_usage()]] - code - gateway/tests/test_progressive_lockdown.py
- [[Drive a single owner command through the proxy and capture admin notices.]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[FakePipelineResult]] - code - gateway/tests/test_progressive_lockdown.py
- [[FakeRBAC]] - code - gateway/tests/test_progressive_lockdown.py
- [[FalcoAlertWatcher]] - code - gateway/security/falco_monitor.py
- [[Owner messages must never be blocked by the suspension logic.]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[PassthroughPipeline]] - code - gateway/tests/test_progressive_lockdown.py
- [[Path_14]] - code - gateway/security/falco_monitor.py
- [[Poll Falco alert files until stopped.]] - rationale - gateway/security/falco_monitor.py
- [[Return a TelegramAPIProxy wired with fake deps (no real HTTP).]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[Tail Falco alert files and trigger progressive lockdown on CRITICAL alerts.]] - rationale - gateway/security/falco_monitor.py
- [[TelegramAPIProxy_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestLifespanWiring]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestLockedCommand]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestSuspendedDropNotice]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestTelegramProxyInjection]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestUnlockCommand]] - code - gateway/tests/test_progressive_lockdown.py
- [[Verify suspended users get a drop notice (rate-limited to avoid spam).]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[Watcher works without a lockdown module — only logs.]] - rationale - gateway/tests/test_falco_watcher.py
- [[_make_alert()]] - code - gateway/tests/test_falco_watcher.py
- [[_make_proxy()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[_make_update()]] - code - gateway/tests/test_progressive_lockdown.py
- [[_wrap()]] - code - gateway/tests/test_progressive_lockdown.py
- [[test_critical_alert_triggers_lockdown()]] - code - gateway/tests/test_falco_watcher.py
- [[test_deduplication_same_alert_twice()]] - code - gateway/tests/test_falco_watcher.py
- [[test_falco_watcher.py]] - code - gateway/tests/test_falco_watcher.py
- [[test_missing_alert_dir_noop()]] - code - gateway/tests/test_falco_watcher.py
- [[test_multiple_critical_alerts()]] - code - gateway/tests/test_falco_watcher.py
- [[test_no_progressive_lockdown_configured()]] - code - gateway/tests/test_falco_watcher.py
- [[test_progressive_lockdown.py]] - code - gateway/tests/test_progressive_lockdown.py
- [[test_stop_halts_run_loop()]] - code - gateway/tests/test_falco_watcher.py
- [[test_warning_alert_not_blocked()]] - code - gateway/tests/test_falco_watcher.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TeamsConfig
SORT file.name ASC
```

## Connections to other communities
- 25 edges to [[_COMMUNITY_.mcp.json]]
- 11 edges to [[_COMMUNITY_scanner_integration.py]]
- 10 edges to [[_COMMUNITY__t()]]
- 4 edges to [[_COMMUNITY_DNSFilterConfig]]
- 3 edges to [[_COMMUNITY_10. Troubleshooting]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_.agentsskillsi-crSKILL]]

## Top bridge nodes
- [[test_progressive_lockdown.py]] - degree 23, connects to 5 communities
- [[FalcoAlertWatcher]] - degree 34, connects to 4 communities
- [[PassthroughPipeline]] - degree 11, connects to 3 communities
- [[TelegramAPIProxy_1]] - degree 11, connects to 3 communities
- [[TestLockedCommand]] - degree 10, connects to 3 communities