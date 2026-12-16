---
type: community
members: 20
---

# ._extract_egress_targets

**Members:** 20 nodes

## Members
- [[dot-_extract_egress_targets()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-get_stats()_10]] - code - gateway/proxy/mcp_proxy.py
- [[dot-send_request()_1]] - code - gateway/proxy/mcp_proxy.py
- [[dot-send_request()_2]] - code - gateway/proxy/mcp_proxy.py
- [[dot-start()]] - code - gateway/proxy/mcp_proxy.py
- [[dot-test_bare_host_in_destination_field()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_bare_host_in_non_destination_field_ignored()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_direct_urls_dedup_and_lists()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_invalid_url_without_netloc_ignored()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_list_inherits_parent_key()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[dot-test_non_matching_text_in_destination_field()]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[Any_42]] - code
- [[Extract outbound URL-like targets from nested MCP tool parameters.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Get proxy statistics.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Send a JSON-RPC request and read the response.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Send an HTTP request to the MCP server.]] - rationale - gateway/proxy/mcp_proxy.py
- [[Start the MCP server process.]] - rationale - gateway/proxy/mcp_proxy.py
- [[TestExtractEgressTargets]] - code - gateway/tests/test_mcp_proxy_coverage.py
- [[_add()]] - code - gateway/proxy/mcp_proxy.py
- [[_walk()]] - code - gateway/proxy/mcp_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_extract_egress_targets
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_test_mcp_proxy.py]]
- 2 edges to [[_COMMUNITY_ProxyResult]]
- 1 edge to [[_COMMUNITY_MCPToolCall]]

## Top bridge nodes
- [[dot-_extract_egress_targets()]] - degree 12, connects to 2 communities
- [[Any_42]] - degree 6, connects to 2 communities
- [[TestExtractEgressTargets]] - degree 8, connects to 1 community
- [[dot-send_request()_2]] - degree 4, connects to 1 community
- [[dot-send_request()_1]] - degree 3, connects to 1 community
