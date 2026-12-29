---
type: community
members: 2
---

# Plan: Proxying HexStrike AI MCP Agents via Agent

**Members:** 2 nodes

## Members
- [[.test_raw_web_fetch_json_queues_egress_approval_when_available()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Raw web_fetch JSON should queue interactive egress approval for the destination.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Plan_Proxying_HexStrike_AI_MCP_Agents_via_Agent
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_raw_web_fetch_json_queues_egress_approval_when_available()]] - degree 4, connects to 3 communities