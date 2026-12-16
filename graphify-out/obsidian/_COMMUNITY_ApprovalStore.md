---
type: community
members: 35
---

# ApprovalStore

**Members:** 35 nodes

## Members
- [[dot-__init__()_208]] - code - gateway/approval_queue/store.py
- [[dot-close()_22]] - code - gateway/approval_queue/store.py
- [[dot-initialize()_2]] - code - gateway/approval_queue/store.py
- [[dot-load_all()_1]] - code - gateway/approval_queue/store.py
- [[dot-load_pending()]] - code - gateway/approval_queue/store.py
- [[dot-save()_2]] - code - gateway/approval_queue/store.py
- [[dot-update_status()]] - code - gateway/approval_queue/store.py
- [[ApprovalStore]] - code - gateway/approval_queue/store.py
- [[AuditStore same idempotency contract as ApprovalStore.]] - rationale - gateway/tests/test_approval_store.py
- [[Close the database connection._1]] - rationale - gateway/approval_queue/store.py
- [[Deciding an item persists the new status.]] - rationale - gateway/tests/test_approval_store.py
- [[Expired items are marked expired during load_pending.]] - rationale - gateway/tests/test_approval_store.py
- [[Insert or replace an approval item.]] - rationale - gateway/approval_queue/store.py
- [[Items saved by one store instance are visible to another.]] - rationale - gateway/tests/test_approval_store.py
- [[Load all items (for auditdebugging).]] - rationale - gateway/approval_queue/store.py
- [[Load all pending (non-expired, non-decided) items. Items whose expires_at is in…]] - rationale - gateway/approval_queue/store.py
- [[Open the database and create the schema. Idempotent a second call must not…]] - rationale - gateway/approval_queue/store.py
- [[Path_70]] - code
- [[Path_71]] - code
- [[Re-initializing must not orphan the first aiosqlite connection. aiosqlite…]] - rationale - gateway/tests/test_approval_store.py
- [[SQLite-backed persistence for approval queue items.]] - rationale - gateway/approval_queue/store.py
- [[Simulates a full restart cycle save, close, reopen, verify.]] - rationale - gateway/tests/test_approval_store.py
- [[Tests for SQLite-backed approval queue persistence.]] - rationale - gateway/tests/test_approval_store.py
- [[Update the status of an existing item.]] - rationale - gateway/approval_queue/store.py
- [[_make_item()]] - code - gateway/tests/test_approval_store.py
- [[asyncio_84]] - code
- [[fixture_131]] - code
- [[store()_3]] - code - gateway/tests/test_approval_store.py
- [[test_approval_store.py]] - code - gateway/tests/test_approval_store.py
- [[test_audit_store_initialize_is_idempotent()]] - code - gateway/tests/test_approval_store.py
- [[test_decide_persists()]] - code - gateway/tests/test_approval_store.py
- [[test_expired_items_on_reload()]] - code - gateway/tests/test_approval_store.py
- [[test_initialize_is_idempotent()]] - code - gateway/tests/test_approval_store.py
- [[test_persist_and_reload()]] - code - gateway/tests/test_approval_store.py
- [[test_store_survives_restart()]] - code - gateway/tests/test_approval_store.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ApprovalStore
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_ApprovalRequest]]
- 10 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 3 edges to [[_COMMUNITY_test_mfa_guard.py]]
- 3 edges to [[_COMMUNITY_test_edge_e2e_sdk.py]]
- 2 edges to [[_COMMUNITY_AuditStore]]
- 2 edges to [[_COMMUNITY_MCPPolicyEngine]]
- 2 edges to [[_COMMUNITY_test_edge_pipeline.py]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_lifespan]]

## Top bridge nodes
- [[ApprovalStore]] - degree 44, connects to 8 communities
- [[test_approval_store.py]] - degree 14, connects to 2 communities
- [[_make_item()]] - degree 6, connects to 1 community
- [[test_audit_store_initialize_is_idempotent()]] - degree 5, connects to 1 community
- [[dot-load_all()_1]] - degree 3, connects to 1 community
