---
type: community
members: 2
---

# .agents/skills/i-icloud/scripts/calendar.js

**Members:** 2 nodes

## Members
- [[.test_raw_web_fetch_json_overlong_fqdn_does_not_queue_approval()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Domains over 253 chars should be rejected before queueing approvals.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/agents/skills/i-icloud/scripts/calendarjs
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_raw_web_fetch_json_overlong_fqdn_does_not_queue_approval()]] - degree 4, connects to 3 communities