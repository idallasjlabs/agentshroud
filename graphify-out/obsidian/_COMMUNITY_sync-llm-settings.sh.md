---
type: community
members: 10
---

# sync-llm-settings.sh

**Members:** 10 nodes

## Members
- [[11 Cron Jobs]] - document - docs/architecture/agentic-os.md
- [[11. Automated Operations]] - document - docs/architecture/agentic-os.md
- [[Approval Queue (human-in-the-loop)]] - concept - docs/architecture/agentic-os.md
- [[Compliance Alignment (9 standards)]] - concept - docs/architecture/agentic-os.md
- [[SOC Dashboard]] - document - docs/architecture/agentic-os.md
- [[Security Modules (30+, gateway diagram)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[SecurityPipeline (75 modules, 7 layers)]] - concept - docs/architecture/agentic-os.md
- [[gatewaysocrouter.py (SOC Shared Command Layer)]] - code - docs/api/api-reference.md
- [[prompt_guard (prompt injection)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[trust_manager (trust levels)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/sync-llm-settingssh
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_AgentShroud v0.9.0]]
- 1 edge to [[_COMMUNITY_.analyze_message()]]
- 1 edge to [[_COMMUNITY_SessionContext]]

## Top bridge nodes
- [[11. Automated Operations]] - degree 3, connects to 1 community
- [[gatewaysocrouter.py (SOC Shared Command Layer)]] - degree 2, connects to 1 community
- [[trust_manager (trust levels)]] - degree 2, connects to 1 community