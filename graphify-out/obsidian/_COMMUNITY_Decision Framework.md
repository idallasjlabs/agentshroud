---
type: community
members: 7
---

# Decision Framework

**Members:** 7 nodes

## Members
- [[Regression don't break the existing v1messages path.]] - rationale - gateway/tests/test_chat_completions_alias.py
- [[client()_3]] - code - gateway/tests/test_chat_completions_alias.py
- [[test_chat_completions_alias.py]] - code - gateway/tests/test_chat_completions_alias.py
- [[test_chat_completions_alias_passes_correct_path_to_proxy()]] - code - gateway/tests/test_chat_completions_alias.py
- [[test_chat_completions_alias_routes_to_v1_path()]] - code - gateway/tests/test_chat_completions_alias.py
- [[test_get_chat_completions_alias_also_routes()]] - code - gateway/tests/test_chat_completions_alias.py
- [[test_root_v1_messages_still_works_unchanged()]] - code - gateway/tests/test_chat_completions_alias.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Decision_Framework
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_.agentsskillsi-crSKILL]]

## Top bridge nodes
- [[client()_3]] - degree 2, connects to 1 community