---
type: community
members: 19
---

# test_approval_store.py

**Members:** 19 nodes

## Members
- [[AuditStore same idempotency contract as ApprovalStore.]] - rationale - gateway/tests/test_approval_store.py
- [[Deciding an item persists the new status.]] - rationale - gateway/tests/test_approval_store.py
- [[Expired items are marked expired during load_pending.]] - rationale - gateway/tests/test_approval_store.py
- [[Items saved by one store instance are visible to another.]] - rationale - gateway/tests/test_approval_store.py
- [[Path_67]] - code
- [[Re-initializing must not orphan the first aiosqlite connection. aiosqlite…_1]] - rationale - gateway/tests/test_approval_store.py
- [[Simulates a full restart cycle save, close, reopen, verify.]] - rationale - gateway/tests/test_approval_store.py
- [[Tests for SQLite-backed approval queue persistence.]] - rationale - gateway/tests/test_approval_store.py
- [[_make_item()]] - code - gateway/tests/test_approval_store.py
- [[asyncio_72]] - code
- [[fixture_124]] - code
- [[store()_3]] - code - gateway/tests/test_approval_store.py
- [[test_approval_store.py]] - code - gateway/tests/test_approval_store.py
- [[test_audit_store_initialize_is_idempotent()]] - code - gateway/tests/test_approval_store.py
- [[test_decide_persists()]] - code - gateway/tests/test_approval_store.py
- [[test_expired_items_on_reload()]] - code - gateway/tests/test_approval_store.py
- [[test_initialize_is_idempotent()_1]] - code - gateway/tests/test_approval_store.py
- [[test_persist_and_reload()]] - code - gateway/tests/test_approval_store.py
- [[test_store_survives_restart()]] - code - gateway/tests/test_approval_store.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_approval_storepy
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 2 edges to [[_COMMUNITY_AuditStore]]
- 1 edge to [[_COMMUNITY_ingest_apimodels.py]]

## Top bridge nodes
- [[test_approval_store.py]] - degree 14, connects to 3 communities
- [[_make_item()]] - degree 6, connects to 1 community
- [[test_decide_persists()]] - degree 6, connects to 1 community
- [[test_expired_items_on_reload()]] - degree 6, connects to 1 community
- [[test_persist_and_reload()]] - degree 6, connects to 1 community
