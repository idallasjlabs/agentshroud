---
type: community
members: 49
---

# cli/main.py

**Members:** 49 nodes

## Members
- [[Submit via the real tool-call path - action_type == f'tool_call_{tier}'.]] - rationale - gateway/tests/test_mfa_guard.py
- [[_queue()]] - code - gateway/tests/test_mfa_guard.py
- [[_ref_totp()]] - code - gateway/tests/test_mfa_guard.py
- [[_submit_enhanced_high_risk()]] - code - gateway/tests/test_mfa_guard.py
- [[_submit_high_risk()]] - code - gateway/tests/test_mfa_guard.py
- [[_submit_tool_call()]] - code - gateway/tests/test_mfa_guard.py
- [[now()_1]] - code - gateway/tests/test_mfa_guard.py
- [[test_counter_below_zero_skipped()]] - code - gateway/tests/test_mfa_guard.py
- [[test_custom_high_risk_action_types()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_disabled_approves_without_code()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_enabled_invalid_code_denied()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_enabled_missing_code_denied()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_enabled_replayed_code_denied()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_enabled_valid_code_approves()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_reject_never_requires_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_disabled_allows_even_high_risk_with_no_code()]] - code - gateway/tests/test_mfa_guard.py
- [[test_disabled_by_default_allows_without_factor()]] - code - gateway/tests/test_mfa_guard.py
- [[test_empty_code_denies()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enabled_without_secret_denies_fail_closed()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_decide_missing_code_denied()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_decide_missing_item_fail_closed()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_decide_reject_no_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_decide_valid_code_approves()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_critical_allowed_with_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_critical_blocked_without_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_high_allowed_with_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_high_blocked_without_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_medium_not_gated()]] - code - gateway/tests/test_mfa_guard.py
- [[test_expired_window_code_denies()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_bad_window_defaults_to_one()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_disabled_when_flag_unset()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_enabled_no_secret_warns()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_reads_secret_and_flag()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_reads_secret_file()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_unreadable_secret_file()]] - code - gateway/tests/test_mfa_guard.py
- [[test_invalid_base32_secret_treated_as_unconfigured()]] - code - gateway/tests/test_mfa_guard.py
- [[test_invalid_code_denies()]] - code - gateway/tests/test_mfa_guard.py
- [[test_is_required_tool_call_disabled_never_required()]] - code - gateway/tests/test_mfa_guard.py
- [[test_is_required_tool_call_tier_parsing()]] - code - gateway/tests/test_mfa_guard.py
- [[test_mfa_guard.py]] - code - gateway/tests/test_mfa_guard.py
- [[test_missing_code_denies_high_risk()]] - code - gateway/tests/test_mfa_guard.py
- [[test_non_high_risk_action_not_required()]] - code - gateway/tests/test_mfa_guard.py
- [[test_prune_used_drops_stale_entries()]] - code - gateway/tests/test_mfa_guard.py
- [[test_real_time_default_now()]] - code - gateway/tests/test_mfa_guard.py
- [[test_replayed_code_denies()]] - code - gateway/tests/test_mfa_guard.py
- [[test_uses_constant_time_compare()]] - code - gateway/tests/test_mfa_guard.py
- [[test_valid_totp_allows_high_risk()]] - code - gateway/tests/test_mfa_guard.py
- [[test_valid_totp_prev_window_allowed()]] - code - gateway/tests/test_mfa_guard.py
- [[test_wrong_length_code_denies()]] - code - gateway/tests/test_mfa_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/cli/mainpy
SORT file.name ASC
```

## Connections to other communities
- 30 edges to [[_COMMUNITY_TestProcScans]]
- 1 edge to [[_COMMUNITY_KillSwitchMonitor]]

## Top bridge nodes
- [[_queue()]] - degree 11, connects to 2 communities
- [[test_mfa_guard.py]] - degree 48, connects to 1 community
- [[_submit_high_risk()]] - degree 9, connects to 1 community
- [[_submit_tool_call()]] - degree 8, connects to 1 community
- [[_submit_enhanced_high_risk()]] - degree 6, connects to 1 community