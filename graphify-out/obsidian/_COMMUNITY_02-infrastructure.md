---
type: community
members: 12
---

# 02-infrastructure.md

**Members:** 12 nodes

## Members
- [[.test_few_repetitions_allowed()]] - code - gateway/tests/test_context_guard.py
- [[.test_normal_message_allowed()]] - code - gateway/tests/test_context_guard.py
- [[.test_normal_sized_message_allowed()]] - code - gateway/tests/test_context_guard.py
- [[.test_oversized_message_blocked()]] - code - gateway/tests/test_context_guard.py
- [[.test_repeated_pattern_flagged()]] - code - gateway/tests/test_context_guard.py
- [[.test_short_repetitions_allowed()]] - code - gateway/tests/test_context_guard.py
- [[Check if message should be allowed, with detailed findings.      Args         t]] - rationale - gateway/security/context_guard.py
- [[Get the global context guard instance.]] - rationale - gateway/security/context_guard.py
- [[TestCheckMessage]] - code - gateway/tests/test_context_guard.py
- [[check_message()]] - code - gateway/security/context_guard.py
- [[context_guard.py]] - code - gateway/security/context_guard.py
- [[get_context_guard()]] - code - gateway/security/context_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/02-infrastructuremd
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_main()]]
- 3 edges to [[_COMMUNITY_api.py]]
- 3 edges to [[_COMMUNITY_test_forward_stream.py]]

## Top bridge nodes
- [[context_guard.py]] - degree 6, connects to 3 communities
- [[TestCheckMessage]] - degree 9, connects to 2 communities
- [[check_message()]] - degree 10, connects to 1 community
- [[get_context_guard()]] - degree 4, connects to 1 community