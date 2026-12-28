---
type: community
members: 4
---

# Community 2048

**Members:** 4 nodes

## Members
- [[.test_second_message_after_window_sends_again()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_two_messages_within_window_send_only_one_mirror()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[TestOwnerMirrorCoalescing]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[_mirror_to_owner_if_collaborator must coalesce within the window.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_2048
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_Community 19]]
- 2 edges to [[_COMMUNITY_Community 50]]
- 2 edges to [[_COMMUNITY_Community 51]]
- 1 edge to [[_COMMUNITY_Community 81]]
- 1 edge to [[_COMMUNITY_Community 97]]

## Top bridge nodes
- [[TestOwnerMirrorCoalescing]] - degree 8, connects to 3 communities
- [[.test_two_messages_within_window_send_only_one_mirror()]] - degree 3, connects to 2 communities
- [[.test_second_message_after_window_sends_again()]] - degree 3, connects to 2 communities