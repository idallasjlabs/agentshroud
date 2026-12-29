---
type: community
members: 2
---

# Gateway observability (GET /status, GET /ledger,

**Members:** 2 nodes

## Members
- [[.test_collaborator_help_uses_local_notice()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Collaborator help should be handled locally with safe scoped commands.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Gateway_observability_GET_/status_GET_/ledger
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_MemoryIntegrityMonitor]]

## Top bridge nodes
- [[.test_collaborator_help_uses_local_notice()]] - degree 7, connects to 2 communities