---
source_file: "gateway/security/mcp_policy.py"
type: "code"
community: "MCPPolicyEngine"
location: "L241"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/MCPPolicyEngine
---

# MCPPolicyEngine

## Connections
- [[dot-__init__()_120]] - `method` [EXTRACTED]
- [[dot-_decide()_1]] - `method` [EXTRACTED]
- [[dot-_tier_for()_1]] - `method` [EXTRACTED]
- [[dot-enforce()_1]] - `method` [EXTRACTED]
- [[dot-evaluate()_1]] - `method` [EXTRACTED]
- [[dot-test_engine_allows_known_server_under_default()]] - `calls` [EXTRACTED]
- [[dot-test_engine_denies_unknown_server_under_default()]] - `calls` [EXTRACTED]
- [[dot-test_engine_requires_approval_for_destructive_tool_on_known_server()]] - `calls` [EXTRACTED]
- [[dot-test_no_mcp_section_still_deny_by_default()]] - `calls` [EXTRACTED]
- [[Decides allow  deny  require-approval for MCP tool calls. Usage engine =…]] - `rationale_for` [EXTRACTED]
- [[TestDefaultMcpPolicyIsFailClosed]] - `uses` [INFERRED]
- [[TestDefaultPolicyNoMcpServers]] - `uses` [INFERRED]
- [[engine()_1]] - `uses` [INFERRED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[mcp_policy.py]] - `contains` [EXTRACTED]
- [[test_allowlisted_server_safe_tool_is_allowed()]] - `uses` [INFERRED]
- [[test_bare_tool_name_risk_tier_applies_across_servers()]] - `calls` [EXTRACTED]
- [[test_critical_tool_requires_approval()]] - `uses` [INFERRED]
- [[test_decision_records_soc_heatmap()]] - `calls` [EXTRACTED]
- [[test_default_allow_opt_in_permits_non_allowlisted_safe_tool()]] - `calls` [EXTRACTED]
- [[test_default_deny_posture_when_no_config()]] - `calls` [EXTRACTED]
- [[test_denied_tool_can_be_specified_bare_or_qualified()]] - `calls` [EXTRACTED]
- [[test_denylist_wins_over_allowlist()]] - `calls` [EXTRACTED]
- [[test_denylisted_server_is_denied_even_if_tool_safe()]] - `uses` [INFERRED]
- [[test_denylisted_tool_is_denied()]] - `uses` [INFERRED]
- [[test_enforce_allows_allowlisted_safe_tool()]] - `calls` [EXTRACTED]
- [[test_enforce_blocks_unknown_server()]] - `calls` [EXTRACTED]
- [[test_enforce_high_risk_denied_on_rejection()]] - `calls` [EXTRACTED]
- [[test_enforce_high_risk_enqueues_and_allows_on_approval()]] - `calls` [EXTRACTED]
- [[test_enforce_high_risk_queue_no_wait_denies_closed()]] - `calls` [EXTRACTED]
- [[test_enforce_high_risk_without_queue_denies_closed()]] - `calls` [EXTRACTED]
- [[test_enforce_real_queue_high_risk_not_downgraded_to_allow()]] - `calls` [EXTRACTED]
- [[test_enforce_unicode_evasion_still_denied()]] - `calls` [EXTRACTED]
- [[test_high_risk_tool_requires_approval()]] - `uses` [INFERRED]
- [[test_invalid_default_action_falls_back_to_deny()]] - `calls` [EXTRACTED]
- [[test_keyword_heuristic_auto_classifies_unlisted_destructive_tool()]] - `calls` [EXTRACTED]
- [[test_mcp_policy.py]] - `imports` [EXTRACTED]
- [[test_mcp_policy_default_failclosed.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy_allows_policy_permitted_call()]] - `calls` [EXTRACTED]
- [[test_mcp_proxy_blocks_policy_denied_call()]] - `calls` [EXTRACTED]
- [[test_mcp_proxy_real_queue_high_risk_never_executes_without_approval()]] - `calls` [EXTRACTED]
- [[test_owner_bypass_defaults_to_rbac_owner_identity()]] - `calls` [EXTRACTED]
- [[test_owner_bypasses_approval_but_not_hard_deny()]] - `calls` [EXTRACTED]
- [[test_server_and_tool_matching_is_case_insensitive()]] - `uses` [INFERRED]
- [[test_unknown_server_is_denied_by_default()]] - `uses` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/MCPPolicyEngine
