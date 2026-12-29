---
type: community
members: 20
---

# GatewayEmailService

**Members:** 20 nodes

## Members
- [[.test_readonly_allowed_read_in_group()]] - code - gateway/tests/test_group_rbac.py
- [[.test_readonly_allowed_web_search_in_group()]] - code - gateway/tests/test_group_rbac.py
- [[.test_readonly_denied_email_sending_in_group()]] - code - gateway/tests/test_group_rbac.py
- [[.test_readonly_denied_external_api_calls_in_group()]] - code - gateway/tests/test_group_rbac.py
- [[.test_readonly_denied_file_deletion_in_group()]] - code - gateway/tests/test_group_rbac.py
- [[.test_readonly_denied_skill_installation_in_group()]] - code - gateway/tests/test_group_rbac.py
- [[Read-only member IS allowed read tool in group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[Read-only member IS allowed web_search (low-risk) in group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[Read-only member denied email_sending even when called from group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[Read-only member denied external_api_calls in group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[Read-only member denied file_deletion in group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[Read-only member denied skill_installation in group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[Read-only members must be denied high-risk tools in any group context.]] - rationale - gateway/tests/test_group_rbac.py
- [[TestReadOnlyMemberGroupContext]] - code - gateway/tests/test_group_rbac.py
- [[acl_config()]] - code - gateway/tests/test_group_rbac.py
- [[enforcer()]] - code - gateway/tests/test_group_rbac.py
- [[group_role_resolver()]] - code - gateway/tests/test_group_rbac.py
- [[rbac()_1]] - code - gateway/tests/test_group_rbac.py
- [[teams()_3]] - code - gateway/tests/test_group_rbac.py
- [[test_group_rbac.py]] - code - gateway/tests/test_group_rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/GatewayEmailService
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 3 edges to [[_COMMUNITY_setup-https-proxy.js]]
- 2 edges to [[_COMMUNITY_Enum]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY_TestMCPResultEndpoint]]
- 1 edge to [[_COMMUNITY_Applies to Claude Code (primary) · Gemini CLI (]]

## Top bridge nodes
- [[TestReadOnlyMemberGroupContext]] - degree 14, connects to 6 communities
- [[test_group_rbac.py]] - degree 10, connects to 3 communities
- [[teams()_3]] - degree 2, connects to 1 community
- [[rbac()_1]] - degree 2, connects to 1 community
- [[group_role_resolver()]] - degree 2, connects to 1 community