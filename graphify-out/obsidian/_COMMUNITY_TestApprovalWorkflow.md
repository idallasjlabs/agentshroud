---
type: community
members: 13
---

# TestApprovalWorkflow

**Members:** 13 nodes

## Members
- [[dot-test_critical_tool_approval_flow()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_critical_tool_denial_flow()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_low_risk_tool_no_approval()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_timeout_auto_deny()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_wait_for_decision()]] - code - gateway/tests/test_enhanced_approval.py
- [[Test denial flow for critical tool.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test full approval flow for critical tool.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test that low-risk tools don't require approval.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test the complete approval workflow.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test timeout with auto-deny.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test waiting for approval decision.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[TestApprovalWorkflow]] - code - gateway/tests/test_enhanced_approval.py
- [[approve_after_delay()]] - code - gateway/tests/test_enhanced_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestApprovalWorkflow
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_EdgeStore]]
- 2 edges to [[_COMMUNITY_ApprovalRequest]]

## Top bridge nodes
- [[TestApprovalWorkflow]] - degree 8, connects to 2 communities
- [[dot-test_timeout_auto_deny()]] - degree 4, connects to 2 communities
- [[dot-test_wait_for_decision()]] - degree 4, connects to 1 community
- [[dot-test_critical_tool_approval_flow()]] - degree 3, connects to 1 community
- [[dot-test_critical_tool_denial_flow()]] - degree 3, connects to 1 community
