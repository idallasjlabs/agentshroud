---
type: community
members: 5
---

# Pre-Deployment Checklist

**Members:** 5 nodes

## Members
- [[1. Ingress Controller]] - document - docs/security/security-architecture.md
- [[2. DDoS Protection]] - document - docs/security/security-architecture.md
- [[3. Web Application Firewall (WAF)]] - document - docs/security/security-architecture.md
- [[4. Geo-Blocking]] - document - docs/security/security-architecture.md
- [[Layer 1 Perimeter Security (4 Modules)]] - document - docs/security/security-architecture.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Pre-Deployment_Checklist
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_mcp_inspector.py]]

## Top bridge nodes
- [[Layer 1 Perimeter Security (4 Modules)]] - degree 5, connects to 1 community