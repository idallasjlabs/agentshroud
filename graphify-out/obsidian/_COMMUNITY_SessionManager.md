---
type: community
members: 84
---

# SessionManager

**Members:** 84 nodes

## Members
- [[.__init__()_70]] - code - gateway/security/audit_store.py
- [[._export_cef()]] - code - gateway/security/audit_export.py
- [[._export_json()]] - code - gateway/security/audit_export.py
- [[._export_jsonld()]] - code - gateway/security/audit_export.py
- [[._generate_event_id()]] - code - gateway/security/audit_store.py
- [[._get_latest_hash()]] - code - gateway/security/audit_store.py
- [[._parse_cef_for_verification()]] - code - gateway/security/audit_export.py
- [[.audit_store()]] - code - gateway/tests/test_audit_export.py
- [[.compute_content_hash()]] - code - gateway/security/audit_store.py
- [[.compute_entry_hash()]] - code - gateway/security/audit_store.py
- [[.export_events()]] - code - gateway/security/audit_export.py
- [[.log_event()]] - code - gateway/security/audit_store.py
- [[.store()]] - code - gateway/tests/test_audit_export.py
- [[.store()_1]] - code - gateway/tests/test_audit_export.py
- [[.test_concurrent_log_event_single_store_keeps_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[.test_concurrent_log_event_two_connections_keeps_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[.test_content_hash()]] - code - gateway/tests/test_audit_export.py
- [[.test_entry_hash_chain()]] - code - gateway/tests/test_audit_export.py
- [[.test_event_creation()]] - code - gateway/tests/test_audit_export.py
- [[.test_event_to_dict_includes_bot_id()]] - code - gateway/tests/test_audit_export.py
- [[.test_hash_chain_integrity()]] - code - gateway/tests/test_audit_export.py
- [[.test_log_event()]] - code - gateway/tests/test_audit_export.py
- [[.test_log_event_default_bot_id_is_openclaw()]] - code - gateway/tests/test_audit_export.py
- [[.test_log_event_stores_bot_id()]] - code - gateway/tests/test_audit_export.py
- [[.test_migration_adds_bot_id_column()]] - code - gateway/tests/test_audit_export.py
- [[.test_query_events()]] - code - gateway/tests/test_audit_export.py
- [[.test_query_events_bot_filter()]] - code - gateway/tests/test_audit_export.py
- [[.test_query_events_bot_filter_combined_with_severity()]] - code - gateway/tests/test_audit_export.py
- [[.test_stats()]] - code - gateway/tests/test_audit_export.py
- [[.test_verify_after_archival_uses_explicit_anchor()]] - code - gateway/tests/test_audit_export.py
- [[.test_verify_after_archival_without_anchor_fails_closed()]] - code - gateway/tests/test_audit_export.py
- [[.test_verify_from_first_row_keeps_genesis_semantics()]] - code - gateway/tests/test_audit_export.py
- [[.test_verify_from_mid_chain_detects_relinked_first_row()]] - code - gateway/tests/test_audit_export.py
- [[.test_verify_from_mid_chain_detects_tampered_row()]] - code - gateway/tests/test_audit_export.py
- [[.test_verify_from_mid_chain_start_id_succeeds()]] - code - gateway/tests/test_audit_export.py
- [[.test_verify_unknown_start_id_fails_closed()]] - code - gateway/tests/test_audit_export.py
- [[.to_dict()_4]] - code - gateway/security/audit_store.py
- [[.verify_export_integrity()]] - code - gateway/security/audit_export.py
- [[.verify_hash_chain()]] - code - gateway/security/audit_store.py
- [[After the head is archived, the archived predecessor's entry_hash is the anchor.]] - rationale - gateway/tests/test_audit_export.py
- [[AuditEvent]] - code - gateway/security/audit_export.py
- [[AuditEvent_1]] - code - gateway/security/audit_store.py
- [[AuditStore]] - code - gateway/security/audit_export.py
- [[Compute SHA-256 hash of event content (excluding hashes).]] - rationale - gateway/security/audit_store.py
- [[Compute entry hash including previous hash (chain).]] - rationale - gateway/security/audit_store.py
- [[Concurrent log_event calls must not fork the SHA-256 chain (SCRUM-204).]] - rationale - gateway/tests/test_audit_export.py
- [[Convert to dictionary representation.]] - rationale - gateway/security/audit_store.py
- [[Create in-memory audit store for testing.]] - rationale - gateway/tests/test_audit_export.py
- [[Export audit events in the specified format.          Args             start_ti]] - rationale - gateway/security/audit_export.py
- [[Export events in Common Event Format (CEF).          CEF Format CEFVersionDev]] - rationale - gateway/security/audit_export.py
- [[Export events in JSON-LD format with security ontology.]] - rationale - gateway/security/audit_export.py
- [[Export events in standard JSON format.]] - rationale - gateway/security/audit_export.py
- [[Generate a unique event ID based on timestamp + random.]] - rationale - gateway/security/audit_store.py
- [[Get the entry_hash of the most recent event for chain continuation.]] - rationale - gateway/security/audit_store.py
- [[Log a new audit event with hash chain integrity.          Args             bot_]] - rationale - gateway/security/audit_store.py
- [[Opening a pre-migration DB (no bot_id column) should auto-migrate.]] - rationale - gateway/tests/test_audit_export.py
- [[Parse CEF lines and extract entryHashpreviousHash for chain verification.]] - rationale - gateway/security/audit_export.py
- [[Represents a single audit event.      The ``bot_id`` field identifies which bot]] - rationale - gateway/security/audit_store.py
- [[Rewriting the first examined row's prev_hash must not be self-anchoring.]] - rationale - gateway/tests/test_audit_export.py
- [[Test AuditEvent functionality.]] - rationale - gateway/tests/test_audit_export.py
- [[Test AuditStore functionality.]] - rationale - gateway/tests/test_audit_export.py
- [[Test audit store statistics.]] - rationale - gateway/tests/test_audit_export.py
- [[Test basic audit event creation.]] - rationale - gateway/tests/test_audit_export.py
- [[Test content hash computation.]] - rationale - gateway/tests/test_audit_export.py
- [[Test hash chain computation.]] - rationale - gateway/tests/test_audit_export.py
- [[Test hash chain maintains integrity.]] - rationale - gateway/tests/test_audit_export.py
- [[Test logging audit events.]] - rationale - gateway/tests/test_audit_export.py
- [[Test querying events with filters.]] - rationale - gateway/tests/test_audit_export.py
- [[TestAuditEvent]] - code - gateway/tests/test_audit_export.py
- [[TestAuditStore]] - code - gateway/tests/test_audit_export.py
- [[TestAuditStoreAnchoredVerify]] - code - gateway/tests/test_audit_export.py
- [[TestAuditStoreBotId]] - code - gateway/tests/test_audit_export.py
- [[TestAuditStoreConcurrentAppend]] - code - gateway/tests/test_audit_export.py
- [[TextIO]] - code - gateway/security/audit_export.py
- [[Two stores sharing one SQLite file (e.g. two workers) must not fork the chain.]] - rationale - gateway/tests/test_audit_export.py
- [[Verify per-bot filtering in AuditStore (v1.1.0 multi-bot support).]] - rationale - gateway/tests/test_audit_export.py
- [[Verify the integrity of an exported audit log.          Args             export]] - rationale - gateway/security/audit_export.py
- [[Verify the integrity of the hash chain.          The first examined row's prev_h]] - rationale - gateway/security/audit_store.py
- [[_assert_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[_chain_rows()]] - code - gateway/tests/test_audit_export.py
- [[audit_export.py]] - code - gateway/security/audit_export.py
- [[audit_store.py]] - code - gateway/security/audit_store.py
- [[test_audit_export.py]] - code - gateway/tests/test_audit_export.py
- [[verify_hash_chain(start_id=X) anchors on X's predecessor (SCRUM-204).]] - rationale - gateway/tests/test_audit_export.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SessionManager
SORT file.name ASC
```

## Connections to other communities
- 25 edges to [[_COMMUNITY_TrustManager]]
- 21 edges to [[_COMMUNITY__t()]]

## Top bridge nodes
- [[AuditEvent_1]] - degree 26, connects to 2 communities
- [[TestAuditStoreAnchoredVerify]] - degree 14, connects to 2 communities
- [[TestAuditStoreBotId]] - degree 13, connects to 2 communities
- [[test_audit_export.py]] - degree 12, connects to 2 communities
- [[TestAuditStore]] - degree 11, connects to 2 communities