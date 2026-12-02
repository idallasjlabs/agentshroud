---
source_file: "gateway/approval_queue/queue.py"
type: "code"
community: "Community 2"
location: "L31"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_2
---

# ApprovalQueue

## Connections
- [[.__init__()_219]] - `method` [EXTRACTED]
- [[._append_audit_event()]] - `method` [EXTRACTED]
- [[._expire_stale()]] - `method` [EXTRACTED]
- [[._load_pending_store()]] - `method` [EXTRACTED]
- [[._persist_pending_store()]] - `method` [EXTRACTED]
- [[.broadcast()_1]] - `method` [EXTRACTED]
- [[.cleanup_decided()]] - `method` [EXTRACTED]
- [[.connect()_2]] - `method` [EXTRACTED]
- [[.decide()_1]] - `method` [EXTRACTED]
- [[.disabled_client()]] - `calls` [EXTRACTED]
- [[.disconnect()_1]] - `method` [EXTRACTED]
- [[.get_item()_2]] - `method` [EXTRACTED]
- [[.get_pending()_2]] - `method` [EXTRACTED]
- [[.no_approval_client()]] - `calls` [EXTRACTED]
- [[.submit()_1]] - `method` [EXTRACTED]
- [[ApprovalQueueConfig]] - `uses` [INFERRED]
- [[ApprovalQueueItem]] - `uses` [INFERRED]
- [[ApprovalRequest]] - `uses` [INFERRED]
- [[In-memory approval queue with WebSocket notifications Actions requiring…]] - `rationale_for` [EXTRACTED]
- [[MFAGuard]] - `uses` [INFERRED]
- [[TestSSHDisabledEndpoint]] - `uses` [INFERRED]
- [[TestSSHRequireApprovalFalse]] - `uses` [INFERRED]
- [[_queue()]] - `calls` [EXTRACTED]
- [[_submit_high_risk()]] - `uses` [INFERRED]
- [[approval_queue()]] - `uses` [INFERRED]
- [[approval_queue()_1]] - `uses` [INFERRED]
- [[client()_11]] - `uses` [INFERRED]
- [[client()_12]] - `uses` [INFERRED]
- [[queue()]] - `uses` [INFERRED]
- [[queue.py]] - `contains` [EXTRACTED]
- [[run()]] - `calls` [INFERRED]
- [[test_approval_queue.py]] - `imports` [EXTRACTED]
- [[test_approval_stress.py]] - `imports` [EXTRACTED]
- [[test_cleanup_decided_persists_removal_to_disk()]] - `uses` [INFERRED]
- [[test_mfa_guard.py]] - `imports` [EXTRACTED]
- [[test_persist_pending_store_writes_atomically()]] - `uses` [INFERRED]
- [[test_security_integration.py]] - `imports` [EXTRACTED]
- [[test_ssh_endpoints.py]] - `imports` [EXTRACTED]
- [[test_ssh_write_file_endpoint.py]] - `imports` [EXTRACTED]
- [[test_store_persists_submit_and_decision()]] - `uses` [INFERRED]
- [[test_store_restores_items_on_init()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_2