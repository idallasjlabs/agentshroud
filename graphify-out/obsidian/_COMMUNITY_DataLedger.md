---
type: community
members: 79
---

# DataLedger

**Members:** 79 nodes

## Members
- [[dot-__init__()_123]] - code - gateway/ingest_api/ledger.py
- [[dot-_hash_content()]] - code - gateway/ingest_api/ledger.py
- [[dot-close()_13]] - code - gateway/ingest_api/ledger.py
- [[dot-delete_entry()]] - code - gateway/ingest_api/ledger.py
- [[dot-enforce_retention()]] - code - gateway/ingest_api/ledger.py
- [[dot-get_entry()]] - code - gateway/ingest_api/ledger.py
- [[dot-get_stats()_11]] - code - gateway/ingest_api/ledger.py
- [[dot-initialize()_2]] - code - gateway/ingest_api/ledger.py
- [[dot-ledger()]] - code - gateway/tests/test_performance.py
- [[dot-ledger()_1]] - code - gateway/tests/test_performance.py
- [[dot-query()]] - code - gateway/ingest_api/ledger.py
- [[dot-record()_2]] - code - gateway/ingest_api/ledger.py
- [[dot-test_1000_entries_under_5s()]] - code - gateway/tests/test_performance.py
- [[dot-test_query_after_1000_entries()]] - code - gateway/tests/test_performance.py
- [[Any_45]] - code
- [[Async SQLite-backed data ledger Records all content forwarded through the…]] - rationale - gateway/ingest_api/ledger.py
- [[Audit Chain Verification Tests — integrity, tamper detection, concurrency.]] - rationale - gateway/tests/test_audit_chain.py
- [[Audit chain 1000 entries in  5s.]] - rationale - gateway/tests/test_performance.py
- [[CI has no real agentshroud.yaml (gitignored, per-deployment secret config) —…]] - rationale - gateway/tests/conftest.py
- [[Close database connection]] - rationale - gateway/ingest_api/ledger.py
- [[Create a FastAPI TestClient with test configuration Note This doesn't…]] - rationale - gateway/tests/conftest.py
- [[Create a PIISanitizer instance for testing]] - rationale - gateway/tests/conftest.py
- [[Create a new ledger entry Args source Source identifier (shortcut,…]] - rationale - gateway/ingest_api/ledger.py
- [[Create a test configuration Uses regex fallback for PII (no spaCy model…]] - rationale - gateway/tests/conftest.py
- [[Create an initialized in-memory ledger for testing Yields the ledger, then…]] - rationale - gateway/tests/conftest.py
- [[Create database, tables, and run initial cleanup Must be called before using…]] - rationale - gateway/ingest_api/ledger.py
- [[Data ledger configuration]] - rationale - gateway/ingest_api/config.py
- [[DataLedger]] - code - gateway/ingest_api/ledger.py
- [[Delete entries older than retention_days Returns Number of entries deleted]] - rationale - gateway/ingest_api/ledger.py
- [[Fetch a single ledger entry by ID Args entry_id Entry UUID Returns…]] - rationale - gateway/ingest_api/ledger.py
- [[Forget this' - permanently delete a ledger entry Implements right to erasure.…_1]] - rationale - gateway/ingest_api/ledger.py
- [[Get aggregate statistics Returns Dictionary with total entries, by source, etc.]] - rationale - gateway/ingest_api/ledger.py
- [[LedgerConfig]] - code - gateway/ingest_api/config.py
- [[LedgerEntry]] - code - gateway/ingest_api/models.py
- [[LedgerQueryResponse]] - code - gateway/ingest_api/models.py
- [[Paginated ledger query results]] - rationale - gateway/ingest_api/models.py
- [[Query ledger entries with pagination and filters Args page Page number…]] - rationale - gateway/ingest_api/ledger.py
- [[Query performance after 1000 entries.]] - rationale - gateway/tests/test_performance.py
- [[Re-initializing must not orphan the first aiosqlite connection. aiosqlite…_1]] - rationale - gateway/tests/test_ledger.py
- [[Return Authorization headers with test token]] - rationale - gateway/tests/conftest.py
- [[SHA-256 hash of content string Args content Text to hash Returns Hexadecimal…]] - rationale - gateway/ingest_api/ledger.py
- [[Single entry from the data ledger]] - rationale - gateway/ingest_api/models.py
- [[Store configuration Actual database connection created in initialize(). Args…]] - rationale - gateway/ingest_api/ledger.py
- [[Test creating a ledger entry]] - rationale - gateway/tests/test_ledger.py
- [[Test deleting a ledger entry]] - rationale - gateway/tests/test_ledger.py
- [[Test deleting a non-existent entry]] - rationale - gateway/tests/test_ledger.py
- [[Test ledger query with source filter]] - rationale - gateway/tests/test_ledger.py
- [[Test paginated ledger query]] - rationale - gateway/tests/test_ledger.py
- [[Test querying ledger with forwarded_to filter]] - rationale - gateway/tests/test_ledger.py
- [[Test querying ledger with time range filters]] - rationale - gateway/tests/test_ledger.py
- [[Test retrieving a ledger entry by ID]] - rationale - gateway/tests/test_ledger.py
- [[Test stats calculation]] - rationale - gateway/tests/test_ledger.py
- [[TestAuditChainPerformance]] - code - gateway/tests/test_performance.py
- [[Tests for data ledger]] - rationale - gateway/tests/test_ledger.py
- [[Write 1000 audit entries in under 5 seconds.]] - rationale - gateway/tests/test_performance.py
- [[_ensure_agentshroud_config_resolvable()]] - code - gateway/tests/conftest.py
- [[asyncio_46]] - code
- [[auth_headers()]] - code - gateway/tests/conftest.py
- [[conftest.py]] - code - gateway/tests/conftest.py
- [[fixture_80]] - code
- [[fixture_81]] - code
- [[ledger()_2]] - code - gateway/tests/test_audit_chain.py
- [[ledger.py]] - code - gateway/ingest_api/ledger.py
- [[sanitizer()_3]] - code - gateway/tests/conftest.py
- [[test_audit_chain.py]] - code - gateway/tests/test_audit_chain.py
- [[test_client()]] - code - gateway/tests/conftest.py
- [[test_config()]] - code - gateway/tests/conftest.py
- [[test_delete_entry()]] - code - gateway/tests/test_ledger.py
- [[test_delete_nonexistent()]] - code - gateway/tests/test_ledger.py
- [[test_get_entry()]] - code - gateway/tests/test_ledger.py
- [[test_get_stats()_2]] - code - gateway/tests/test_ledger.py
- [[test_initialize_is_idempotent()_1]] - code - gateway/tests/test_ledger.py
- [[test_ledger()]] - code - gateway/tests/conftest.py
- [[test_ledger.py]] - code - gateway/tests/test_ledger.py
- [[test_query_ledger()]] - code - gateway/tests/test_ledger.py
- [[test_query_with_filter()]] - code - gateway/tests/test_ledger.py
- [[test_query_with_forwarded_to_filter()]] - code - gateway/tests/test_ledger.py
- [[test_query_with_time_filters()]] - code - gateway/tests/test_ledger.py
- [[test_record_entry()]] - code - gateway/tests/test_ledger.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/DataLedger
SORT file.name ASC
```

## Connections to other communities
- 38 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 13 edges to [[_COMMUNITY_PIISanitizer]]
- 7 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 6 edges to [[_COMMUNITY_asyncio_2]]
- 6 edges to [[_COMMUNITY_test_security_integration.py]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_app]]
- 1 edge to [[_COMMUNITY_aiosqlite]]

## Top bridge nodes
- [[ledger.py]] - degree 15, connects to 6 communities
- [[conftest.py]] - degree 18, connects to 5 communities
- [[DataLedger]] - degree 40, connects to 4 communities
- [[LedgerConfig]] - degree 32, connects to 3 communities
- [[test_config()]] - degree 8, connects to 3 communities
