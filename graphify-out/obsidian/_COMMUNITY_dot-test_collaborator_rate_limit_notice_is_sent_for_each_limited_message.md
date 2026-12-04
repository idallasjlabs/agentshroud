---
type: community
members: 9
---

# .test_collaborator_rate_limit_notice_is_sent_for_each_limited_message

**Members:** 9 nodes

## Members
- [[dot-test_collaborator_rate_limit_notice_is_sent_for_each_limited_message()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_rate_limit_notice_retries_next_message_when_send_fails()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_collaborator_rate_limit_uses_user_id_when_chat_id_differs()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[If notice send fails, cooldown should not suppress the next retry attempt.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Rate-limit notice path should key retry window by user_id, not chat_id.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Repeated rate-limited messages should each receive a deterministic notice.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_rate_notice()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_rate_notice()_1]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_rate_notice()_2]] - code - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_collaborator_rate_limit_notice_is_sent_for_each_limited_message
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_FakeRBAC]]
- 3 edges to [[_COMMUNITY_PassthroughPipeline]]
- 3 edges to [[_COMMUNITY_ForwardRequest]]
- 3 edges to [[_COMMUNITY__wrap_response]]
- 3 edges to [[_COMMUNITY_asyncio_3]]

## Top bridge nodes
- [[dot-test_collaborator_rate_limit_notice_is_sent_for_each_limited_message()]] - degree 10, connects to 5 communities
- [[dot-test_collaborator_rate_limit_notice_retries_next_message_when_send_fails()]] - degree 10, connects to 5 communities
- [[dot-test_collaborator_rate_limit_uses_user_id_when_chat_id_differs()]] - degree 9, connects to 5 communities
