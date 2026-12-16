---
type: community
members: 6
---

# ._extract_owner_target_resolved

**Members:** 6 nodes

## Members
- [[dot-_extract_owner_target()]] - code - gateway/proxy/telegram_proxy.py
- [[dot-_extract_owner_target_resolved()]] - code - gateway/proxy/telegram_proxy.py
- [[dot-_resolve_pending_username_target()]] - code - gateway/proxy/telegram_proxy.py
- [[Parse owner command target as numeric id or known collaborator alias.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Resolve owner target from pending-request username aliases (e.g., approve ana).]] - rationale - gateway/proxy/telegram_proxy.py
- [[Resolve target by id, static alias, or pending username alias. Resolution…]] - rationale - gateway/proxy/telegram_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_extract_owner_target_resolved
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 2 edges to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]

## Top bridge nodes
- [[dot-_extract_owner_target()]] - degree 4, connects to 2 communities
- [[dot-_resolve_pending_username_target()]] - degree 4, connects to 2 communities
- [[dot-_extract_owner_target_resolved()]] - degree 5, connects to 1 community
