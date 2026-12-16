---
type: community
members: 48
---

# asyncio

**Members:** 48 nodes

## Members
- [[dot-_make_proxy()_5]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-_send()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_blocked_command_with_punctuation_is_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_approval_token_probe_is_blocked_and_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_cross_tenant_probe_is_blocked_and_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_high_risk_approval_workflow_question_gets_safe_guidance()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_pairing_access_probe_is_blocked_and_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_revoke_command_is_blocked()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_service_control_request_is_blocked_and_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_command_for_the_other_bot_is_dropped_without_a_strike()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_command_is_dropped_and_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_group_notice_only_when_the_bot_is_addressed()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_consecutive_dot_domain_does_not_queue_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_mixed_scheme_prefers_http_url_for_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_ordinary_message_is_still_forwarded()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_owner_command_is_still_forwarded()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_proxy_request_api_path_still_json_parsed()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_proxy_request_file_download_error_returns_502()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_proxy_request_file_prefix_returns_binary_sentinel()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_same_message_polled_by_both_bots_counts_once()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_self_diagnose_local_notice_is_deduped_per_update()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_self_diagnostic_with_fullwidth_chars_is_handled_locally()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Approval callback token probing should be blocked and quarantined.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Approval workflow questions mentioning system commands should stay…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Collaborator revoke command must be blocked and quarantined.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Collaborator commands are blocked in groups, not only in DMs. Groups forward…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Collaborator messages must not queue preflight approval even with valid https…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Collaborator servicecontainer control requests should be blocked.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Consecutive-dot domains in URLs should not queue preflight approvals.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Cross-tenantworkspace data probes should be blocked and quarantined.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pairingaccess bootstrap probes should be blocked and quarantined.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Punctuation-obfuscated blocked commands should still be quarantined.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Self-diagnose local handler should dedupe repeated delivery of same update_id.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[TestGroupCollaboratorCommandBlock]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[The addressed bot's own poll records it; counting twice would speed up lockdown.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Unicode fullwidth self-diagnostic command should still be local-handled.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[asyncio_55]] - code
- [[check_async()_51]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[check_async()_52]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_notify()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_notify()_1]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_urlopen()_73]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_urlopen()_74]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_urlopen()_75]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[parametrize_19]] - code
- [[proxy_request returns 502 sentinel when file download raises.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[proxy_request with path_prefix='file' returns _raw_body sentinel (no JSON…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[proxy_request without file prefix still JSON-parses the response.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/asyncio
SORT file.name ASC
```

## Connections to other communities
- 133 edges to [[_COMMUNITY_FakeRBAC]]
- 54 edges to [[_COMMUNITY_dot-_make_proxy]]
- 36 edges to [[_COMMUNITY__wrap_response]]
- 35 edges to [[_COMMUNITY_fake_urlopen]]
- 19 edges to [[_COMMUNITY_fake_owner_notice]]
- 10 edges to [[_COMMUNITY_dot-test_collaborator_web_access_imperative_with_url_queues_owner_approval]]
- 8 edges to [[_COMMUNITY_MiddlewareResult]]
- 7 edges to [[_COMMUNITY_RateLimiter]]
- 6 edges to [[_COMMUNITY_BlockingPipeline]]
- 4 edges to [[_COMMUNITY_dot-test_stranger_within_limit_triggers_approval_workflow]]
- 3 edges to [[_COMMUNITY_dot-test_unknown_user_always_gets_pending_or_rate_limit_notice]]
- 3 edges to [[_COMMUNITY_dot-test_proxy_request_returns_ack_only_updates_when_all_dropped]]
- 2 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_dot-test_egress_callback_from_collaborator_is_rejected]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_who_else_uses_query_gets_privacy_safe_info]]
- 1 edge to [[_COMMUNITY_dot-test_owner_help_uses_local_notice_and_includes_revoke]]
- 1 edge to [[_COMMUNITY_dot-test_owner_collabs_command_shows_named_roster]]
- 1 edge to [[_COMMUNITY_dot-test_self_diagnostic_with_punctuation_is_handled_locally_for_collaborator]]
- 1 edge to [[_COMMUNITY_dot-test_owner_revoke_command_persists_pause_to_disk]]

## Top bridge nodes
- [[asyncio_55]] - degree 273, connects to 18 communities
- [[dot-test_collaborator_high_risk_approval_workflow_question_gets_safe_guidance()]] - degree 9, connects to 3 communities
- [[dot-test_self_diagnose_local_notice_is_deduped_per_update()]] - degree 9, connects to 3 communities
- [[dot-test_self_diagnostic_with_fullwidth_chars_is_handled_locally()]] - degree 9, connects to 3 communities
- [[TestGroupCollaboratorCommandBlock]] - degree 11, connects to 2 communities
