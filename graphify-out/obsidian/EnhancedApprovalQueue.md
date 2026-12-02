---
source_file: "gateway/approval_queue/enhanced_queue.py"
type: "code"
community: "Community 0"
location: "L35"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_0
---

# EnhancedApprovalQueue

## Connections
- [[.__init__()_104]] - `method` [EXTRACTED]
- [[.__init__()_148]] - `references` [EXTRACTED]
- [[.__init__()_52]] - `references` [EXTRACTED]
- [[._notify_telegram()]] - `method` [EXTRACTED]
- [[._schedule_timeout()]] - `method` [EXTRACTED]
- [[._timeout_request()]] - `method` [EXTRACTED]
- [[.broadcast()]] - `method` [EXTRACTED]
- [[.close()_8]] - `method` [EXTRACTED]
- [[.connect()]] - `method` [EXTRACTED]
- [[.decide()]] - `method` [EXTRACTED]
- [[.disconnect()]] - `method` [EXTRACTED]
- [[.get_item()_1]] - `method` [EXTRACTED]
- [[.get_pending()_1]] - `method` [EXTRACTED]
- [[.get_policy_for_tier()]] - `method` [EXTRACTED]
- [[.get_tool_risk_tier()]] - `method` [EXTRACTED]
- [[.initialize()_1]] - `method` [EXTRACTED]
- [[.requires_approval()]] - `method` [EXTRACTED]
- [[.submit()]] - `method` [EXTRACTED]
- [[.submit_tool_request()_1]] - `method` [EXTRACTED]
- [[.test_enforce_mode_disabled()]] - `calls` [EXTRACTED]
- [[.test_restart_recovery_preserves_timeout_action()]] - `calls` [EXTRACTED]
- [[.test_restore_pending_items()]] - `calls` [EXTRACTED]
- [[.wait_for_decision()_1]] - `method` [EXTRACTED]
- [[AppState]] - `uses` [INFERRED]
- [[ApprovalQueueConfig]] - `uses` [INFERRED]
- [[ApprovalQueueItem]] - `uses` [INFERRED]
- [[ApprovalRequest]] - `uses` [INFERRED]
- [[ApprovalStore]] - `uses` [INFERRED]
- [[EdgeApprovals]] - `uses` [INFERRED]
- [[Enhanced approval queue with enforce mode and tool risk tiers. Features -…]] - `rationale_for` [EXTRACTED]
- [[MCPProxy]] - `uses` [INFERRED]
- [[MFAGuard]] - `uses` [INFERRED]
- [[TestPersistence_2]] - `uses` [INFERRED]
- [[TestToolRiskClassification]] - `uses` [INFERRED]
- [[ToolRiskConfig]] - `uses` [INFERRED]
- [[ToolRiskPolicy]] - `uses` [INFERRED]
- [[_real_queue()]] - `calls` [EXTRACTED]
- [[_submit_enhanced_high_risk()]] - `uses` [INFERRED]
- [[_submit_tool_call()]] - `uses` [INFERRED]
- [[approvals.py]] - `imports` [EXTRACTED]
- [[edge()]] - `uses` [INFERRED]
- [[enhanced_mfa_queue()]] - `uses` [INFERRED]
- [[enhanced_queue()]] - `uses` [INFERRED]
- [[enhanced_queue.py]] - `contains` [EXTRACTED]
- [[env()]] - `uses` [INFERRED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[mcp_proxy.py_2]] - `imports` [EXTRACTED]
- [[stack()]] - `uses` [INFERRED]
- [[state.py]] - `imports` [EXTRACTED]
- [[test_broadcast_does_not_hang_forever_on_dead_client()_1]] - `uses` [INFERRED]
- [[test_edge_approvals.py]] - `imports` [EXTRACTED]
- [[test_edge_e2e_sdk.py]] - `imports` [EXTRACTED]
- [[test_edge_pipeline.py]] - `imports` [EXTRACTED]
- [[test_enhanced_approval.py]] - `imports` [EXTRACTED]
- [[test_mcp_policy.py]] - `imports` [EXTRACTED]
- [[test_mfa_guard.py]] - `imports` [EXTRACTED]
- [[test_submit_does_not_deadlock_on_hung_websocket_client()_1]] - `uses` [INFERRED]
- [[test_websocket_notifications()]] - `uses` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/Community_0