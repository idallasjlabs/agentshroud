---
type: community
members: 51
---

# test_progressive_lockdown.py

**Members:** 51 nodes

## Members
- [[dot-__init__()_131]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-_run_owner_cmd()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-_run_owner_cmd()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-_setup_proxy_with_capture()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-is_owner()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-process_inbound()_8]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_attach_lockdown_replaces_instance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_collab_notified_at_alert_threshold()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_collab_notified_at_escalated_threshold()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_collab_notified_at_suspended_threshold()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_collab_notified_only_once_per_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_locked_includes_unlock_hint()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_locked_lists_suspended_user()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_locked_no_active_lockdowns()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_locked_shows_all_non_normal_users()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_no_collab_notice_below_alert()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_owner_also_notified_on_threshold()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_owner_messages_pass_despite_collab_suspension()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_proxy_falls_back_to_private_instance_when_standalone()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_proxy_uses_injected_instance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_suspended_drop_notice_respects_cooldown()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_suspended_user_gets_drop_notice()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_unlock_clears_suspended_drop_cooldown()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_unlock_known_user_succeeds()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_unlock_unknown_user_reports_no_state()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_unlock_without_user_id_shows_usage()]] - code - gateway/tests/test_progressive_lockdown.py
- [[Drive a single owner command through the proxy and capture admin notices.]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[FakePipelineResult_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[FakeRBAC]] - code - gateway/tests/test_progressive_lockdown.py
- [[Owner messages must never be blocked by the suspension logic.]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[Owner should receive an escalation notice on the 3rd block.]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[PassthroughPipeline]] - code - gateway/tests/test_progressive_lockdown.py
- [[Return a TelegramAPIProxy wired with fake deps (no real HTTP).]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[TestCollabLockdownNotifications]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestLockedCommand]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestSuspendedDropNotice]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestTelegramProxyInjection]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestUnlockCommand]] - code - gateway/tests/test_progressive_lockdown.py
- [[Tests for progressive lockdown UX fixes. Covers 1. ProgressiveLockdown unit…]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[The 4th block stays at ALERT but must NOT fire a second notification.]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[Verify _quarantine_blocked_message sends threshold warnings to the collaborator.]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[Verify suspended users get a drop notice (rate-limited to avoid spam).]] - rationale - gateway/tests/test_progressive_lockdown.py
- [[_make_proxy()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[_make_update()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[_wrap()]] - code - gateway/tests/test_progressive_lockdown.py
- [[capture()]] - code - gateway/tests/test_progressive_lockdown.py
- [[capture()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[capture()_2]] - code - gateway/tests/test_progressive_lockdown.py
- [[capture_notice()]] - code - gateway/tests/test_progressive_lockdown.py
- [[capture_notice()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[test_progressive_lockdown.py]] - code - gateway/tests/test_progressive_lockdown.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_progressive_lockdownpy
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 7 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_FalcoAlertWatcher]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_telegram_proxy.py]]

## Top bridge nodes
- [[test_progressive_lockdown.py]] - degree 27, connects to 5 communities
- [[TestTelegramProxyInjection]] - degree 6, connects to 2 communities
- [[_make_proxy()_1]] - degree 17, connects to 1 community
- [[dot-_run_owner_cmd()_1]] - degree 14, connects to 1 community
- [[PassthroughPipeline]] - degree 7, connects to 1 community
