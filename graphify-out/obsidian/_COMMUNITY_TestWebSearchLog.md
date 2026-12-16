---
type: community
members: 14
---

# TestWebSearchLog

**Members:** 14 nodes

## Members
- [[dot-test_raw_web_search_json_collaborator_safe_notice()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_raw_web_search_json_owner_message()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_web_search_log_called_with_correct_params()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_web_search_no_egress_filter()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_web_search_query_truncation()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator chat raw web_search JSON produces a safe notice.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Owner chat raw web_search JSON produces 'Switch to tool-capable model' message.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Queries longer than 200 chars are truncated in the SOC log reason.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[TestWebSearchLog]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Tests for _trigger_web_search_log and raw web_search JSON outbound handling.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_trigger_web_search_log calls log_external_decision with Brave domain and query.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_trigger_web_search_log returns silently when egress_filter is None.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[log_external_decision()_2]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[log_external_decision()_3]] - code - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestWebSearchLog
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY__make_sanitizer]]
- 5 edges to [[_COMMUNITY_asyncio_11]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_test_telegram_proxy_outbound.py]]

## Top bridge nodes
- [[TestWebSearchLog]] - degree 8, connects to 2 communities
- [[dot-test_web_search_log_called_with_correct_params()]] - degree 5, connects to 2 communities
- [[dot-test_web_search_query_truncation()]] - degree 5, connects to 2 communities
- [[dot-test_raw_web_search_json_collaborator_safe_notice()]] - degree 4, connects to 2 communities
- [[dot-test_raw_web_search_json_owner_message()]] - degree 4, connects to 2 communities
