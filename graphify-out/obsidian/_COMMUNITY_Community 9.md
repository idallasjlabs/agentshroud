---
type: community
members: 71
---

# Community 9

**Members:** 71 nodes

## Members
- [[.__init__()_136]] - code - gateway/security/tool_acl.py
- [[._can_use_tool_impl()]] - code - gateway/security/tool_acl.py
- [[._get_group_tool_allowlist()]] - code - gateway/security/tool_acl.py
- [[._get_role()]] - code - gateway/security/tool_acl.py
- [[.can_use_tool()]] - code - gateway/security/tool_acl.py
- [[.can_use_tool_from_origin()]] - code - gateway/security/tool_acl.py
- [[.can_use_tool_in_group_context()]] - code - gateway/security/tool_acl.py
- [[.check_tool_rate_limit()]] - code - gateway/security/tool_acl.py
- [[.effective_admin()]] - code - gateway/security/tool_acl.py
- [[.effective_collaborator_allowed()]] - code - gateway/security/tool_acl.py
- [[.effective_private()]] - code - gateway/security/tool_acl.py
- [[.enforcer()]] - code - gateway/tests/test_tool_acl.py
- [[.get_allowed_tools()]] - code - gateway/security/tool_acl.py
- [[.get_denial_counts()]] - code - gateway/security/tool_acl.py
- [[.get_denied_tools()]] - code - gateway/security/tool_acl.py
- [[.test_admin_blocked_from_private_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_admin_can_use_admin_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_admin_can_use_collaborator_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_admin_denied_terminal_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_admin_denied_tools_contains_private()]] - code - gateway/tests/test_tool_acl.py
- [[.test_collaborator_allowed_tools_does_not_include_private()]] - code - gateway/tests/test_tool_acl.py
- [[.test_collaborator_blocked_from_admin_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_collaborator_blocked_from_private_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_collaborator_can_use_allowed_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_collaborator_can_use_unknown_tool_when_not_denied()]] - code - gateway/tests/test_tool_acl.py
- [[.test_collaborator_denied_terminal_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_collaborator_denied_tools_includes_admin_and_private()]] - code - gateway/tests/test_tool_acl.py
- [[.test_collaborator_denied_unknown_by_default()]] - code - gateway/tests/test_tool_acl.py
- [[.test_enforcer_without_trust_manager_unchanged()]] - code - gateway/tests/test_progressive_trust_integration.py
- [[.test_no_rbac_allows_read()]] - code - gateway/tests/test_tool_acl.py
- [[.test_no_rbac_defaults_to_viewer()]] - code - gateway/tests/test_tool_acl.py
- [[.test_owner_allowed_terminal_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_owner_can_use_admin_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_owner_can_use_any_unknown_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_owner_can_use_private_tool()]] - code - gateway/tests/test_tool_acl.py
- [[.test_owner_denied_tools_is_empty()]] - code - gateway/tests/test_tool_acl.py
- [[.test_per_minute_limit_exceeded_blocks()]] - code - gateway/tests/test_tool_acl.py
- [[.test_per_user_isolation()]] - code - gateway/tests/test_tool_acl.py
- [[.test_private_tool_still_blocked_even_when_deny_unknown_false()]] - code - gateway/tests/test_tool_acl.py
- [[.test_terminal_in_private_tools()]] - code - gateway/tests/test_tool_acl.py
- [[.test_terminal_tool_in_private_tools()]] - code - gateway/tests/test_tool_acl.py
- [[.test_terminal_tool_not_in_collab_allowed()]] - code - gateway/tests/test_tool_acl.py
- [[.test_under_threshold_passes()]] - code - gateway/tests/test_tool_acl.py
- [[.test_unlisted_tool_always_passes()]] - code - gateway/tests/test_tool_acl.py
- [[.test_viewer_denied_terminal_tool()]] - code - gateway/tests/test_tool_acl.py
- [[Authorize a tool call, refusing owner elevation over an unverified origin.]] - rationale - gateway/security/tool_acl.py
- [[Calls within limits should pass.]] - rationale - gateway/tests/test_tool_acl.py
- [[Check whether user_id may invoke the named tool.          Returns             (]] - rationale - gateway/security/tool_acl.py
- [[Check whether user_id may invoke tool_name when acting inside a group workspace.]] - rationale - gateway/security/tool_acl.py
- [[Collect additional tools granted to the user via their group memberships.]] - rationale - gateway/security/tool_acl.py
- [[Enforces tool-level access control based on user role and group membership.]] - rationale - gateway/security/tool_acl.py
- [[Exceeding per-minute limit should return False.]] - rationale - gateway/tests/test_tool_acl.py
- [[Policy configuration for tool ACL enforcement.      Loaded from agentshroud.yaml]] - rationale - gateway/security/tool_acl.py
- [[Public entry — records the decision for the SOC heat-map (SCRUM-80),         the_1]] - rationale - gateway/security/tool_acl.py
- [[Rate limits are tracked independently per user.]] - rationale - gateway/tests/test_tool_acl.py
- [[Return True if the user is within rate limits for the given tool.          Side-]] - rationale - gateway/security/tool_acl.py
- [[Return per-user tool denial counts since last restart (V9-2 SOC correlation).]] - rationale - gateway/security/tool_acl.py
- [[Return the list of tools the user is allowed to use (union of all sets).]] - rationale - gateway/security/tool_acl.py
- [[Return tools explicitly denied for this user.]] - rationale - gateway/security/tool_acl.py
- [[TestAdminAccess]] - code - gateway/tests/test_tool_acl.py
- [[TestCVE2026_9367TerminalToolDenied]] - code - gateway/tests/test_tool_acl.py
- [[TestCollaboratorAccess]] - code - gateway/tests/test_tool_acl.py
- [[TestDenyUnknownFalse]] - code - gateway/tests/test_tool_acl.py
- [[TestNoRBACConfig]] - code - gateway/tests/test_tool_acl.py
- [[TestOwnerAccess]] - code - gateway/tests/test_tool_acl.py
- [[TestToolRateLimiting]] - code - gateway/tests/test_tool_acl.py
- [[ToolACLConfig]] - code - gateway/security/tool_acl.py
- [[ToolACLEnforcer]] - code - gateway/security/tool_acl.py
- [[Tools not in the rate-limit map should always pass.]] - rationale - gateway/tests/test_tool_acl.py
- [[enforcer()_3]] - code - gateway/tests/test_tool_acl.py
- [[terminal_tool must be in PRIVATE_TOOLS and blocked for non-owner principals.]] - rationale - gateway/tests/test_tool_acl.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_9
SORT file.name ASC
```

## Connections to other communities
- 33 edges to [[_COMMUNITY_Community 71]]
- 19 edges to [[_COMMUNITY_Community 6]]
- 14 edges to [[_COMMUNITY_Community 662]]
- 9 edges to [[_COMMUNITY_Community 278]]
- 7 edges to [[_COMMUNITY_Community 12]]
- 5 edges to [[_COMMUNITY_Community 252]]
- 2 edges to [[_COMMUNITY_Community 848]]
- 2 edges to [[_COMMUNITY_Community 2016]]
- 2 edges to [[_COMMUNITY_Community 1685]]
- 2 edges to [[_COMMUNITY_Community 1532]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 344]]
- 1 edge to [[_COMMUNITY_Community 5]]

## Top bridge nodes
- [[ToolACLEnforcer]] - degree 71, connects to 12 communities
- [[ToolACLConfig]] - degree 37, connects to 7 communities
- [[TestCVE2026_9367TerminalToolDenied]] - degree 14, connects to 3 communities
- [[TestCollaboratorAccess]] - degree 12, connects to 3 communities
- [[TestToolRateLimiting]] - degree 11, connects to 3 communities