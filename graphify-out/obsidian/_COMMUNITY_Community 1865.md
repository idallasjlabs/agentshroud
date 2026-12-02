---
type: community
members: 4
---

# Community 1865

**Members:** 4 nodes

## Members
- [[.record_private_data_redaction()]] - code - gateway/proxy/mcp_permissions.py
- [[Audit signal when admin-private data is redacted from tool results.]] - rationale - gateway/proxy/mcp_permissions.py
- [[PrivateRedactionEvent]] - code - gateway/proxy/mcp_permissions.py
- [[Record admin-private data redaction event for compliance audit.]] - rationale - gateway/proxy/mcp_permissions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1865
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_Community 21]]

## Top bridge nodes
- [[PrivateRedactionEvent]] - degree 3, connects to 1 community
- [[.record_private_data_redaction()]] - degree 3, connects to 1 community