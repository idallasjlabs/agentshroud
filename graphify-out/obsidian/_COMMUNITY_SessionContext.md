---
type: community
members: 15
---

# SessionContext

**Members:** 15 nodes

## Members
- [[ADR-008 Progressive Trust Level System]] - concept - docs/architecture/adr/ADR-008-progressive-trust-levels.md
- [[Approval DB (SQLiteaiosqlite)]] - image - docs/diagrams/images/diagram-02-c4-container.svg
- [[Approval Queue (SQLite)]] - concept - docs/architecture/system-architecture.md
- [[Approval Queue (gateway diagram)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[ApprovalRequest (data entity)]] - concept - docs/data/data-dictionary.md
- [[Dashboard (WebSocket)]] - concept - docs/architecture/system-architecture.md
- [[Kill Switch (MonitorBlockIsolate)]] - concept - docs/architecture/system-architecture.md
- [[MCP Proxy]] - concept - docs/architecture/system-architecture.md
- [[RateLimitBucket (data entity)]] - concept - docs/data/data-dictionary.md
- [[TrustLevel (data entity)]] - concept - docs/data/data-dictionary.md
- [[TrustManager_5]] - concept - docker/config/hermes/SOUL.md
- [[agent_trust SQLite table]] - code - docs/data/schema-documentation.md
- [[agentshroud.yaml (main config schema)]] - code - docs/data/schema-documentation.md
- [[approval_requests SQLite table]] - code - docs/data/schema-documentation.md
- [[mcp-config.yml]] - code - docs/data/schema-documentation.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SessionContext
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_.analyze_message()]]
- 1 edge to [[_COMMUNITY_STPA-Sec Analysis of AgentShroud]]
- 1 edge to [[_COMMUNITY_sync-llm-settings.sh]]
- 1 edge to [[_COMMUNITY_Required ≥ 4.5 for text, ≥ 3.0 for UI elements]]

## Top bridge nodes
- [[TrustManager_5]] - degree 5, connects to 2 communities
- [[MCP Proxy]] - degree 3, connects to 1 community
- [[Approval DB (SQLiteaiosqlite)]] - degree 2, connects to 1 community