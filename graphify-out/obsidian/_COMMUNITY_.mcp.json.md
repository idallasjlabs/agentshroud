---
type: community
members: 91
---

# .mcp.json

**Members:** 91 nodes

## Members
- [[.__call__()_14]] - code - gateway/tests/test_progressive_lockdown.py
- [[.__init__()_53]] - code - gateway/proxy/telegram_proxy.py
- [[.__init__()_121]] - code - gateway/security/progressive_lockdown.py
- [[.__init__()_203]] - code - gateway/tests/test_progressive_lockdown.py
- [[.__init__()_209]] - code - gateway/tests/test_soc_contributors.py
- [[._action()]] - code - gateway/security/progressive_lockdown.py
- [[._claim_notify()]] - code - gateway/security/progressive_lockdown.py
- [[._effective_level()]] - code - gateway/security/progressive_lockdown.py
- [[._get_state()]] - code - gateway/security/progressive_lockdown.py
- [[._refresh()]] - code - gateway/security/progressive_lockdown.py
- [[.advance()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.all_statuses()]] - code - gateway/security/progressive_lockdown.py
- [[.escalate_to()]] - code - gateway/security/progressive_lockdown.py
- [[.get_status()_2]] - code - gateway/security/progressive_lockdown.py
- [[.get_user_role()_3]] - code - gateway/tests/test_soc_contributors.py
- [[.is_suspended()]] - code - gateway/security/progressive_lockdown.py
- [[.level_of()]] - code - gateway/security/progressive_lockdown.py
- [[.record_block()]] - code - gateway/security/progressive_lockdown.py
- [[.reset()_2]] - code - gateway/security/progressive_lockdown.py
- [[.test_accepts_string_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_alert_level_at_3_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_all_statuses_empty_initially()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_all_statuses_excludes_reset_users()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_all_statuses_tracks_all_users()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_arbitrary_string_principals_are_isolated()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_async_gather_record_block_counts_exactly()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_blocks_inside_window_still_escalate()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_build_record_defaults_to_normal_when_no_lockdown_state()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_does_not_crash_if_lockdown_missing()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_prefers_app_wide_progressive_lockdown()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_reports_real_lockdown_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_build_record_reports_suspended_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_decay_off_by_default_blocks_never_age_out()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_escalated_floor_holds_against_later_low_block_counts()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_escalated_level_at_5_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_jumps_directly_to_requested_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_level_of_reflects_decay_without_new_blocks()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_list_contributors_populates_paused_per_user()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_load_paused_ids_defaults_to_empty_set_on_error()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_never_lowers_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_no_notify_below_alert_threshold()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_non_paused_user_reports_paused_false()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_notify_owner_fires_once_per_level()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_old_blocks_age_out_when_window_set()]] - code - gateway/tests/test_progressive_lockdown.py
- [[.test_paused_is_independent_of_lockdown_level()]] - code - gateway/tests/test_soc_contributors.py
- [[.test_paused_user_reports_paused_true()]] - code - gateway/tests/test_soc_contributors.py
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
- [[Bug 2 contributors.py must call get_status(), not the nonexistent get_level().]] - rationale - gateway/tests/test_soc_contributors.py
- [[Constraint check paused (owner-initiated) and lockdown_level         (auto-esca]] - rationale - gateway/tests/test_soc_contributors.py
- [[FakeClock]] - code - gateway/tests/test_progressive_lockdown.py
- [[Jump a principal directly to `level` (never lowers its current level).]] - rationale - gateway/security/progressive_lockdown.py
- [[LockdownAction]] - code - gateway/security/progressive_lockdown.py
- [[Owner command reset lockdown state for a principal. Returns True if existed.]] - rationale - gateway/security/progressive_lockdown.py
- [[ProgressiveLockdown]] - code - gateway/security/progressive_lockdown.py
- [[Record one blocked request for a principal and return the resulting action.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return True if the principal's session is currently suspended.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return True the first time `level` is reached; mark it as notified.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return current lockdown state for a principal (for collabs or owner inspection)]] - rationale - gateway/security/progressive_lockdown.py
- [[Return lockdown status for all tracked principals.]] - rationale - gateway/security/progressive_lockdown.py
- [[Return the principal's current level (decay applied); NORMAL if unknown.]] - rationale - gateway/security/progressive_lockdown.py
- [[SCRUM-203 the app-wide instance on app_state.progressive_lockdown wins.]] - rationale - gateway/tests/test_soc_contributors.py
- [[TestConcurrency]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestDecay]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestEscalateTo]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestLockdownLevelWiring]] - code - gateway/tests/test_soc_contributors.py
- [[TestPausedFieldWiring]] - code - gateway/tests/test_soc_contributors.py
- [[TestPrincipalKeys]] - code - gateway/tests/test_progressive_lockdown.py
- [[TestProgressiveLockdownUnit]] - code - gateway/tests/test_progressive_lockdown.py
- [[Tracks per-principal block counts and returns escalation actions.      Thread-sa]] - rationale - gateway/security/progressive_lockdown.py
- [[UserLockdownState]] - code - gateway/security/progressive_lockdown.py
- [[What the caller should do in response to this block.]] - rationale - gateway/security/progressive_lockdown.py
- [[_FakeRBAC_1]] - code - gateway/tests/test_soc_contributors.py
- [[_level_for_count()]] - code - gateway/security/progressive_lockdown.py
- [[_load_paused_ids must never crash record-building if the persisted         store]] - rationale - gateway/tests/test_soc_contributors.py
- [[_max_level()]] - code - gateway/security/progressive_lockdown.py
- [[paused feature ContributorRecord.paused reflects the persisted paused set.]] - rationale - gateway/tests/test_soc_contributors.py
- [[progressive_lockdown.py]] - code - gateway/security/progressive_lockdown.py
- [[state()]] - code - gateway/tests/test_soc_edge.py
- [[test_soc_contributors.py]] - code - gateway/tests/test_soc_contributors.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/mcpjson
SORT file.name ASC
```

## Connections to other communities
- 26 edges to [[_COMMUNITY__t()]]
- 25 edges to [[_COMMUNITY_TeamsConfig]]
- 13 edges to [[_COMMUNITY_ingest_apimain.py]]
- 8 edges to [[_COMMUNITY_scanner_integration.py]]
- 7 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 6 edges to [[_COMMUNITY_server.py]]
- 6 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_main.rs]]
- 2 edges to [[_COMMUNITY_ResourceGuard]]
- 2 edges to [[_COMMUNITY_DifferentialPIIDetector]]
- 1 edge to [[_COMMUNITY_test_dashboard.py]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_ConsentFramework]]
- 1 edge to [[_COMMUNITY_SOCWebSocketHandler]]
- 1 edge to [[_COMMUNITY_10. Troubleshooting]]
- 1 edge to [[_COMMUNITY_test_e2e.py]]

## Top bridge nodes
- [[ProgressiveLockdown]] - degree 110, connects to 12 communities
- [[.__init__()_53]] - degree 5, connects to 4 communities
- [[TestProgressiveLockdownUnit]] - degree 16, connects to 3 communities
- [[FakeClock]] - degree 14, connects to 3 communities
- [[TestEscalateTo]] - degree 12, connects to 3 communities