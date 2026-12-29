---
type: community
members: 13
---

# check_command()

**Members:** 13 nodes

## Members
- [[Build compact egress dashboard snapshot for websocketAPI clients.]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[Validate a WebSocket token (single-use, time-limited).]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[WebSocket_3]] - code - gateway/ingest_api/routes/approval.py
- [[WebSocket_4]] - code - gateway/ingest_api/routes/dashboard.py
- [[WebSocket endpoint for real-time approval notifications      Protocol     1. Cl]] - rationale - gateway/ingest_api/routes/approval.py
- [[WebSocket for real-time activity feed]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[WebSocket stream specialized for egresssecurity dashboard updates.]] - rationale - gateway/ingest_api/routes/dashboard.py
- [[_build_egress_live_snapshot()]] - code - gateway/ingest_api/routes/dashboard.py
- [[_validate_ws_token()]] - code - gateway/ingest_api/routes/dashboard.py
- [[activity_websocket()]] - code - gateway/ingest_api/routes/dashboard.py
- [[approval_websocket()]] - code - gateway/ingest_api/routes/approval.py
- [[egress_websocket()]] - code - gateway/ingest_api/routes/dashboard.py
- [[test_build_egress_live_snapshot_enriches_pending_metrics()]] - code - gateway/tests/test_dashboard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/check_command
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_AgentShroud Phase 3 - Quick Start Guide]]
- 4 edges to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_.agentsskillsi-twSKILL]]
- 1 edge to [[_COMMUNITY_AgentShroud v0.8.0 Watchtower — Comprehensive]]
- 1 edge to [[_COMMUNITY_test_e2e.py]]

## Top bridge nodes
- [[_build_egress_live_snapshot()]] - degree 8, connects to 3 communities
- [[activity_websocket()]] - degree 6, connects to 2 communities
- [[egress_websocket()]] - degree 6, connects to 2 communities
- [[approval_websocket()]] - degree 5, connects to 2 communities
- [[_validate_ws_token()]] - degree 5, connects to 1 community