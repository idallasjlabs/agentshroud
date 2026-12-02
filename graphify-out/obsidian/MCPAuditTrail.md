---
source_file: "gateway/proxy/mcp_audit.py"
type: "code"
community: "Community 228"
location: "L55"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_228
---

# MCPAuditTrail

## Connections
- [[.__init__()_55]] - `method` [EXTRACTED]
- [[.__init__()_52]] - `references` [EXTRACTED]
- [[.__len__()]] - `method` [EXTRACTED]
- [[._compute_chain_hash()]] - `method` [EXTRACTED]
- [[.entries()]] - `method` [EXTRACTED]
- [[.generate_report()]] - `method` [EXTRACTED]
- [[.get_blocked_entries()]] - `method` [EXTRACTED]
- [[.get_entries_for_agent()]] - `method` [EXTRACTED]
- [[.get_entries_for_server()]] - `method` [EXTRACTED]
- [[.get_entries_for_tool()]] - `method` [EXTRACTED]
- [[.get_failed_entries()]] - `method` [EXTRACTED]
- [[.last_hash()]] - `method` [EXTRACTED]
- [[.log_tool_call()]] - `method` [EXTRACTED]
- [[.log_tool_result()]] - `method` [EXTRACTED]
- [[.start_call()]] - `method` [EXTRACTED]
- [[.test_default_window_is_10k()]] - `calls` [EXTRACTED]
- [[.test_egress_allows_non_url_tool_call()]] - `calls` [EXTRACTED]
- [[.test_egress_denied_blocks_url_tool_call()]] - `calls` [EXTRACTED]
- [[.test_report_total_reflects_all_appended()]] - `calls` [EXTRACTED]
- [[.test_tamper_in_retained_window_detected()]] - `calls` [EXTRACTED]
- [[.test_verify_chain_valid_after_wrap()]] - `calls` [EXTRACTED]
- [[.test_window_capped_at_max_entries()]] - `calls` [EXTRACTED]
- [[.total_appended()]] - `method` [EXTRACTED]
- [[.verify_chain()]] - `method` [EXTRACTED]
- [[Audit trail for MCP tool calls, integrated with SHA-256 hash chain.]] - `rationale_for` [EXTRACTED]
- [[MCPProxy]] - `uses` [INFERRED]
- [[TestAuditTrailBounded]] - `uses` [INFERRED]
- [[TestProxyInterception]] - `uses` [INFERRED]
- [[audit()]] - `uses` [INFERRED]
- [[make_proxy()]] - `calls` [EXTRACTED]
- [[mcp_audit.py_2]] - `contains` [EXTRACTED]
- [[mcp_proxy.py_2]] - `imports` [EXTRACTED]
- [[proxy()]] - `uses` [INFERRED]
- [[proxy__init__.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy.py]] - `imports` [EXTRACTED]
- [[test_mcp_proxy_coverage.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_228