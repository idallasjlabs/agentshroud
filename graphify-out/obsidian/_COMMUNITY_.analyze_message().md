---
type: community
members: 19
---

# .analyze_message()

**Members:** 19 nodes

## Members
- [[Approval Queue (SQLite)]] - concept - docs/architecture/system-architecture.md
- [[Approval Queue (gateway diagram)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[Audit Ledger (SHA-256 hash only)]] - concept - docs/diagrams/images/diagram-07-data-flow.svg
- [[Dashboard (WebSocket)]] - concept - docs/architecture/system-architecture.md
- [[Gateway ManagementControl-Plane API (v1.3.0)]] - document - docs/api/api-reference.md
- [[Kill Switch (MonitorBlockIsolate)]] - concept - docs/architecture/system-architecture.md
- [[MCP Proxy]] - concept - docs/architecture/system-architecture.md
- [[Op-Proxy (Credential Gateway)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[Proxy Layer_1]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[SSH Proxy]] - concept - docs/architecture/system-architecture.md
- [[TrustManager_5]] - concept - docker/config/hermes/SOUL.md
- [[Web Proxy]] - concept - docs/architecture/system-architecture.md
- [[gatewaywebapi.py (Web control center)]] - code - docs/api/api-reference.md
- [[http_proxy.py (HTTP CONNECT 8181, domain allowlist)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[ledger.db (90-day retention)]] - concept - docs/diagrams/images/diagram-07-data-flow.svg
- [[mcp-config.yml]] - code - docs/data/schema-documentation.md
- [[mcp_proxy.py (MCP tool call gate)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[ssh_proxy (approved hosts only)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[web_proxy.py (domain allowlist engine)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/analyze_message
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_Workflow Survey → Draft → Inject → Confirm]]
- 2 edges to [[_COMMUNITY_STPA-Sec Analysis of AgentShroud]]
- 2 edges to [[_COMMUNITY_sync-llm-settings.sh]]
- 1 edge to [[_COMMUNITY_Athena — Knowledge Distiller]]
- 1 edge to [[_COMMUNITY_Socrates — Dialogue Architect]]
- 1 edge to [[_COMMUNITY_SessionContext]]

## Top bridge nodes
- [[Audit Ledger (SHA-256 hash only)]] - degree 7, connects to 3 communities
- [[Gateway ManagementControl-Plane API (v1.3.0)]] - degree 5, connects to 3 communities
- [[TrustManager_5]] - degree 5, connects to 2 communities