---
type: community
members: 4
---

# TestConversationHistory

**Members:** 4 nodes

## Members
- [[dot-test_add_message()]] - code - gateway/tests/test_session_manager.py
- [[dot-test_conversation_history_limit()]] - code - gateway/tests/test_session_manager.py
- [[History should be capped at 1000 messages.]] - rationale - gateway/tests/test_session_manager.py
- [[TestConversationHistory]] - code - gateway/tests/test_session_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestConversationHistory
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_session_manager.py]]

## Top bridge nodes
- [[TestConversationHistory]] - degree 3, connects to 1 community
