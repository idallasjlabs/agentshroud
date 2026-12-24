---
type: community
members: 54
---

# Community 28

**Members:** 54 nodes

## Members
- [[.__init__()_200]] - code - gateway/tests/test_mcp_policy.py
- [[.submit_tool_request()_3]] - code - gateway/tests/test_mcp_policy.py
- [[.wait_for_decision()_3]] - code - gateway/tests/test_mcp_policy.py
- [[A REAL EnhancedApprovalQueue + default ToolRiskConfig must NOT let the     engin]] - rationale - gateway/tests/test_mcp_policy.py
- [[A destructive tool the operator forgot to classify is still caught as     high-r]] - rationale - gateway/tests/test_mcp_policy.py
- [[A fullwidthhomoglyph tool name must not evade the denylistkeyword     heuristi]] - rationale - gateway/tests/test_mcp_policy.py
- [[A malformed default_action in YAML must not fail open — it becomes deny.]] - rationale - gateway/tests/test_mcp_policy.py
- [[A policy-permitted call passes the policy gate (inspectionpermission     layers]] - rationale - gateway/tests/test_mcp_policy.py
- [[A representative policy two allowlisted servers, one denylisted server,     a p]] - rationale - gateway/tests/test_mcp_policy.py
- [[A risk tier declared with a bare tool name applies on any allowlisted     server]] - rationale - gateway/tests/test_mcp_policy.py
- [[A server both allowed and denied is denied (deny wins).]] - rationale - gateway/tests/test_mcp_policy.py
- [[Decides allow  deny  require-approval for MCP tool calls.      Usage]] - rationale - gateway/security/mcp_policy.py
- [[End-to-end the engine wired into MCPProxy with a REAL approval queue     must n]] - rationale - gateway/tests/test_mcp_policy.py
- [[Fail-closed a high-risk tool with no approval queue wired is denied,     never]] - rationale - gateway/tests/test_mcp_policy.py
- [[Fail-closed if the queue returns requires_wait=False for a call the     engine]] - rationale - gateway/tests/test_mcp_policy.py
- [[LOW finding when owner_bypass is enabled but owner_user_id is left     blank, t]] - rationale - gateway/tests/test_mcp_policy.py
- [[MCPPolicyEngine]] - code - gateway/security/mcp_policy.py
- [[MCPPolicyEngine_1]] - code - gateway/tests/test_mcp_policy.py
- [[Minimal stand-in for EnhancedApprovalQueue.      Records submissions and returns]] - rationale - gateway/tests/test_mcp_policy.py
- [[Owner skips the approval gate for high-risk tools, but a denylisted     tool is]] - rationale - gateway/tests/test_mcp_policy.py
- [[The engine wired into MCPProxy blocks a denied call before dispatch —     the fa]] - rationale - gateway/tests/test_mcp_policy.py
- [[When an operator explicitly opts into default-allow, a non-allowlisted     serve]] - rationale - gateway/tests/test_mcp_policy.py
- [[_FakeApprovalQueue]] - code - gateway/tests/test_mcp_policy.py
- [[_base_config()_1]] - code - gateway/tests/test_mcp_policy.py
- [[engine()_1]] - code - gateway/tests/test_mcp_policy.py
- [[evaluate() records the decision for the SOC module heat-map.]] - rationale - gateway/tests/test_mcp_policy.py
- [[test_allowlisted_server_safe_tool_is_allowed()]] - code - gateway/tests/test_mcp_policy.py
- [[test_bare_tool_name_risk_tier_applies_across_servers()]] - code - gateway/tests/test_mcp_policy.py
- [[test_critical_tool_requires_approval()]] - code - gateway/tests/test_mcp_policy.py
- [[test_decision_records_soc_heatmap()]] - code - gateway/tests/test_mcp_policy.py
- [[test_default_allow_opt_in_permits_non_allowlisted_safe_tool()]] - code - gateway/tests/test_mcp_policy.py
- [[test_denied_tool_can_be_specified_bare_or_qualified()]] - code - gateway/tests/test_mcp_policy.py
- [[test_denylist_wins_over_allowlist()]] - code - gateway/tests/test_mcp_policy.py
- [[test_denylisted_server_is_denied_even_if_tool_safe()]] - code - gateway/tests/test_mcp_policy.py
- [[test_denylisted_tool_is_denied()]] - code - gateway/tests/test_mcp_policy.py
- [[test_enforce_allows_allowlisted_safe_tool()]] - code - gateway/tests/test_mcp_policy.py
- [[test_enforce_blocks_unknown_server()]] - code - gateway/tests/test_mcp_policy.py
- [[test_enforce_high_risk_denied_on_rejection()]] - code - gateway/tests/test_mcp_policy.py
- [[test_enforce_high_risk_enqueues_and_allows_on_approval()]] - code - gateway/tests/test_mcp_policy.py
- [[test_enforce_high_risk_queue_no_wait_denies_closed()]] - code - gateway/tests/test_mcp_policy.py
- [[test_enforce_high_risk_without_queue_denies_closed()]] - code - gateway/tests/test_mcp_policy.py
- [[test_enforce_real_queue_high_risk_not_downgraded_to_allow()]] - code - gateway/tests/test_mcp_policy.py
- [[test_enforce_unicode_evasion_still_denied()]] - code - gateway/tests/test_mcp_policy.py
- [[test_high_risk_tool_requires_approval()]] - code - gateway/tests/test_mcp_policy.py
- [[test_invalid_default_action_falls_back_to_deny()]] - code - gateway/tests/test_mcp_policy.py
- [[test_keyword_heuristic_auto_classifies_unlisted_destructive_tool()]] - code - gateway/tests/test_mcp_policy.py
- [[test_mcp_policy.py]] - code - gateway/tests/test_mcp_policy.py
- [[test_mcp_proxy_allows_policy_permitted_call()]] - code - gateway/tests/test_mcp_policy.py
- [[test_mcp_proxy_blocks_policy_denied_call()]] - code - gateway/tests/test_mcp_policy.py
- [[test_mcp_proxy_real_queue_high_risk_never_executes_without_approval()]] - code - gateway/tests/test_mcp_policy.py
- [[test_owner_bypass_defaults_to_rbac_owner_identity()]] - code - gateway/tests/test_mcp_policy.py
- [[test_owner_bypasses_approval_but_not_hard_deny()]] - code - gateway/tests/test_mcp_policy.py
- [[test_server_and_tool_matching_is_case_insensitive()]] - code - gateway/tests/test_mcp_policy.py
- [[test_unknown_server_is_denied_by_default()]] - code - gateway/tests/test_mcp_policy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_28
SORT file.name ASC
```

## Connections to other communities
- 21 edges to [[_COMMUNITY_Community 220]]
- 15 edges to [[_COMMUNITY_Community 1239]]
- 12 edges to [[_COMMUNITY_Community 33]]
- 7 edges to [[_COMMUNITY_Community 924]]
- 5 edges to [[_COMMUNITY_Community 278]]
- 4 edges to [[_COMMUNITY_Community 305]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 344]]

## Top bridge nodes
- [[MCPPolicyEngine]] - degree 44, connects to 6 communities
- [[test_mcp_policy.py]] - degree 44, connects to 6 communities
- [[MCPPolicyEngine_1]] - degree 39, connects to 6 communities
- [[_FakeApprovalQueue]] - degree 20, connects to 6 communities
- [[test_mcp_proxy_allows_policy_permitted_call()]] - degree 8, connects to 2 communities