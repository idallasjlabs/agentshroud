---
type: community
members: 83
---

# .mcp.json

**Members:** 83 nodes

## Members
- [[.__call__()_14]] - code - gateway/tests/test_progressive_lockdown.py
- [[.__init__()_121]] - code - gateway/security/progressive_lockdown.py
- [[.__init__()_202]] - code - gateway/tests/test_progressive_lockdown.py
- [[.__init__()_203]] - code - gateway/tests/test_progressive_lockdown.py
- [[._action()]] - code - gateway/security/progressive_lockdown.py
- [[._claim_notify()]] - code - gateway/security/progressive_lockdown.py
- [[._effective_level()]] - code - gateway/security/progressive_lockdown.py
- [[._get_state()]] - code - gateway/security/progressive_lockdown.py
- [[._refresh()]] - code - gateway/security/progressive_lockdown.py
- [[.advance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.all_statuses()]] - code - gateway/security/progressive_lockdown.py
- [[.escalate_to()]] - code - gateway/security/progressive_lockdown.py
- [[.get_status()_2]] - code - gateway/security/progressive_lockdown.py
- [[.is_owner()_3]] - code - gateway/tests/test_progressive_lockdown.py
- [[.is_suspended()]] - code - gateway/security/progressive_lockdown.py
- [[.level_of()]] - code - gateway/security/progressive_lockdown.py
- [[.process_inbound()_6]] - code - gateway/tests/test_progressive_lockdown.py
- [[.record_block()]] - code - gateway/security/progressive_lockdown.py
- [[.reset()_2]] - code - gateway/security/progressive_lockdown.py
- [[.test_accepts_string_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_alert_level_at_3_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_all_statuses_empty_initially()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_all_statuses_excludes_reset_users()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_all_statuses_tracks_all_users()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_arbitrary_string_principals_are_isolated()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_async_gather_record_block_counts_exactly()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_attach_lockdown_replaces_instance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_blocks_inside_window_still_escalate()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_decay_off_by_default_blocks_never_age_out()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_escalated_floor_holds_against_later_low_block_counts()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_escalated_level_at_5_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_falco_critical_escalates_instance_shared_with_telegram()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_jumps_directly_to_requested_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_level_of_reflects_decay_without_new_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_lifespan_sets_one_shared_instance_for_telegram_and_falco()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_never_lowers_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_no_notify_below_alert_threshold()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_notify_owner_fires_once_per_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_old_blocks_age_out_when_window_set()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_proxy_falls_back_to_private_instance_when_standalone()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_proxy_uses_injected_instance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_realert_after_full_decay()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_rejects_non_positive_window()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_rejects_unknown_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_reset_clears_escalation()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_reset_false_for_unknown_user()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_reset_removes_suspended_state()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_reset_true_for_known_user()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_same_level_does_not_renotify()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_suspended_level_at_10_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_suspension_is_sticky_under_decay()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_threaded_record_block_counts_exactly()]] - code - gateway/tests/test_progressive_lockdown.py
- [[Apply decay (if enabled) and recompute the principal's level.]] - rationale - gateway/security/progressive_lockdown.py
- [[Args             decay_window_seconds When set, only blocks recorded within th]] - rationale - gateway/security/progressive_lockdown.py
- [[FakeClock]] - code - gateway/tests/test_progressive_lockdown.py
- [[FakePipelineResult]] - code - gateway/tests/test_progressive_lockdown.py
- [[FakeRBAC]] - code - gateway/tests/test_progressive_lockdown.py
- [[Jump a principal directly to `level` (never lowers its current level).]] - rationale - gateway/security/progressive_lockdown.py
- [[LockdownAction]] - code - gateway/security/progressive_lockdown.py
- [[Owner command reset lockdown state for a principal. Returns True if existed.]] - rationale - gateway/security/progressive_lockdown.py
- [[PassthroughPipeline]] - code - gateway/tests/test_progressive_lockdown.py
- [[ProgressiveLockdown]] - code - gateway/security/progressive_lockdown.py
- [[Record one blocked request for a principal and return the resulting action.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return True if the principal's session is currently suspended.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return True the first time `level` is reached; mark it as notified.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return current lockdown state for a principal (for collabs or owner inspection)]] - rationale - gateway/security/progressive_lockdown.py
- [[Return lockdown status for all tracked principals.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return the principal's current level (decay applied); NORMAL if unknown.]] - rationale - gateway/security/progressive_lockdown.py
- [[TelegramAPIProxy_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestConcurrency]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestDecay]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestEscalateTo]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestLifespanWiring]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestPrincipalKeys]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestProgressiveLockdownUnit]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestTelegramProxyInjection]] - code - gateway/tests/test_progressive_lockdown.py
- [[Tracks per-principal block counts and returns escalation actions.      Thread-sa]] - rationale - gateway/security/progressive_lockdown.py
- [[UserLockdownState]] - code - gateway/security/progressive_lockdown.py
- [[What the caller should do in response to this block.]] - rationale - gateway/security/progressive_lockdown.py
- [[_level_for_count()]] - code - gateway/security/progressive_lockdown.py
- [[_max_level()]] - code - gateway/security/progressive_lockdown.py
- [[progressive_lockdown.py]] - code - gateway/security/progressive_lockdown.py
- [[test_progressive_lockdown.py]] - code - gateway/tests/test_progressive_lockdown.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/mcpjson
SORT file.name ASC
```

## Connections to other communities
- 34 edges to [[_COMMUNITY_SessionManager]]
- 14 edges to [[_COMMUNITY_test_scorecard_integrity.py]]
- 13 edges to [[_COMMUNITY_scanner_integration.py]]
- 13 edges to [[_COMMUNITY_DNSFilterConfig]]
- 9 edges to [[_COMMUNITY_GSDE&G Skills Reference Guide]]
- 5 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_main.rs]]
- 2 edges to [[_COMMUNITY__make_tm()]]
- 2 edges to [[_COMMUNITY_Skills by Category]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_AgentRegistry]]

## Top bridge nodes
- [[ProgressiveLockdown]] - degree 103, connects to 12 communities
- [[PassthroughPipeline]] - degree 11, connects to 4 communities
- [[TelegramAPIProxy_1]] - degree 11, connects to 4 communities
- [[FakeRBAC]] - degree 8, connects to 4 communities
- [[TestProgressiveLockdownUnit]] - degree 16, connects to 3 communities