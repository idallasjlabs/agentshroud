---
type: community
members: 33
---

# AuditStore

**Members:** 33 nodes

## Members
- [[dot-__init__()_145]] - code - gateway/security/audit_store.py
- [[dot-_get_latest_hash()]] - code - gateway/security/audit_store.py
- [[dot-audit_store()]] - code - gateway/tests/test_audit_export.py
- [[dot-audit_store()_1]] - code - gateway/tests/test_audit_export.py
- [[dot-close()_18]] - code - gateway/security/audit_store.py
- [[dot-get_recent_entries()]] - code - gateway/security/audit_store.py
- [[dot-get_stats()_12]] - code - gateway/security/audit_store.py
- [[dot-initialize()_2]] - code - gateway/security/audit_store.py
- [[dot-log_event()]] - code - gateway/security/audit_store.py
- [[dot-query_events()]] - code - gateway/security/audit_store.py
- [[dot-store()_1]] - code - gateway/tests/test_audit_export.py
- [[dot-store()_2]] - code - gateway/tests/test_audit_export.py
- [[dot-test_hash_chain_integrity()]] - code - gateway/tests/test_audit_export.py
- [[dot-test_log_event()]] - code - gateway/tests/test_audit_export.py
- [[dot-test_stats()_2]] - code - gateway/tests/test_audit_export.py
- [[AuditStore]] - code - gateway/security/audit_store.py
- [[Close the database connection._1]] - rationale - gateway/security/audit_store.py
- [[Create audit store with test data.]] - rationale - gateway/tests/test_audit_export.py
- [[Create in-memory audit store for testing.]] - rationale - gateway/tests/test_audit_export.py
- [[Get audit store statistics.]] - rationale - gateway/security/audit_store.py
- [[Get the entry_hash of the most recent event for chain continuation.]] - rationale - gateway/security/audit_store.py
- [[Log a new audit event with hash chain integrity. Args bot_id Identifier of…]] - rationale - gateway/security/audit_store.py
- [[Open the database, create the schema, and run column migrations. Initialization…]] - rationale - gateway/security/audit_store.py
- [[Path_46]] - code
- [[Query audit events with optional filters. Args bot_id When set, restricts…]] - rationale - gateway/security/audit_store.py
- [[Return the most recent audit entries (alias for query_events with limit).]] - rationale - gateway/security/audit_store.py
- [[SQLite-backed audit event store with tamper-evident hash chain.]] - rationale - gateway/security/audit_store.py
- [[Test AuditStore functionality.]] - rationale - gateway/tests/test_audit_export.py
- [[Test audit store statistics.]] - rationale - gateway/tests/test_audit_export.py
- [[Test hash chain maintains integrity.]] - rationale - gateway/tests/test_audit_export.py
- [[Test logging audit events.]] - rationale - gateway/tests/test_audit_export.py
- [[TestAuditStore]] - code - gateway/tests/test_audit_export.py
- [[fixture_80]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AuditStore
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_asyncio_2]]
- 7 edges to [[_COMMUNITY_AuditEvent]]
- 4 edges to [[_COMMUNITY_EdgeStore]]
- 3 edges to [[_COMMUNITY_dot-test_concurrent_log_event_two_connections_keeps_linear_chain]]
- 3 edges to [[_COMMUNITY_AuditExporter]]
- 2 edges to [[_COMMUNITY_run]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 2 edges to [[_COMMUNITY_AuditExportConfig]]

## Top bridge nodes
- [[AuditStore]] - degree 37, connects to 9 communities
- [[TestAuditStore]] - degree 8, connects to 2 communities
- [[fixture_80]] - degree 5, connects to 1 community
- [[dot-log_event()]] - degree 4, connects to 1 community
- [[dot-query_events()]] - degree 4, connects to 1 community
