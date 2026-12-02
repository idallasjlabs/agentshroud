---
source_file: "gateway/security/tool_acl.py"
type: "code"
community: "Community 58"
location: "L206"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_58
---

# ToolACLEnforcer

## Connections
- [[.__init__()_184]] - `method` [EXTRACTED]
- [[._can_use_tool_impl()]] - `method` [EXTRACTED]
- [[._get_group_tool_allowlist()]] - `method` [EXTRACTED]
- [[._get_role()]] - `method` [EXTRACTED]
- [[.can_use_tool()_1]] - `method` [EXTRACTED]
- [[.can_use_tool_from_origin()]] - `method` [EXTRACTED]
- [[.can_use_tool_in_group_context()]] - `method` [EXTRACTED]
- [[.check_tool_rate_limit()]] - `method` [EXTRACTED]
- [[.enforcer()]] - `calls` [EXTRACTED]
- [[.get_allowed_tools()]] - `method` [EXTRACTED]
- [[.get_denial_counts()]] - `method` [EXTRACTED]
- [[.get_denied_tools()]] - `method` [EXTRACTED]
- [[.test_collaborator_can_use_unknown_tool_when_not_denied()]] - `calls` [EXTRACTED]
- [[.test_enforce_mode_blocks()]] - `calls` [EXTRACTED]
- [[.test_enforcer_without_trust_manager_unchanged()]] - `calls` [EXTRACTED]
- [[.test_group_allowlist_grants_extra_tool()]] - `calls` [EXTRACTED]
- [[.test_monitor_mode_logs_but_does_not_block_via_trust_gate()]] - `calls` [EXTRACTED]
- [[.test_monitor_mode_still_allows_permitted_tools()]] - `calls` [EXTRACTED]
- [[.test_no_rbac_allows_read()]] - `calls` [EXTRACTED]
- [[.test_no_rbac_defaults_to_viewer()]] - `calls` [EXTRACTED]
- [[.test_private_tool_still_blocked_even_when_deny_unknown_false()]] - `calls` [EXTRACTED]
- [[.test_project_allowed_tools_grant_access()]] - `calls` [EXTRACTED]
- [[.test_tool_acl_can_use_tool_records()]] - `calls` [EXTRACTED]
- [[.test_trust_deny_wins_over_acl()]] - `calls` [EXTRACTED]
- [[.test_unknown_tool_falls_through_to_acl()]] - `calls` [EXTRACTED]
- [[Enforces tool-level access control based on user role and group membership.…]] - `rationale_for` [EXTRACTED]
- [[GroupRole]] - `uses` [INFERRED]
- [[Role]] - `uses` [INFERRED]
- [[TestDenyUnknownFalse]] - `uses` [INFERRED]
- [[TestEnforcementMode]] - `uses` [INFERRED]
- [[TestEnforcementWiring]] - `uses` [INFERRED]
- [[TestGroupToolAllowlist]] - `uses` [INFERRED]
- [[TestNoRBACConfig]] - `uses` [INFERRED]
- [[TestToolACLComposition]] - `uses` [INFERRED]
- [[TestToolRateLimiting]] - `uses` [INFERRED]
- [[enforcer()_1]] - `uses` [INFERRED]
- [[enforcer()_3]] - `uses` [INFERRED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[test_group_rbac.py]] - `imports` [EXTRACTED]
- [[test_module_stats.py]] - `imports` [EXTRACTED]
- [[test_progressive_trust_integration.py]] - `imports` [EXTRACTED]
- [[test_tool_acl.py]] - `imports` [EXTRACTED]
- [[tool_acl.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_58