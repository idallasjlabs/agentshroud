---
type: community
members: 2
---

# Slack Channel Setup

**Members:** 2 nodes

## Members
- [[proxy_messages applies the shim only on the Fieldflare route, before forwarding.]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[test_fieldflare_route_strips_unsupported_fields_non_streaming()]] - code - gateway/tests/test_llm_proxy_local_parity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Slack_Channel_Setup
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_voice_gateway.py]]
- 1 edge to [[_COMMUNITY_.proxy_messages()]]

## Top bridge nodes
- [[test_fieldflare_route_strips_unsupported_fields_non_streaming()]] - degree 3, connects to 2 communities