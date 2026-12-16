---
type: community
members: 102
---

# EnhancedApprovalQueue

**Members:** 102 nodes

## Members
- [[dot-_notify_telegram()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-_schedule_timeout()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-_timeout_request()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-broadcast()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-close()_2]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-connect()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-decide()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-disconnect()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-get_item()_1]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-get_pending()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-get_policy_for_tier()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-get_tool_risk_tier()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-initialize()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-mcp_proxy_with_approval()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-requires_approval()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-send_json()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-submit()]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-submit_tool_request()_1]] - code - gateway/approval_queue/enhanced_queue.py
- [[dot-test_critical_tool_approval_flow()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_critical_tool_denial_flow()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_critical_tool_requires_approval()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_enforce_mode_disabled()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_get_tool_risk_tier()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_low_risk_tool_allowed()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_low_risk_tool_no_approval()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_owner_bypass()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_requires_approval()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_restart_recovery_preserves_timeout_action()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_restore_pending_items()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_timeout_auto_deny()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-test_wait_for_decision()]] - code - gateway/tests/test_enhanced_approval.py
- [[dot-wait_for_decision()_1]] - code - gateway/approval_queue/enhanced_queue.py
- [[A WebSocket stand-in whose send_json never returns. Models a real-world dead…]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Accept a WebSocket connection and add to connected set.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Add an action to the approval queue with policy-based timeout.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Any_15]] - code
- [[Check if a tool requires approval based on risk tier and policy.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Close the store and cancel timeout tasks.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Create a temporary SQLite store for testing.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Create a test tool risk configuration.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Create an MCP proxy with approval queue.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Create an enhanced approval queue for testing.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Enhanced approval queue with enforce mode and tool risk tiers. Features -…]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[EnhancedApprovalQueue]] - code - gateway/approval_queue/enhanced_queue.py
- [[Fetch a single queue item by ID.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Get all pending approval items.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Get the policy for a risk tier.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Get the risk tier for a tool.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Handle timeout for a pending request.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Initialize the store and restore pending items.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Process an approval decision. IEC 62443 FR1 approving a high-risk action…]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Remove a WebSocket connection from connected set.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Risk policy configuration for a tool tier]] - rationale - gateway/ingest_api/config.py
- [[SCRUM-110 restart recovery must reschedule the timeout with the item's…]] - rationale - gateway/tests/test_enhanced_approval.py
- [[SCRUM-154 a dead WebSocket client must never wedge the approval lock.…]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Schedule a timeout task for a request.]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Send Telegram notification for approval requests. Sends a formatted message to…]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Send a JSON message to all connected WebSocket clients. SCRUM-154 bounds each…]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Submit a tool call request for approval. Args tool_name The (possibly…]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[Test MCP proxy integration with approval queue.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test SQLite persistence across restarts.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test approval requirement logic.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test denial flow for critical tool.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test full approval flow for critical tool.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test owner bypass for high-tier tools.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test risk tier lookup.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test that approval events are generated for WebSocket notification.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test that approval is bypassed when enforce mode is disabled.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test that critical tools are identified as requiring approval.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test that low-risk tools are allowed without approval.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test that low-risk tools don't require approval.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test that pending items are restored after restart.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test the complete approval workflow.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test timeout with auto-deny.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test tool risk tier classification.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Test waiting for approval decision.]] - rationale - gateway/tests/test_enhanced_approval.py
- [[TestApprovalWorkflow]] - code - gateway/tests/test_enhanced_approval.py
- [[TestMCPProxyIntegration]] - code - gateway/tests/test_enhanced_approval.py
- [[TestPersistence_1]] - code - gateway/tests/test_enhanced_approval.py
- [[TestToolRiskClassification]] - code - gateway/tests/test_enhanced_approval.py
- [[Tests for Enhanced Approval Queue with Tool Risk Tiers]] - rationale - gateway/tests/test_enhanced_approval.py
- [[Tool risk tier configuration]] - rationale - gateway/ingest_api/config.py
- [[ToolRiskConfig]] - code - gateway/ingest_api/config.py
- [[ToolRiskPolicy]] - code - gateway/ingest_api/config.py
- [[Wait for an approval decision. Returns True if approved, False if deniedtimed…]] - rationale - gateway/approval_queue/enhanced_queue.py
- [[WebSocket_2]] - code
- [[_HangingWebSocket]] - code - gateway/tests/test_enhanced_approval.py
- [[approve_after_delay()]] - code - gateway/tests/test_enhanced_approval.py
- [[asyncio_15]] - code
- [[broadcast() itself must bound its wait per-client, not just rely on callers…]] - rationale - gateway/tests/test_enhanced_approval.py
- [[enhanced_queue()]] - code - gateway/tests/test_enhanced_approval.py
- [[env()]] - code - gateway/tests/test_edge_approvals.py
- [[fixture_19]] - code
- [[fixture_20]] - code
- [[notifier()]] - code - gateway/tests/test_edge_approvals.py
- [[temp_store()]] - code - gateway/tests/test_enhanced_approval.py
- [[test_broadcast_does_not_hang_forever_on_dead_client()]] - code - gateway/tests/test_enhanced_approval.py
- [[test_enhanced_approval.py]] - code - gateway/tests/test_enhanced_approval.py
- [[test_submit_does_not_deadlock_on_hung_websocket_client()]] - code - gateway/tests/test_enhanced_approval.py
- [[test_websocket_notifications()]] - code - gateway/tests/test_enhanced_approval.py
- [[timeout_handler()]] - code - gateway/approval_queue/enhanced_queue.py
- [[tool_risk_config()]] - code - gateway/tests/test_enhanced_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EnhancedApprovalQueue
SORT file.name ASC
```

## Connections to other communities
- 29 edges to [[_COMMUNITY_ApprovalRequest]]
- 13 edges to [[_COMMUNITY_test_edge_e2e_sdk.py]]
- 10 edges to [[_COMMUNITY_test_mfa_guard.py]]
- 10 edges to [[_COMMUNITY_ApprovalStore]]
- 9 edges to [[_COMMUNITY_lifespan.py]]
- 8 edges to [[_COMMUNITY_MCPToolCall]]
- 4 edges to [[_COMMUNITY_MCPPolicyEngine]]
- 4 edges to [[_COMMUNITY_test_edge_pipeline.py]]
- 3 edges to [[_COMMUNITY_MCPPermissionManager]]
- 2 edges to [[_COMMUNITY_EdgeStore]]
- 1 edge to [[_COMMUNITY_lifespan]]

## Top bridge nodes
- [[EnhancedApprovalQueue]] - degree 59, connects to 11 communities
- [[ToolRiskConfig]] - degree 24, connects to 6 communities
- [[test_enhanced_approval.py]] - degree 26, connects to 5 communities
- [[env()]] - degree 10, connects to 5 communities
- [[ToolRiskPolicy]] - degree 15, connects to 3 communities
