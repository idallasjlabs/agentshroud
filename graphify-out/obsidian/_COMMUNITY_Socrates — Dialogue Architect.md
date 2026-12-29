---
type: community
members: 7
---

# Socrates — Dialogue Architect

**Members:** 7 nodes

## Members
- [[Blocked by default (private RFC1918 ranges)]] - image - docs/diagrams/images/diagram-05-network-topology.svg
- [[DNS Filter]] - concept - docs/architecture/system-architecture.md
- [[Egress Monitor]] - concept - docs/architecture/system-architecture.md
- [[InspectionResult (data entity)]] - concept - docs/data/data-dictionary.md
- [[SecurityFinding (data entity)]] - concept - docs/data/data-dictionary.md
- [[URLAnalysisResult (data entity)]] - concept - docs/data/data-dictionary.md
- [[egress-config.yml]] - code - docs/data/schema-documentation.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Socrates__Dialogue_Architect
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_.analyze_message()]]

## Top bridge nodes
- [[Egress Monitor]] - degree 2, connects to 1 community