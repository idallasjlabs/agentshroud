---
type: community
members: 2
---

# Approval queue (notify Isaiah via Telegram, wait

**Members:** 2 nodes

## Members
- [[.test_healthcheck_sessions_spawn_json_is_rewritten()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck tool-call JSON should be rewritten to friendly status text.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Approval_queue_notify_Isaiah_via_Telegram_wait
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_healthcheck_sessions_spawn_json_is_rewritten()]] - degree 4, connects to 3 communities