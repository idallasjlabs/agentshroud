---
type: community
members: 10
---

# Community 626

**Members:** 10 nodes

## Members
- [[.test_clean_message_passes_through()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_inbound_text_normalized_before_pipeline()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_owner_message_not_blocked()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_prompt_injection_blocked_on_getUpdates()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[BlockingPipeline]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Normal messages must pass through the pipeline unmodified.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Owner messages must pass even if the pipeline would block them.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pipeline that blocks any message containing injection keywords.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Prompt injection via getUpdates must be blocked by the pipeline.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Zero-width obfuscation should be normalized before pipeline evaluation.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_626
SORT file.name ASC
```

## Connections to other communities
- 16 edges to [[_COMMUNITY_Community 4]]
- 5 edges to [[_COMMUNITY_Community 16]]
- 2 edges to [[_COMMUNITY_Community 61]]
- 1 edge to [[_COMMUNITY_Community 0]]
- 1 edge to [[_COMMUNITY_Community 81]]
- 1 edge to [[_COMMUNITY_Community 456]]
- 1 edge to [[_COMMUNITY_Community 2152]]
- 1 edge to [[_COMMUNITY_Community 50]]

## Top bridge nodes
- [[BlockingPipeline]] - degree 13, connects to 7 communities
- [[.test_prompt_injection_blocked_on_getUpdates()]] - degree 7, connects to 2 communities
- [[.test_clean_message_passes_through()]] - degree 7, connects to 2 communities
- [[.test_owner_message_not_blocked()]] - degree 7, connects to 2 communities
- [[.test_inbound_text_normalized_before_pipeline()]] - degree 7, connects to 2 communities