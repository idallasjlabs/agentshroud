---
type: community
members: 4
---

# Test Augmentation Specialist

**Members:** 4 nodes

## Members
- [[._flatten_fieldflare_schema()]] - code - gateway/proxy/llm_proxy.py
- [[._merge_object_schemas()]] - code - gateway/proxy/llm_proxy.py
- [[Rewrite a tool-parameter JSON schema into the subset Fieldflare's         Gemma]] - rationale - gateway/proxy/llm_proxy.py
- [[Union several object schemas into one (see _flatten_fieldflare_schema).]] - rationale - gateway/proxy/llm_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Test_Augmentation_Specialist
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_WebProxyConfig]]
- 1 edge to [[_COMMUNITY_OutboundInfoFilter]]

## Top bridge nodes
- [[._flatten_fieldflare_schema()]] - degree 4, connects to 2 communities
- [[._merge_object_schemas()]] - degree 3, connects to 1 community