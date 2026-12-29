---
type: community
members: 88
---

# KeyVault

**Members:** 88 nodes

## Members
- [[.__init__()_75]] - code - gateway/security/collaborator_tracker.py
- [[.__init__()_222]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[._append_contributor_log()]] - code - gateway/security/collaborator_tracker.py
- [[._coerce_timestamp()]] - code - gateway/security/collaborator_tracker.py
- [[._fake_get_updates_urlopen()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[._make_proxy()_6]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[._make_proxy_with_mock_buffer()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[._normalize_preview()]] - code - gateway/security/collaborator_tracker.py
- [[._normalize_username()]] - code - gateway/security/collaborator_tracker.py
- [[.get_activity()]] - code - gateway/security/collaborator_tracker.py
- [[.get_activity_summary()]] - code - gateway/security/collaborator_tracker.py
- [[.get_health()_1]] - code - gateway/security/collaborator_tracker.py
- [[.read()_3]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.record_activity()]] - code - gateway/security/collaborator_tracker.py
- [[.test_400_retry_no_loop()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_400_retry_succeeds_when_text_strippable()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_activity_command_renders_entries()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_activity_command_reports_tracker_unhealthy()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_connection_reset_before_send_is_retried()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_failed_write_makes_unhealthy()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_http_error_from_telegram_is_not_retried()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_initial_state_healthy()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_json_body_still_calls_mark_delivered()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_non_network_reason_is_not_retried()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_pending_includes_egress_entries()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_redaction_silent_no_owner_notice()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_resolve_text_field_falls_back_to_first_string_when_all_empty()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_resolve_text_field_prefers_first_non_empty_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_accepts_hyphen_delimiter()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_accepts_underscore_delimiter()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_handles_non_string_input()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_matches_cannot_to_access_variant()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_matches_healthcheck_skill_sandbox_error()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_matches_http_status_without_body()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_matches_memory_embedding_provider_error()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_matches_no_response_generated_phrase()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_requires_skill_marker_for_healthcheck_branch()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_rewrite_known_runtime_errors_returns_none_for_unrelated_text()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_second_failure_is_raised_not_retried_again()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_ssl_eof_before_send_is_retried_once()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_url_encoded_body_calls_mark_delivered()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Append one activity entry for any tracked collaborator or the owner.          Ar]] - rationale - gateway/security/collaborator_tracker.py
- [[B1 one-shot 400-retry for unbalanced HTML parse errors.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Best-effort float timestamp coercion for resilient log reads.]] - rationale - gateway/security/collaborator_tracker.py
- [[CollaboratorActivityTracker]] - code - gateway/security/collaborator_tracker.py
- [[CollaboratorActivityTracker.get_health() must return accurate counters.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[First sendMessage returns 400 'can't parse entities'; retry with plain text succ]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[JSON getUpdates body must still call mark_delivered (existing behaviour preserve]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Mirror activity into workspace contributor logs used by daily digests.]] - rationale - gateway/security/collaborator_tracker.py
- [[Normalize previews to single-line safe text for JSONL + markdown mirrors.]] - rationale - gateway/security/collaborator_tracker.py
- [[Normalize username for safe contributor-log tokenization.]] - rationale - gateway/security/collaborator_tracker.py
- [[Outbound filter must redact egress banners but NOT call _send_owner_admin_notice]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Owner's Telegram first_name with pipe chars is replaced by owner_display_name.]] - rationale - gateway/tests/test_collaborator_tracker.py
- [[Path_11]] - code - gateway/security/collaborator_tracker.py
- [[Persistent 400 returns the error after exactly one retry (no infinite loop).]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Return a health snapshot suitable for statusdetail.]] - rationale - gateway/security/collaborator_tracker.py
- [[Return activity entries sorted newest-first.          Args             since U]] - rationale - gateway/security/collaborator_tracker.py
- [[Return aggregated statistics over all recorded activity.          Returns]] - rationale - gateway/security/collaborator_tracker.py
- [[TestEgressBannerRedactionNoOwnerNotice]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestForwardRetriesUndeliveredRequest]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestOutboundTextFieldResolution]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestOwnerActivityNotice]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestPendingNoticeIncludesEgressSection]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestReplayBufferOffsetParsing]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestRuntimeRewriteHelpers]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestTelegram400Retry]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestTrackerGetHealth]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Tests for TelegramAPIProxy outbound security pipeline integration.  Proves that]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Tracks collaborator messages at the gateway level.      Records every inbound me]] - rationale - gateway/security/collaborator_tracker.py
- [[UIDs matching test_user prefix must be silently dropped.]] - rationale - gateway/tests/test_collaborator_tracker.py
- [[URL-encoded getUpdates body must call mark_delivered with the correct int offset]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Unit tests for deterministic runtime error rewrite helper behavior.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Unit tests for outbound text field resolution helper behavior.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Verify URL-encoded and JSON getUpdates bodies both trigger mark_delivered correc]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[When outbound text matches the banner, text is replaced but owner is NOT notifie]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[When tracker has entries, activity renders them.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[When tracker is None, activity returns honest error, not silent empty.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_FakeResp_1]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_eof()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_proxy_for_forward()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_run_forward()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_send_owner_activity_notice must render tracker entries or honest error.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_send_owner_pending_notice must append Pending Egress Requests when queue non-em]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[test_owner_display_name_overrides_pipe()]] - code - gateway/tests/test_collaborator_tracker.py
- [[test_telegram_proxy_outbound.py]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[test_test_user_prefix_blocked()]] - code - gateway/tests/test_collaborator_tracker.py
- [[test_unknown_user_recorded_when_dynamic_tracking_enabled()]] - code - gateway/tests/test_collaborator_tracker.py
- [[tracker()]] - code - gateway/tests/test_collaborator_tracker.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/KeyVault
SORT file.name ASC
```

## Connections to other communities
- 20 edges to [[_COMMUNITY_GroupRoleResolver]]
- 10 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 10 edges to [[_COMMUNITY_Quick Reference Commands]]
- 10 edges to [[_COMMUNITY_scanner_integration.py]]
- 6 edges to [[_COMMUNITY__make_cve()]]
- 6 edges to [[_COMMUNITY_TestOutputCanary]]
- 3 edges to [[_COMMUNITY_graphify Skill]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_MultiHostResult]]
- 2 edges to [[_COMMUNITY_PHASE_3A_3B_IMPLEMENTATION]]
- 2 edges to [[_COMMUNITY_ContainerEngine]]
- 2 edges to [[_COMMUNITY_.test_owner_deny_without_target_auto_selects_sin]]
- 2 edges to [[_COMMUNITY_test_anthropic_openai_translator.py]]
- 2 edges to [[_COMMUNITY_TestCheckCommandExecution]]
- 2 edges to [[_COMMUNITY_AgentShroud™ v0.8.0 Watchtower — Complete Feat]]
- 2 edges to [[_COMMUNITY_asyncio]]
- 2 edges to [[_COMMUNITY_TestForwardEndpoint]]
- 2 edges to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[CollaboratorActivityTracker]] - degree 50, connects to 15 communities
- [[test_telegram_proxy_outbound.py]] - degree 30, connects to 12 communities
- [[TestRuntimeRewriteHelpers]] - degree 16, connects to 3 communities
- [[TestReplayBufferOffsetParsing]] - degree 10, connects to 3 communities
- [[TestForwardRetriesUndeliveredRequest]] - degree 10, connects to 3 communities