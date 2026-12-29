---
type: community
members: 8
---

# devices.sh

**Members:** 8 nodes

## Members
- [[.test_clean_result_passes_through()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_credit_card_detected()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_credit_card_redacted()_1]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_email_detected_but_low_threat()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_pii_in_tool_result_redacted()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_ssn_detected_in_params()]] - code - gateway/tests/test_mcp_proxy.py
- [[.test_ssn_redacted_in_params()]] - code - gateway/tests/test_mcp_proxy.py
- [[TestPIIDetection]] - code - gateway/tests/test_mcp_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/devicessh
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TestRunningImageResolution]]
- 5 edges to [[_COMMUNITY_test_soc_bots.py]]
- 1 edge to [[_COMMUNITY_CredentialValidator]]
- 1 edge to [[_COMMUNITY_Path]]
- 1 edge to [[_COMMUNITY_TestProductionCompose]]
- 1 edge to [[_COMMUNITY_Community 1256]]

## Top bridge nodes
- [[TestPIIDetection]] - degree 21, connects to 6 communities