---
type: community
members: 20
---

# .agents/skills/i-tw/SKILL.md

**Members:** 20 nodes

## Members
- [[A single gateway event]] - rationale - gateway/ingest_api/event_bus.py
- [[ApprovalDecision_1]] - code - gateway/ingest_api/routes/approval.py
- [[ApprovalRequest_4]] - code - gateway/ingest_api/routes/approval.py
- [[Approve or reject a pending action      Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Auth dependency that uses the app state config.]] - rationale - gateway/ingest_api/routes/approval.py
- [[AuthRequired_1]] - code - gateway/ingest_api/routes/approval.py
- [[GatewayEvent]] - code - gateway/ingest_api/event_bus.py
- [[List all pending approval requests      Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Request_3]] - code - gateway/ingest_api/routes/approval.py
- [[Submit an action for human approval      Called by agents when attempting sensit]] - rationale - gateway/ingest_api/routes/approval.py
- [[WebSocket_3]] - code - gateway/ingest_api/routes/approval.py
- [[WebSocket endpoint for real-time approval notifications      Protocol     1. Cl]] - rationale - gateway/ingest_api/routes/approval.py
- [[approval.py]] - code - gateway/ingest_api/routes/approval.py
- [[approval_websocket()]] - code - gateway/ingest_api/routes/approval.py
- [[auth_dep()_1]] - code - gateway/ingest_api/routes/approval.py
- [[decide_approval()]] - code - gateway/ingest_api/routes/approval.py
- [[event_bus.py]] - code - gateway/ingest_api/event_bus.py
- [[list_pending_approvals()]] - code - gateway/ingest_api/routes/approval.py
- [[submit_approval_request()]] - code - gateway/ingest_api/routes/approval.py
- [[websocket.py]] - code - gateway/soc/websocket.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/agents/skills/i-tw/SKILLmd
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_TrustManager]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_Any]]
- 2 edges to [[_COMMUNITY_test_e2e.py]]
- 2 edges to [[_COMMUNITY_test_agent_cve_registry.py]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY__make_proxy()]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_AgentRegistry]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[event_bus.py]] - degree 8, connects to 5 communities
- [[websocket.py]] - degree 6, connects to 4 communities
- [[approval.py]] - degree 8, connects to 2 communities
- [[GatewayEvent]] - degree 5, connects to 2 communities
- [[auth_dep()_1]] - degree 5, connects to 2 communities