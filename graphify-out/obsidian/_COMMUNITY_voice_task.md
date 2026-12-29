---
type: community
members: 18
---

# voice_task

**Members:** 18 nodes

## Members
- [[.process_inbound()_7]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.process_inbound()_8]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.process_inbound()_9]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_clean_message_passes_through()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_encoding_detected_on_getUpdates()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_inbound_text_normalized_before_pipeline()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_owner_message_not_blocked()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_prompt_injection_blocked_on_getUpdates()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Base64-encoded injection via getUpdates must be caught.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[BlockingPipeline]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[EncodingDetectingPipeline]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[FakePipelineResult_1]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Normal messages must pass through the pipeline unmodified.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Owner messages must pass even if the pipeline would block them.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pipeline that blocks any message containing injection keywords.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pipeline that detects base64-encoded injections.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Prompt injection via getUpdates must be blocked by the pipeline.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Zero-width obfuscation should be normalized before pipeline evaluation.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/voice_task
SORT file.name ASC
```

## Connections to other communities
- 21 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 8 edges to [[_COMMUNITY_MemoryIntegrityMonitor]]
- 3 edges to [[_COMMUNITY_test_dashboard.py]]
- 3 edges to [[_COMMUNITY_Canvas Skill]]
- 3 edges to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_graphify Skill]]
- 1 edge to [[_COMMUNITY_Community 2152]]
- 1 edge to [[_COMMUNITY_asyncio]]

## Top bridge nodes
- [[BlockingPipeline]] - degree 13, connects to 7 communities
- [[FakePipelineResult_1]] - degree 7, connects to 4 communities
- [[EncodingDetectingPipeline]] - degree 7, connects to 4 communities
- [[.test_prompt_injection_blocked_on_getUpdates()]] - degree 7, connects to 2 communities
- [[.test_encoding_detected_on_getUpdates()]] - degree 7, connects to 2 communities