---
type: community
members: 52
---

# ProgressiveLockdown

**Members:** 52 nodes

## Members
- [[dot-__call__()_5]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-__init__()_109]] - code - gateway/proxy/telegram_proxy.py
- [[dot-__init__()_110]] - code - gateway/security/progressive_lockdown.py
- [[dot-__init__()_111]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-advance()_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-all_statuses()]] - code - gateway/security/progressive_lockdown.py
- [[dot-get_status()_1]] - code - gateway/security/progressive_lockdown.py
- [[dot-reset()_1]] - code - gateway/security/progressive_lockdown.py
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
- [[dot-test_jumps_directly_to_requested_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[dot-test_level_of_reflects_decay_without_new_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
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
- [[Args decay_window_seconds When set, only blocks recorded within this many…]] - rationale - gateway/security/progressive_lockdown.py
- [[FakeClock_1]] - code - gateway/tests/test_progressive_lockdown.py
- [[Owner command reset lockdown state for a principal. Returns True if existed.]] - rationale - gateway/security/progressive_lockdown.py
- [[ProgressiveLockdown]] - code - gateway/security/progressive_lockdown.py
- [[Read persisted paused-collaborator IDs from disk. Owner-initiated manual pause…]] - rationale - gateway/security/rbac_config.py
- [[Return current lockdown state for a principal (for collabs or owner…]] - rationale - gateway/security/progressive_lockdown.py
- [[Return lockdown status for all tracked principals.]] - rationale - gateway/security/progressive_lockdown.py
- [[TestConcurrency]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestDecay]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestEscalateTo]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestPrincipalKeys]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestProgressiveLockdownUnit]] - code - gateway/tests/test_progressive_lockdown.py
- [[Tracks per-principal block counts and returns escalation actions. Thread-safe…]] - rationale - gateway/security/progressive_lockdown.py
- [[hammer()]] - code - gateway/tests/test_progressive_lockdown.py
- [[load_paused_collaborator_ids()]] - code - gateway/security/rbac_config.py
- [[one()]] - code - gateway/tests/test_progressive_lockdown.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ProgressiveLockdown
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_LockdownLevel]]
- 12 edges to [[_COMMUNITY_test_progressive_lockdown.py]]
- 9 edges to [[_COMMUNITY_ContributorManager]]
- 4 edges to [[_COMMUNITY_EdgeStore]]
- 3 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 2 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_telegram_proxy.py]]
- 2 edges to [[_COMMUNITY_test_soc_edge.py]]
- 1 edge to [[_COMMUNITY_RateLimiter]]
- 1 edge to [[_COMMUNITY_socmodels.py]]

## Top bridge nodes
- [[ProgressiveLockdown]] - degree 75, connects to 9 communities
- [[load_paused_collaborator_ids()]] - degree 7, connects to 4 communities
- [[dot-__init__()_109]] - degree 5, connects to 3 communities
- [[TestProgressiveLockdownUnit]] - degree 14, connects to 2 communities
- [[TestDecay]] - degree 10, connects to 2 communities
