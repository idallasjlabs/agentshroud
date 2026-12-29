---
type: community
members: 4
---

# egress_monitor.py

**Members:** 4 nodes

## Members
- [[Detection Locations]] - document - docs/security/security-architecture.md
- [[Detection Patterns]] - document - docs/security/security-architecture.md
- [[Effectiveness Metrics]] - document - docs/security/security-architecture.md
- [[PII Detection System]] - document - docs/security/security-architecture.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/egress_monitorpy
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_Skill MCP AWS Profile Configuration (MCPM-AWS-P]]

## Top bridge nodes
- [[PII Detection System]] - degree 4, connects to 1 community