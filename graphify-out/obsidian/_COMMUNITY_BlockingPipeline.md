---
type: community
members: 25
---

# BlockingPipeline

**Members:** 25 nodes

## Members
- [[dot-test_fail_closed_replaces_caption_payload()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_form_markdown_exfil_link_scrubbed()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_form_outbound_pipeline_block_non_owner()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_form_owner_id_redaction_continues_to_pipeline_scan()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_form_unknown_tool_call_quarantined()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_json_caption_pipeline_block_replaces_caption()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_json_caption_sanitized_in_place()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_multipart_markdown_exfil_link_scrubbed()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[BlockingPipeline]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Fail-closed substitution must target the resolved text field. Regression the…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Markdown exfil links are stripped from form bodies (parity with JSON).]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Markdown exfil links are stripped from multipart captions (parity).]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Owner-ID-redacted form text must still reach the pipeline scan. Regression the…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Pipeline that blocks any message containing injection keywords.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Pipeline-blocked caption payloads must have the caption replaced.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Pipeline-blocked form payloads to non-owners must be replaced with a safe…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Pipeline-sanitized sendPhoto captions must replace the caption itself.…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Regression tests for the JSONformmultipart scan unification. Each test pins a…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[TestOutboundScanUnification]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Unknown raw tool-call JSON in form bodies is quarantined for audit. Tightening…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[process_outbound()_16]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[process_outbound()_17]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[process_outbound()_18]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[process_outbound()_19]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[process_outbound()_20]] - code - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/BlockingPipeline
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY__make_sanitizer]]
- 8 edges to [[_COMMUNITY_asyncio_7]]
- 4 edges to [[_COMMUNITY_FakeRBAC]]
- 2 edges to [[_COMMUNITY__make_multipart_body]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_TestOutboundPipelineIntegration]]
- 1 edge to [[_COMMUNITY__wrap_response]]
- 1 edge to [[_COMMUNITY_dot-test_encoding_detected_on_getUpdates]]
- 1 edge to [[_COMMUNITY_test_telegram_proxy_outbound.py]]

## Top bridge nodes
- [[BlockingPipeline]] - degree 10, connects to 4 communities
- [[dot-test_form_outbound_pipeline_block_non_owner()]] - degree 6, connects to 3 communities
- [[dot-test_multipart_markdown_exfil_link_scrubbed()]] - degree 5, connects to 3 communities
- [[TestOutboundScanUnification]] - degree 10, connects to 2 communities
- [[dot-test_json_caption_pipeline_block_replaces_caption()]] - degree 6, connects to 2 communities
