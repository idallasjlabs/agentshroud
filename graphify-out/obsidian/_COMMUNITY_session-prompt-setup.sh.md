---
type: community
members: 8
---

# session-prompt-setup.sh

**Members:** 8 nodes

## Members
- [[.test_empty()]] - code - gateway/tests/test_multi_host_test.py
- [[.test_keeps_last_n_lines()]] - code - gateway/tests/test_multi_host_test.py
- [[.test_only_newlines()]] - code - gateway/tests/test_multi_host_test.py
- [[.test_shorter_than_n()]] - code - gateway/tests/test_multi_host_test.py
- [[.test_strips_trailing_newline()_1]] - code - gateway/tests/test_multi_host_test.py
- [[Return the last ``lines`` non-trailing-empty lines of ``text``.]] - rationale - gateway/tools/multi_host_test.py
- [[TestTail]] - code - gateway/tests/test_multi_host_test.py
- [[tail()_1]] - code - gateway/tools/multi_host_test.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/session-prompt-setupsh
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_Implement gateway-level outbound information fil]]

## Top bridge nodes
- [[TestTail]] - degree 9, connects to 1 community
- [[tail()_1]] - degree 8, connects to 1 community