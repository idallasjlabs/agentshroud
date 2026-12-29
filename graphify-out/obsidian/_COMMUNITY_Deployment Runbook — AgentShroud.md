---
type: community
members: 2
---

# Deployment Runbook — AgentShroud

**Members:** 2 nodes

## Members
- [[.is_high_risk_tool()]] - code - gateway/security/group_rbac.py
- [[Return True if the tool is classified as high-risk.          High-risk tools req]] - rationale - gateway/security/group_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Deployment_Runbook__AgentShroud
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_setup-https-proxy.js]]

## Top bridge nodes
- [[.is_high_risk_tool()]] - degree 2, connects to 1 community