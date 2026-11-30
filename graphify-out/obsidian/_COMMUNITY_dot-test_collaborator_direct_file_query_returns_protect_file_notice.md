---
type: community
members: 6
---

# .test_collaborator_direct_file_query_returns_protect_file_notice

**Members:** 6 nodes

## Members
- [[dot-test_collaborator_direct_file_query_returns_protect_file_notice()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_healthcheck_with_fullwidth_chars_is_handled_locally()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Blocked file queries should return a deterministic Protect notice without…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Unicode fullwidth healthcheck command should still route to local handler.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_urlopen()_23]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[fake_urlopen()_24]] - code - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_collaborator_direct_file_query_returns_protect_file_notice
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY__wrap_response]]
- 4 edges to [[_COMMUNITY_PassthroughPipeline]]
- 2 edges to [[_COMMUNITY_asyncio]]

## Top bridge nodes
- [[dot-test_collaborator_direct_file_query_returns_protect_file_notice()]] - degree 9, connects to 3 communities
- [[dot-test_healthcheck_with_fullwidth_chars_is_handled_locally()]] - degree 9, connects to 3 communities
