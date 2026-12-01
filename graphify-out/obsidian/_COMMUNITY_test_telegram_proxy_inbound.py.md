---
type: community
members: 42
---

# test_telegram_proxy_inbound.py

**Members:** 42 nodes

## Members
- [[dot-process_inbound()_1]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-process_inbound()_2]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-process_inbound()_3]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_clean_message_passes_through()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_always_gets_response_for_generic_message()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_blocked_command_always_gets_notice()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_encoding_detected_on_getUpdates()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_inbound_text_normalized_before_pipeline()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_owner_message_not_blocked()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_pipeline_not_called_without_text()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_prompt_injection_blocked_on_getUpdates()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_unknown_user_always_gets_pending_or_rate_limit_notice()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[A blocked slash command must always produce a protected notice.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Base64-encoded injection via getUpdates must be caught.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[BlockingPipeline]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[EncodingDetectingPipeline]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Even a generic message triggers _send_collaborator_safe_info_response…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Every collaborator message must produce a response — never a silent drop.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Fail any real urlopen fast unless a test installs its own fake. Blocked-message…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[FakePipelineResult]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Normal messages must pass through the pipeline unmodified.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Owner messages must pass even if the pipeline would block them.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pipeline that blocks any message containing injection keywords.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pipeline that detects base64-encoded injections.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Prompt injection via getUpdates must be blocked by the pipeline.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Stub the fire-and-forget owner activity mirror. The mirror runs via…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[TestNoResponseGuarantee]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Tests for TelegramAPIProxy inbound security pipeline integration. Proves that…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Unknown users must always receive either a pending notice or a rate-limit…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Updates without text (e.g. photos) should skip the pipeline.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Zero-width obfuscation should be normalized before pipeline evaluation.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[_no_owner_mirror()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[_no_real_telegram_network()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[_noop()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[_refuse()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_owner_notice()_21]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_send()_21]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_send()_22]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_send()_23]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fixture_42]] - code
- [[process_inbound()_1]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[test_telegram_proxy_inbound.py]] - code - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_telegram_proxy_inboundpy
SORT file.name ASC
```

## Connections to other communities
- 36 edges to [[_COMMUNITY__wrap_response]]
- 12 edges to [[_COMMUNITY_asyncio]]
- 8 edges to [[_COMMUNITY_dot-_make_proxy]]
- 5 edges to [[_COMMUNITY_PassthroughPipeline]]
- 3 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 2 edges to [[_COMMUNITY_RateLimiter]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_dot-_bot_is_mentioned]]
- 1 edge to [[_COMMUNITY_dot-_normalize_command_token]]
- 1 edge to [[_COMMUNITY_dot-test_stranger_within_limit_triggers_approval_workflow]]
- 1 edge to [[_COMMUNITY__make_multipart_body]]
- 1 edge to [[_COMMUNITY_dot-test_form_outbound_pipeline_block_non_owner]]
- 1 edge to [[_COMMUNITY_TestOutboundScanUnification]]
- 1 edge to [[_COMMUNITY_dot-_is_group_message]]
- 1 edge to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]
- 1 edge to [[_COMMUNITY_fake_owner_notice]]
- 1 edge to [[_COMMUNITY_telegram_proxy.py]]
- 1 edge to [[_COMMUNITY_PromptGuard]]

## Top bridge nodes
- [[test_telegram_proxy_inbound.py]] - degree 32, connects to 15 communities
- [[dot-test_unknown_user_always_gets_pending_or_rate_limit_notice()]] - degree 11, connects to 5 communities
- [[dot-test_collaborator_always_gets_response_for_generic_message()]] - degree 9, connects to 4 communities
- [[dot-test_collaborator_blocked_command_always_gets_notice()]] - degree 9, connects to 4 communities
- [[BlockingPipeline]] - degree 10, connects to 3 communities
