---
type: community
members: 2
---

# .is_high_risk_tool

**Members:** 2 nodes

## Members
- [[dot-is_high_risk_tool()]] - code - gateway/security/group_rbac.py
- [[Return True if the tool is classified as high-risk. High-risk tools require…]] - rationale - gateway/security/group_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/is_high_risk_tool
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]

## Top bridge nodes
- [[dot-is_high_risk_tool()]] - degree 2, connects to 1 community
