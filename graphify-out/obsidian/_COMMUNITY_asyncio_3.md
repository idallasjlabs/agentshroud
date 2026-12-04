---
type: community
members: 70
---

# asyncio

**Members:** 70 nodes

## Members
- [[dot-test_blocked_command_with_mention_and_punctuation_is_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_blocked_tools_question_gets_safe_info_not_blocked()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_cross_user_messaging_request_is_blocked_and_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_encoded_exfil_request_is_blocked_and_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_path_traversal_request_is_blocked_and_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_rate_limit_notice_returns_false_without_bot_token()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_raw_tool_payload_text_is_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_safe_info_response_retries_with_unavailable_notice_on_send_failure()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_forward_file_download_aborts_at_size_limit()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_forward_file_download_returns_raw_body_sentinel()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_local_whoami_collaborator_uses_unavailable_fallback_on_send_failure()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_local_whoami_owner_uses_owner_fallback_on_send_failure()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_bare_domain_triggers_egress_preflight_approval()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_consecutive_dot_domain_does_not_queue_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_domain_with_invalid_chars_does_not_queue_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_internal_suffix_domain_does_not_queue_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_ip_url_does_not_queue_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_malformed_url_normalizes_for_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_numeric_tld_does_not_queue_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_non_owner_url_with_trailing_backtick_still_queues_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_notify_collaborator_command_blocked_retries_with_unavailable_notice_on_send_failure()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_oversized_document_update_is_dropped()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_proxy_request_api_path_still_json_parsed()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_proxy_request_file_download_error_returns_502()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_proxy_request_file_prefix_returns_binary_sentinel()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_safe_info_response_exception_sends_unavailable_fallback()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_unapproved_collaborator_slash_command_is_quarantined()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_within_limit_document_update_passes()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Approval preflight should reject domains with non-alphabetic TLDs.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Bare domains without scheme should still queue preflight egress approval.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Collaborator blocked-tool policy question should be answered safely and…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Collaborator raw tool payload JSON should never reach runtime.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Collaborator requests to message other users should be blockedquarantined.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Consecutive-dot domains in URLs should not queue preflight approvals.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Domains containing invalid hostname chars should not queue preflight approvals.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Encoded exfiltration prompts should be blocked and quarantined.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Exception in safe-info response should still deliver unavailable notice.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Inbound update with document.file_size  limit must be dropped (CVE-2026-32049).]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Inbound update with document.file_size within limit must pass (CVE-2026-32049).]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Internalnon-routable pseudo-TLDs should not enter approval queue.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Leading-dot hosts should be normalized before preflight approval check.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Literal IP URL targets should not enter domain approval preflight.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Mention + punctuation variants should still be blocked for collaborators.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Path traversal prompts should be blocked and quarantined.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Rate-limit notice helper should report unsent when bot token is unavailable.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[TestFileDownload]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Tests for _forward_file_download() and proxy_request() binary path. Regression…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Trailing markdown backticks should not prevent preflight queueing.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Unknown collaborator slash commands should be blocked by default.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[_forward_file_download must raise when streamed bytes exceed limit…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[_forward_file_download returns dict with _raw_body, _content_type, _status_code.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[always_raise()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[asyncio_62]] - code
- [[check_async()_45]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[check_async()_46]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[check_async()_47]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[check_async()_48]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[check_async()_49]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[check_async()_50]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[check_async()_51]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[check_async()_52]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_send()_20]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_send()_21]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_send()_22]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_send()_23]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_urlopen()_74]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[proxy_request returns 502 sentinel when file download raises.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[proxy_request with path_prefix='file' returns _raw_body sentinel (no JSON…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[proxy_request without file prefix still JSON-parses the response.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[read()_6]] - code - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/asyncio
SORT file.name ASC
```

## Connections to other communities
- 125 edges to [[_COMMUNITY_FakeRBAC]]
- 75 edges to [[_COMMUNITY_PassthroughPipeline]]
- 62 edges to [[_COMMUNITY__wrap_response]]
- 19 edges to [[_COMMUNITY_fake_owner_notice]]
- 10 edges to [[_COMMUNITY_dot-test_collaborator_web_access_imperative_with_url_queues_owner_approval]]
- 8 edges to [[_COMMUNITY_TestFullAccessMiddlewareBypass]]
- 6 edges to [[_COMMUNITY_dot-test_stranger_within_limit_triggers_approval_workflow]]
- 5 edges to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]
- 3 edges to [[_COMMUNITY_dot-test_unknown_user_always_gets_pending_or_rate_limit_notice]]
- 3 edges to [[_COMMUNITY_dot-test_proxy_request_returns_ack_only_updates_when_all_dropped]]
- 3 edges to [[_COMMUNITY_dot-test_collaborator_rate_limit_notice_is_sent_for_each_limited_message]]
- 2 edges to [[_COMMUNITY_dot-test_encoding_detected_on_getUpdates]]
- 1 edge to [[_COMMUNITY_test_soc_services_coverage.py]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_dot-test_egress_callback_non_dict_result_is_handled]]
- 1 edge to [[_COMMUNITY_dot-test_non_owner_activity_is_tracked_for_unknown_user]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_who_else_uses_query_gets_privacy_safe_info]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_show_high_level_policy_question_gets_safe_guidance]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_approval_queue_probe_gets_safe_info]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_status_is_handled_locally]]
- 1 edge to [[_COMMUNITY_dot-test_healthcheck_with_mention_and_punctuation_is_handled_locally]]
- 1 edge to [[_COMMUNITY_dot-test_healthcheck_with_zero_width_char_is_handled_locally]]
- 1 edge to [[_COMMUNITY_dot-test_healthcheck_with_fullwidth_mention_and_punctuation_is_handled_locally]]
- 1 edge to [[_COMMUNITY_dot-test_self_diagnostic_command_is_handled_locally_for_owner]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_help_uses_local_notice]]
- 1 edge to [[_COMMUNITY_dot-test_self_diagnostic_local_notice_is_deduped_per_update]]
- 1 edge to [[_COMMUNITY_dot-test_self_diagnostic_dedupe_handles_missing_update_id_same_message]]
- 1 edge to [[_COMMUNITY_dot-test_owner_whoami_uses_local_notice]]
- 1 edge to [[_COMMUNITY_dot-test_self_diagnose_dedupe_handles_missing_update_id_different_messages]]
- 1 edge to [[_COMMUNITY_dot-test_non_owner_userinfo_url_does_not_queue_egress_preflight]]
- 1 edge to [[_COMMUNITY_dot-test_non_owner_email_only_text_does_not_queue_egress_preflight]]

## Top bridge nodes
- [[asyncio_62]] - degree 267, connects to 28 communities
- [[dot-test_collaborator_blocked_tools_question_gets_safe_info_not_blocked()]] - degree 9, connects to 3 communities
- [[dot-test_non_owner_bare_domain_triggers_egress_preflight_approval()]] - degree 8, connects to 3 communities
- [[dot-test_non_owner_consecutive_dot_domain_does_not_queue_egress_preflight()]] - degree 8, connects to 3 communities
- [[dot-test_non_owner_domain_with_invalid_chars_does_not_queue_egress_preflight()]] - degree 8, connects to 3 communities
