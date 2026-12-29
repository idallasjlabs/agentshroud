---
type: community
members: 15
---

# .analyze_message()

**Members:** 15 nodes

## Members
- [[Blocked by default (private RFC1918 ranges)]] - image - docs/diagrams/images/diagram-05-network-topology.svg
- [[DNS Filter]] - concept - docs/architecture/system-architecture.md
- [[Egress Monitor]] - concept - docs/architecture/system-architecture.md
- [[Gateway ManagementControl-Plane API (v1.3.0)]] - document - docs/api/api-reference.md
- [[InspectionResult (data entity)]] - concept - docs/data/data-dictionary.md
- [[Op-Proxy (Credential Gateway)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[Proxy Layer_1]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[SecurityFinding (data entity)]] - concept - docs/data/data-dictionary.md
- [[URLAnalysisResult (data entity)]] - concept - docs/data/data-dictionary.md
- [[Web Proxy]] - concept - docs/architecture/system-architecture.md
- [[egress-config.yml]] - code - docs/data/schema-documentation.md
- [[gatewaywebapi.py (Web control center)]] - code - docs/api/api-reference.md
- [[http_proxy.py (HTTP CONNECT 8181, domain allowlist)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[mcp_proxy.py (MCP tool call gate)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[web_proxy.py (domain allowlist engine)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/analyze_message
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_SessionContext]]
- 1 edge to [[_COMMUNITY_STPA-Sec Analysis of AgentShroud]]
- 1 edge to [[_COMMUNITY_sync-llm-settings.sh]]
- 1 edge to [[_COMMUNITY_Workflow Survey → Draft → Inject → Confirm]]

## Top bridge nodes
- [[Gateway ManagementControl-Plane API (v1.3.0)]] - degree 5, connects to 2 communities
- [[Proxy Layer_1]] - degree 5, connects to 1 community
- [[mcp_proxy.py (MCP tool call gate)]] - degree 2, connects to 1 community