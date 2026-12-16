---
type: community
members: 40
---

# test_telegram_proxy_outbound.py

**Members:** 40 nodes

## Members
- [[dot-__init__()_5]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-read()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_activity_command_renders_entries()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_activity_command_reports_tracker_unhealthy()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_connection_reset_before_send_is_retried()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_contextvar_takes_precedence_over_default()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_default_is_openclaw_when_not_injected()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_http_error_from_telegram_is_not_retried()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_injected_default_overrides_openclaw()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_non_network_reason_is_not_retried()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_pending_includes_egress_entries()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_second_failure_is_raised_not_retried_again()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_second_message_after_window_sends_again()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_ssl_eof_before_send_is_retried_once()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_two_messages_within_window_send_only_one_mirror()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Outbound filter must redact egress banners but NOT call…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[TestDefaultBotId]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestEgressBannerRedactionNoOwnerNotice]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestForwardRetriesUndeliveredRequest]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestOwnerActivityNotice]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestOwnerMirrorCoalescing]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestPendingNoticeIncludesEgressSection]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Tests for TelegramAPIProxy outbound security pipeline integration. Proves that…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[When tracker has entries, activity renders them.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[When tracker is None, activity returns honest error, not silent empty.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_FakeResp]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_active_bot_id returns the constructor-injected default when no contextvar is…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_capture()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_capture()_1]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_capture()_2]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_eof()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_fake_admin_notice()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_fake_admin_notice()_1]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_mirror_to_owner_if_collaborator must coalesce within the window.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_proxy_for_forward()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_run_forward()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_send_owner_activity_notice must render tracker entries or honest error.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_send_owner_pending_notice must append Pending Egress Requests when queue non-…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[fake_urlopen()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[test_telegram_proxy_outbound.py]] - code - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_telegram_proxy_outboundpy
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 7 edges to [[_COMMUNITY_asyncio_9]]
- 6 edges to [[_COMMUNITY__make_sanitizer]]
- 2 edges to [[_COMMUNITY_PIIConfig]]
- 2 edges to [[_COMMUNITY__make_multipart_body]]
- 2 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 2 edges to [[_COMMUNITY_TestReplayBufferOffsetParsing]]
- 2 edges to [[_COMMUNITY_TestOutboundClassifierHelpers]]
- 1 edge to [[_COMMUNITY_TestParseModeStrippedAfterPIIRedaction]]
- 1 edge to [[_COMMUNITY_TestTelegram400Retry]]
- 1 edge to [[_COMMUNITY_TestBuildCollaboratorSafeInfoResponse]]
- 1 edge to [[_COMMUNITY_dot-_looks_like_safe_collaborator_info_query]]
- 1 edge to [[_COMMUNITY_dot-_extract_first_egress_target]]
- 1 edge to [[_COMMUNITY_PromptGuard]]
- 1 edge to [[_COMMUNITY_TestOutboundPipelineIntegration]]
- 1 edge to [[_COMMUNITY_dot-_is_valid_domain_name]]
- 1 edge to [[_COMMUNITY_TestOutboundScanUnification]]
- 1 edge to [[_COMMUNITY_dot-_filter_outbound]]
- 1 edge to [[_COMMUNITY_dot-_rewrite_known_runtime_errors]]
- 1 edge to [[_COMMUNITY_TestWebSearchLog]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_ingest_apiconfig.py]]
- 1 edge to [[_COMMUNITY_Role]]

## Top bridge nodes
- [[test_telegram_proxy_outbound.py]] - degree 39, connects to 23 communities
- [[dot-test_activity_command_renders_entries()]] - degree 6, connects to 2 communities
- [[dot-test_activity_command_reports_tracker_unhealthy()]] - degree 6, connects to 2 communities
- [[dot-test_second_message_after_window_sends_again()]] - degree 5, connects to 2 communities
- [[TestEgressBannerRedactionNoOwnerNotice]] - degree 4, connects to 2 communities
