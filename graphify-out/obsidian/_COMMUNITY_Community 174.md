---
type: community
members: 40
---

# Community 174

**Members:** 40 nodes

## Members
- [[.__init__()_58]] - code - gateway/ingest_api/auth.py
- [[.check()_2]] - code - gateway/ingest_api/auth.py
- [[.test_collaborator_rate_limit_notice_falls_back_without_markdown()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_collaborator_rate_limit_notice_includes_retry_window()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_collaborator_rate_limit_notice_is_sent_for_each_limited_message()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_collaborator_rate_limit_notice_retries_next_message_when_send_fails()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_collaborator_rate_limit_resets_after_window()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_collaborator_rate_limit_retry_after_seconds_uses_window()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_collaborator_rate_limit_uses_user_id_when_chat_id_differs()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_owner_unaffected_by_collaborator_rate_limiter()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[After the rate-limit window expires, collaborator messages go through normally.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Args max_requests Maximum requests allowed in the time window window_seconds…]] - rationale - gateway/ingest_api/auth.py
- [[Check if client is within rate limit Args client_id Usually client IP address…]] - rationale - gateway/ingest_api/auth.py
- [[If notice send fails, cooldown should not suppress the next retry attempt.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Messages within the window are blocked; after the window passes they succeed.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Owner messages are never rate-limited by the collaborator limiter.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Rate-limit notice path should key retry window by user_id, not chat_id.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Rate-limit notice should retry without Markdown when parse-mode send fails.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Rate-limited collaborators should receive a deterministic retry-window notice.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[RateLimiter]] - code - gateway/ingest_api/auth.py
- [[Repeated rate-limited messages should each receive a deterministic notice.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Simple token-bucket rate limiter Limits requests per client IP to prevent…]] - rationale - gateway/ingest_api/auth.py
- [[Test rate limiter allows requests under limit]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter blocks requests over limit]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter cleans up old requests]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiter tracks clients separately]] - rationale - gateway/tests/test_auth.py
- [[Test rate limiting behavior]] - rationale - gateway/tests/test_security.py
- [[TestCollaboratorRateLimitRecovery]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_rate_notice()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_rate_notice()_1]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_rate_notice()_2]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_rl_notice()_2]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_send()_24]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_urlopen()_21]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_urlopen()_22]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[test_rate_limiter()]] - code - gateway/tests/test_security.py
- [[test_rate_limiter_allows_requests()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_blocks_excess_requests()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_separate_clients()]] - code - gateway/tests/test_auth.py
- [[test_rate_limiter_window_cleanup()]] - code - gateway/tests/test_auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_174
SORT file.name ASC
```

## Connections to other communities
- 26 edges to [[_COMMUNITY_Community 4]]
- 8 edges to [[_COMMUNITY_Community 11]]
- 8 edges to [[_COMMUNITY_Community 1]]
- 7 edges to [[_COMMUNITY_Community 45]]
- 2 edges to [[_COMMUNITY_Community 16]]
- 2 edges to [[_COMMUNITY_Community 323]]
- 2 edges to [[_COMMUNITY_Community 19]]
- 1 edge to [[_COMMUNITY_Community 13]]
- 1 edge to [[_COMMUNITY_Community 5]]
- 1 edge to [[_COMMUNITY_Community 670]]
- 1 edge to [[_COMMUNITY_Community 12]]

## Top bridge nodes
- [[RateLimiter]] - degree 25, connects to 7 communities
- [[.test_collaborator_rate_limit_resets_after_window()]] - degree 10, connects to 3 communities
- [[.test_collaborator_rate_limit_notice_includes_retry_window()]] - degree 10, connects to 3 communities
- [[.test_collaborator_rate_limit_notice_is_sent_for_each_limited_message()]] - degree 10, connects to 3 communities
- [[.test_collaborator_rate_limit_notice_retries_next_message_when_send_fails()]] - degree 10, connects to 3 communities