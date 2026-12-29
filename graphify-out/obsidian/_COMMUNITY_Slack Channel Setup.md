---
type: community
members: 5
---

# Slack Channel Setup

**Members:** 5 nodes

## Members
- [[.test_empty_user_id_rejected()]] - code - gateway/tests/test_session_manager.py
- [[.test_long_user_id_rejected()]] - code - gateway/tests/test_session_manager.py
- [[.test_path_traversal_rejected()_1]] - code - gateway/tests/test_session_manager.py
- [[.test_special_chars_rejected()]] - code - gateway/tests/test_session_manager.py
- [[TestInputValidation]] - code - gateway/tests/test_session_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Slack_Channel_Setup
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_DNSBlocklist]]
- 1 edge to [[_COMMUNITY_FileSandbox]]

## Top bridge nodes
- [[TestInputValidation]] - degree 7, connects to 2 communities