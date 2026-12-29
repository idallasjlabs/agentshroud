---
type: community
members: 76
---

# Community 436

**Members:** 76 nodes

## Members
- [[.__init__()_71]] - code - gateway/security/audit_export.py
- [[.__init__()_72]] - code - gateway/security/audit_export.py
- [[.__init__()_73]] - code - gateway/security/audit_store.py
- [[.__init__()_74]] - code - gateway/security/audit_store.py
- [[._default_jsonld_context()]] - code - gateway/security/audit_export.py
- [[._generate_event_id()]] - code - gateway/security/audit_store.py
- [[.audit_store()]] - code - gateway/tests/test_audit_export.py
- [[.audit_store()_1]] - code - gateway/tests/test_audit_export.py
- [[.close()_11]] - code - gateway/security/audit_store.py
- [[.export_config()]] - code - gateway/tests/test_audit_export.py
- [[.get_recent_entries()]] - code - gateway/security/audit_store.py
- [[.get_stats()_14]] - code - gateway/security/audit_store.py
- [[.initialize()_3]] - code - gateway/security/audit_store.py
- [[.query_events()]] - code - gateway/security/audit_store.py
- [[.test_concurrent_log_event_single_store_keeps_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[.test_concurrent_log_event_two_connections_keeps_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[.test_content_hash()]] - code - gateway/tests/test_audit_export.py
- [[.test_entry_hash_chain()]] - code - gateway/tests/test_audit_export.py
- [[.test_event_creation()]] - code - gateway/tests/test_audit_export.py
- [[.test_export_cef()]] - code - gateway/tests/test_audit_export.py
- [[.test_export_filtering()]] - code - gateway/tests/test_audit_export.py
- [[.test_export_json()]] - code - gateway/tests/test_audit_export.py
- [[.test_export_json_ld()]] - code - gateway/tests/test_audit_export.py
- [[.test_hash_chain_integrity()]] - code - gateway/tests/test_audit_export.py
- [[.test_log_event()]] - code - gateway/tests/test_audit_export.py
- [[.test_tamper_detection()]] - code - gateway/tests/test_audit_export.py
- [[.test_verify_export_integrity()]] - code - gateway/tests/test_audit_export.py
- [[.to_dict()_4]] - code - gateway/security/audit_store.py
- [[AuditEvent_1]] - code - gateway/security/audit_store.py
- [[AuditExportConfig_1]] - code - gateway/security/audit_export.py
- [[AuditExporter]] - code - gateway/security/audit_export.py
- [[AuditStore]] - code - gateway/security/audit_export.py
- [[AuditStore_1]] - code - gateway/security/audit_store.py
- [[Close the database connection._1]] - rationale - gateway/security/audit_store.py
- [[Concurrent log_event calls must not fork the SHA-256 chain (SCRUM-204).]] - rationale - gateway/tests/test_audit_export.py
- [[Configuration for audit export functionality.]] - rationale - gateway/security/audit_export.py
- [[Convert to dictionary representation.]] - rationale - gateway/security/audit_store.py
- [[Create audit store with test data.]] - rationale - gateway/tests/test_audit_export.py
- [[Create in-memory audit store for testing.]] - rationale - gateway/tests/test_audit_export.py
- [[Create test export configuration.]] - rationale - gateway/tests/test_audit_export.py
- [[Default JSON-LD context for security ontology.]] - rationale - gateway/security/audit_export.py
- [[Export tamper-evident audit events in SOCSIEM formats.]] - rationale - gateway/ingest_api/main.py
- [[Exports audit events in various compliance formats.]] - rationale - gateway/security/audit_export.py
- [[Generate a unique event ID based on timestamp + random.]] - rationale - gateway/security/audit_store.py
- [[Get audit store statistics.]] - rationale - gateway/security/audit_store.py
- [[Open the database, create the schema, and run column migrations.          Initia]] - rationale - gateway/security/audit_store.py
- [[Path_9]] - code - gateway/security/audit_store.py
- [[Query audit events with optional filters.          Args             bot_id Whe]] - rationale - gateway/security/audit_store.py
- [[Represents a single audit event.      The ``bot_id`` field identifies which bot]] - rationale - gateway/security/audit_store.py
- [[Return the most recent audit entries (alias for query_events with limit).]] - rationale - gateway/security/audit_store.py
- [[SQLite-backed audit event store with tamper-evident hash chain.]] - rationale - gateway/security/audit_store.py
- [[Test AuditEvent functionality.]] - rationale - gateway/tests/test_audit_export.py
- [[Test AuditExporter functionality.]] - rationale - gateway/tests/test_audit_export.py
- [[Test AuditStore functionality.]] - rationale - gateway/tests/test_audit_export.py
- [[Test CEF export format.]] - rationale - gateway/tests/test_audit_export.py
- [[Test JSON export format.]] - rationale - gateway/tests/test_audit_export.py
- [[Test JSON-LD export format.]] - rationale - gateway/tests/test_audit_export.py
- [[Test basic audit event creation.]] - rationale - gateway/tests/test_audit_export.py
- [[Test content hash computation.]] - rationale - gateway/tests/test_audit_export.py
- [[Test export integrity verification.]] - rationale - gateway/tests/test_audit_export.py
- [[Test export with filters.]] - rationale - gateway/tests/test_audit_export.py
- [[Test hash chain computation.]] - rationale - gateway/tests/test_audit_export.py
- [[Test hash chain maintains integrity.]] - rationale - gateway/tests/test_audit_export.py
- [[Test logging audit events.]] - rationale - gateway/tests/test_audit_export.py
- [[Test tamper detection in exports.]] - rationale - gateway/tests/test_audit_export.py
- [[TestAuditEvent]] - code - gateway/tests/test_audit_export.py
- [[TestAuditExporter]] - code - gateway/tests/test_audit_export.py
- [[TestAuditStore]] - code - gateway/tests/test_audit_export.py
- [[TestAuditStoreConcurrentAppend]] - code - gateway/tests/test_audit_export.py
- [[Two stores sharing one SQLite file (e.g. two workers) must not fork the chain.]] - rationale - gateway/tests/test_audit_export.py
- [[_assert_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[_chain_rows()]] - code - gateway/tests/test_audit_export.py
- [[audit_export.py]] - code - gateway/security/audit_export.py
- [[audit_store.py]] - code - gateway/security/audit_store.py
- [[soc_export()]] - code - gateway/ingest_api/main.py
- [[test_audit_export.py]] - code - gateway/tests/test_audit_export.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_436
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_Community 26]]
- 13 edges to [[_COMMUNITY_Community 1239]]
- 10 edges to [[_COMMUNITY_Community 510]]
- 7 edges to [[_COMMUNITY_Community 1007]]
- 7 edges to [[_COMMUNITY_Community 78]]
- 6 edges to [[_COMMUNITY_Community 830]]
- 6 edges to [[_COMMUNITY_Community 67]]
- 5 edges to [[_COMMUNITY_Community 0]]
- 4 edges to [[_COMMUNITY_Community 544]]
- 3 edges to [[_COMMUNITY_Community 2]]
- 2 edges to [[_COMMUNITY_Community 57]]
- 2 edges to [[_COMMUNITY_Community 100]]
- 1 edge to [[_COMMUNITY_Community 2112]]
- 1 edge to [[_COMMUNITY_Community 2115]]

## Top bridge nodes
- [[AuditStore_1]] - degree 58, connects to 9 communities
- [[AuditExporter]] - degree 35, connects to 7 communities
- [[AuditExportConfig_1]] - degree 26, connects to 6 communities
- [[AuditEvent_1]] - degree 26, connects to 4 communities
- [[test_audit_export.py]] - degree 12, connects to 2 communities