---
type: community
members: 16
---

# Community 440

**Members:** 16 nodes

## Members
- [[.test_clean_result_passes_through()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_credit_card_detected()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_credit_card_redacted()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_deeply_nested_pii()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_email_detected_but_low_threat()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_empty_params()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_list_params()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_no_pii_scan()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_none_values_in_params()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_pii_in_tool_result_redacted()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_ssn_detected_in_params()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_ssn_redacted_in_params()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_tool_result_none_content()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_tool_result_string_content()]] - code - gateway/tests/test_mcp_proxy.py
- [[TestInspectorEdgeCases]] - code - gateway/tests/test_mcp_proxy.py
- [[TestPIIDetection]] - code - gateway/tests/test_mcp_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_440
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_Community 33]]
- 8 edges to [[_COMMUNITY_Community 21]]
- 4 edges to [[_COMMUNITY_Community 79]]
- 2 edges to [[_COMMUNITY_Community 228]]
- 2 edges to [[_COMMUNITY_Community 82]]
- 2 edges to [[_COMMUNITY_Community 305]]

## Top bridge nodes
- [[TestPIIDetection]] - degree 21, connects to 6 communities
- [[TestInspectorEdgeCases]] - degree 21, connects to 6 communities