---
type: community
members: 80
---

# ProgressiveLockdown

**Members:** 80 nodes

## Members
- [[dot-__call__()_2]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-__init__()_38]] - code - gateway/security/progressive_lockdown.py
- [[dot-__init__()_39]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-_action()]] - code - gateway/security/progressive_lockdown.py
- [[dot-_claim_notify()]] - code - gateway/security/progressive_lockdown.py
- [[dot-_effective_level()]] - code - gateway/security/progressive_lockdown.py
- [[dot-_get_state()]] - code - gateway/security/progressive_lockdown.py
- [[dot-_refresh()]] - code - gateway/security/progressive_lockdown.py
- [[dot-advance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-all_statuses()]] - code - gateway/security/progressive_lockdown.py
- [[dot-escalate_to()]] - code - gateway/security/progressive_lockdown.py
- [[dot-get_status()]] - code - gateway/security/progressive_lockdown.py
- [[dot-is_suspended()]] - code - gateway/security/progressive_lockdown.py
- [[dot-level_of()]] - code - gateway/security/progressive_lockdown.py
- [[dot-record_block()]] - code - gateway/security/progressive_lockdown.py
- [[dot-reset()]] - code - gateway/security/progressive_lockdown.py
- [[dot-test_accepts_string_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_alert_level_at_3_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_all_statuses_empty_initially()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_all_statuses_excludes_reset_users()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_all_statuses_tracks_all_users()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_arbitrary_string_principals_are_isolated()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_async_gather_record_block_counts_exactly()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_blocks_inside_window_still_escalate()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_decay_off_by_default_blocks_never_age_out()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_escalated_floor_holds_against_later_low_block_counts()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_escalated_level_at_5_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_falco_critical_escalates_instance_shared_with_telegram()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_jumps_directly_to_requested_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_level_of_reflects_decay_without_new_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_lifespan_sets_one_shared_instance_for_telegram_and_falco()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_never_lowers_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_no_notify_below_alert_threshold()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_notify_owner_fires_once_per_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_old_blocks_age_out_when_window_set()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_realert_after_full_decay()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_rejects_non_positive_window()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_rejects_unknown_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_reset_clears_escalation()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_reset_false_for_unknown_user()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_reset_removes_suspended_state()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_reset_true_for_known_user()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_same_level_does_not_renotify()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_suspended_level_at_10_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_suspension_is_sticky_under_decay()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_threaded_record_block_counts_exactly()]] - code - gateway/tests/test_progressive_lockdown.py
- [[Apply decay (if enabled) and recompute the principal's level.]] - rationale - gateway/security/progressive_lockdown.py
- [[Args decay_window_seconds When set, only blocks recorded within this many…]] - rationale - gateway/security/progressive_lockdown.py
- [[Enum_8]] - code
- [[FakeClock]] - code - gateway/tests/test_progressive_lockdown.py
- [[Jump a principal directly to `level` (never lowers its current level). The…]] - rationale - gateway/security/progressive_lockdown.py
- [[LockdownAction]] - code - gateway/security/progressive_lockdown.py
- [[LockdownLevel]] - code - gateway/security/progressive_lockdown.py
- [[Owner command reset lockdown state for a principal. Returns True if existed.]] - rationale - gateway/security/progressive_lockdown.py
- [[Progressive Lockdown — per-principal cumulative risk scoring and escalation.…]] - rationale - gateway/security/progressive_lockdown.py
- [[ProgressiveLockdown]] - code - gateway/security/progressive_lockdown.py
- [[Record one blocked request for a principal and return the resulting action.…]] - rationale - gateway/security/progressive_lockdown.py
- [[Return True if the principal's session is currently suspended.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return True the first time `level` is reached; mark it as notified.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return current lockdown state for a principal (for collabs or owner…]] - rationale - gateway/security/progressive_lockdown.py
- [[Return lockdown status for all tracked principals.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return the principal's current level (decay applied); NORMAL if unknown.]] - rationale - gateway/security/progressive_lockdown.py
- [[TestConcurrency]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestDecay]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestEscalateTo]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestLifespanWiring]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestPrincipalKeys]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestProgressiveLockdownUnit]] - code - gateway/tests/test_progressive_lockdown.py
- [[Tracks per-principal block counts and returns escalation actions. Thread-safe…]] - rationale - gateway/security/progressive_lockdown.py
- [[UserLockdownState]] - code - gateway/security/progressive_lockdown.py
- [[What the caller should do in response to this block.]] - rationale - gateway/security/progressive_lockdown.py
- [[__init__()]] - code - gateway/tests/test_progressive_lockdown.py
- [[_level_for_count()]] - code - gateway/security/progressive_lockdown.py
- [[_max_level()]] - code - gateway/security/progressive_lockdown.py
- [[asyncio_17]] - code
- [[hammer()]] - code - gateway/tests/test_progressive_lockdown.py
- [[one()]] - code - gateway/tests/test_progressive_lockdown.py
- [[progressive_lockdown.py]] - code - gateway/security/progressive_lockdown.py
- [[run()]] - code - gateway/tests/test_progressive_lockdown.py
- [[str_3]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ProgressiveLockdown
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_test_progressive_lockdown.py]]
- 9 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 6 edges to [[_COMMUNITY_test_edge_pipeline.py]]
- 5 edges to [[_COMMUNITY_test_soc_edge.py]]
- 4 edges to [[_COMMUNITY_call_pipeline.py]]
- 3 edges to [[_COMMUNITY_test_edge_e2e_sdk.py]]
- 2 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 2 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 2 edges to [[_COMMUNITY_FalcoAlertWatcher]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_telegram_proxy.py]]
- 1 edge to [[_COMMUNITY_lifespan]]

## Top bridge nodes
- [[ProgressiveLockdown]] - degree 75, connects to 11 communities
- [[progressive_lockdown.py]] - degree 14, connects to 6 communities
- [[LockdownLevel]] - degree 23, connects to 4 communities
- [[TestLifespanWiring]] - degree 6, connects to 3 communities
- [[dot-test_falco_critical_escalates_instance_shared_with_telegram()]] - degree 5, connects to 2 communities
