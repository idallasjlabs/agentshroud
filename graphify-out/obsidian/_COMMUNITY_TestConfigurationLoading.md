---
type: community
members: 4
---

# TestConfigurationLoading

**Members:** 4 nodes

## Members
- [[dot-test_config_with_tool_result_pii()]] - code - gateway/tests/test_tool_result_pii.py
- [[Test configuration loading and validation]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test that configuration includes tool result PII settings]] - rationale - gateway/tests/test_tool_result_pii.py
- [[TestConfigurationLoading]] - code - gateway/tests/test_tool_result_pii.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestConfigurationLoading
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_GatewayConfig]]
- 1 edge to [[_COMMUNITY_PIIConfig]]

## Top bridge nodes
- [[TestConfigurationLoading]] - degree 4, connects to 2 communities
- [[dot-test_config_with_tool_result_pii()]] - degree 3, connects to 1 community
