---
type: community
members: 2
---

# SSH Capability Architecture Document

**Members:** 2 nodes

## Members
- [[The shim must not leak onto backends that accept these fields (LM Studio).]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[test_non_fieldflare_local_route_keeps_fields()]] - code - gateway/tests/test_llm_proxy_local_parity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SSH_Capability_Architecture_Document
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_voice_gateway.py]]
- 1 edge to [[_COMMUNITY_.proxy_messages()]]

## Top bridge nodes
- [[test_non_fieldflare_local_route_keeps_fields()]] - degree 3, connects to 2 communities