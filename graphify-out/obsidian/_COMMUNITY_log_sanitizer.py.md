---
type: community
members: 2
---

# log_sanitizer.py

**Members:** 2 nodes

## Members
- [[Full round-trip each model ref is normalized and dispatched to the correct back]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[test_model_ref_round_trip()]] - code - gateway/tests/test_llm_proxy_local_parity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/log_sanitizerpy
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_voice_gateway.py]]
- 1 edge to [[_COMMUNITY_.proxy_messages()]]

## Top bridge nodes
- [[test_model_ref_round_trip()]] - degree 3, connects to 2 communities