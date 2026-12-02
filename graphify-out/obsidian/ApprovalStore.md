---
source_file: "gateway/approval_queue/store.py"
type: "code"
community: "Community 0"
location: "L40"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_0
---

# ApprovalStore

## Connections
- [[.__init__()_104]] - `references` [EXTRACTED]
- [[.__init__()_105]] - `method` [EXTRACTED]
- [[.close()_9]] - `method` [EXTRACTED]
- [[.initialize()_2]] - `method` [EXTRACTED]
- [[.load_all()]] - `method` [EXTRACTED]
- [[.load_pending()]] - `method` [EXTRACTED]
- [[.save()_1]] - `method` [EXTRACTED]
- [[.test_restart_recovery_preserves_timeout_action()]] - `calls` [EXTRACTED]
- [[.test_restore_pending_items()]] - `calls` [EXTRACTED]
- [[.test_store_persists_across_reopen()]] - `calls` [EXTRACTED]
- [[.update_status()]] - `method` [EXTRACTED]
- [[ApprovalQueueItem]] - `uses` [INFERRED]
- [[EnhancedApprovalQueue]] - `uses` [INFERRED]
- [[SQLite-backed persistence for approval queue items.]] - `rationale_for` [EXTRACTED]
- [[TestApprovalStorePersistence]] - `uses` [INFERRED]
- [[TestPersistence_2]] - `uses` [INFERRED]
- [[_real_queue()]] - `calls` [EXTRACTED]
- [[approval_queuestore.py]] - `contains` [EXTRACTED]
- [[edge()]] - `uses` [INFERRED]
- [[enhanced_mfa_queue()]] - `uses` [INFERRED]
- [[enhanced_queue.py]] - `imports` [EXTRACTED]
- [[env()]] - `uses` [INFERRED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[stack()]] - `uses` [INFERRED]
- [[store()_3]] - `uses` [INFERRED]
- [[store()_1]] - `uses` [INFERRED]
- [[temp_store()]] - `uses` [INFERRED]
- [[test_approval_store.py]] - `imports` [EXTRACTED]
- [[test_approval_stress.py]] - `imports` [EXTRACTED]
- [[test_broadcast_does_not_hang_forever_on_dead_client()_1]] - `uses` [INFERRED]
- [[test_decide_persists()]] - `uses` [INFERRED]
- [[test_edge_approvals.py]] - `imports` [EXTRACTED]
- [[test_edge_e2e_sdk.py]] - `imports` [EXTRACTED]
- [[test_edge_pipeline.py]] - `imports` [EXTRACTED]
- [[test_enhanced_approval.py]] - `imports` [EXTRACTED]
- [[test_expired_items_on_reload()]] - `uses` [INFERRED]
- [[test_initialize_is_idempotent()_1]] - `uses` [INFERRED]
- [[test_mcp_policy.py]] - `imports` [EXTRACTED]
- [[test_mfa_guard.py]] - `imports` [EXTRACTED]
- [[test_persist_and_reload()]] - `uses` [INFERRED]
- [[test_store_survives_restart()]] - `uses` [INFERRED]
- [[test_submit_does_not_deadlock_on_hung_websocket_client()_1]] - `uses` [INFERRED]
- [[test_websocket_notifications()]] - `uses` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/Community_0