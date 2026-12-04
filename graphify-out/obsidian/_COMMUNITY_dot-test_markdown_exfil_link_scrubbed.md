---
type: community
members: 2
---

# .test_markdown_exfil_link_scrubbed

**Members:** 2 nodes

## Members
- [[dot-test_markdown_exfil_link_scrubbed()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Outbound markdown exfil links should be stripped before delivery.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_markdown_exfil_link_scrubbed
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_TestOutboundPipelineIntegration]]
- 1 edge to [[_COMMUNITY__make_sanitizer]]
- 1 edge to [[_COMMUNITY_asyncio_7]]

## Top bridge nodes
- [[dot-test_markdown_exfil_link_scrubbed()]] - degree 4, connects to 3 communities
