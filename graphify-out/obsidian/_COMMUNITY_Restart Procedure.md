---
type: community
members: 8
---

# Restart Procedure

**Members:** 8 nodes

## Members
- [[.test_allowed_agent()]] - code - gateway/tests/test_mcp_permissions.py
- [[.test_denied_agent()]] - code - gateway/tests/test_mcp_permissions.py
- [[.test_disabled_server()]] - code - gateway/tests/test_mcp_permissions.py
- [[.test_not_in_allowlist()]] - code - gateway/tests/test_mcp_permissions.py
- [[.test_trust_sufficient_for_server()]] - code - gateway/tests/test_mcp_permissions.py
- [[.test_trust_too_low_for_server()]] - code - gateway/tests/test_mcp_permissions.py
- [[.test_unknown_server_default_allow()]] - code - gateway/tests/test_mcp_permissions.py
- [[TestServerAccess]] - code - gateway/tests/test_mcp_permissions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Restart_Procedure
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_Path]]
- 1 edge to [[_COMMUNITY_test_soc_bots.py]]

## Top bridge nodes
- [[TestServerAccess]] - degree 13, connects to 2 communities