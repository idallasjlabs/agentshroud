---
type: community
members: 30
---

# test_telegram_proxy_inbound.py

**Members:** 30 nodes

## Members
- [[dot-process_inbound()_1]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-process_inbound()_2]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-process_inbound()_3]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_clean_message_passes_through()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_encoding_detected_on_getUpdates()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_inbound_text_normalized_before_pipeline()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_owner_message_not_blocked()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_pipeline_not_called_without_text()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_prompt_injection_blocked_on_getUpdates()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Base64-encoded injection via getUpdates must be caught.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[BlockingPipeline]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[EncodingDetectingPipeline]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Fail any real urlopen fast unless a test installs its own fake. Blocked-message…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[FakePipelineResult]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Normal messages must pass through the pipeline unmodified.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Owner messages must pass even if the pipeline would block them.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pipeline that blocks any message containing injection keywords.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pipeline that detects base64-encoded injections.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Prompt injection via getUpdates must be blocked by the pipeline.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Stub the fire-and-forget owner activity mirror. The mirror runs via…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Tests for TelegramAPIProxy inbound security pipeline integration. Proves that…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Updates without text (e.g. photos) should skip the pipeline.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Zero-width obfuscation should be normalized before pipeline evaluation.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[_no_owner_mirror()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[_no_real_telegram_network()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[_noop()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[_refuse()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fixture_89]] - code
- [[process_inbound()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[test_telegram_proxy_inbound.py]] - code - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_telegram_proxy_inboundpy
SORT file.name ASC
```

## Connections to other communities
- 20 edges to [[_COMMUNITY_FakeRBAC]]
- 9 edges to [[_COMMUNITY_asyncio_3]]
- 7 edges to [[_COMMUNITY__wrap_response]]
- 5 edges to [[_COMMUNITY_dot-_make_proxy]]
- 2 edges to [[_COMMUNITY_PassthroughPipeline]]
- 2 edges to [[_COMMUNITY_RateLimiter]]
- 2 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 2 edges to [[_COMMUNITY_MiddlewareResult]]
- 1 edge to [[_COMMUNITY_dot-_bot_is_mentioned]]
- 1 edge to [[_COMMUNITY_dot-test_unknown_user_always_gets_pending_or_rate_limit_notice]]
- 1 edge to [[_COMMUNITY_dot-_is_group_message]]
- 1 edge to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY__make_multipart_body]]
- 1 edge to [[_COMMUNITY_dot-test_form_outbound_pipeline_block_non_owner]]
- 1 edge to [[_COMMUNITY_TestOutboundScanUnification]]
- 1 edge to [[_COMMUNITY_dot-test_stranger_within_limit_triggers_approval_workflow]]
- 1 edge to [[_COMMUNITY_dot-_normalize_command_token]]
- 1 edge to [[_COMMUNITY_TeamsConfig]]
- 1 edge to [[_COMMUNITY_lifespan.py]]

## Top bridge nodes
- [[test_telegram_proxy_inbound.py]] - degree 33, connects to 17 communities
- [[BlockingPipeline]] - degree 10, connects to 3 communities
- [[dot-test_clean_message_passes_through()]] - degree 7, connects to 3 communities
- [[dot-test_encoding_detected_on_getUpdates()]] - degree 7, connects to 3 communities
- [[dot-test_inbound_text_normalized_before_pipeline()]] - degree 7, connects to 3 communities
