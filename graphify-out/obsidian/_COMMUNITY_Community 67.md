---
type: community
members: 97
---

# Community 67

**Members:** 97 nodes

## Members
- [[.__init__()_74]] - code - gateway/security/audit_store.py
- [[._day()]] - code - gateway/tests/test_edge_pipeline.py
- [[._get_latest_hash()]] - code - gateway/security/audit_store.py
- [[._wire()]] - code - gateway/tests/test_edge_pipeline.py
- [[.audit_store()]] - code - gateway/tests/test_audit_export.py
- [[.audit_store()_1]] - code - gateway/tests/test_audit_export.py
- [[.close()_11]] - code - gateway/security/audit_store.py
- [[.get_recent_entries()]] - code - gateway/security/audit_store.py
- [[.get_stats()_14]] - code - gateway/security/audit_store.py
- [[.initialize()_3]] - code - gateway/security/audit_store.py
- [[.log_event()]] - code - gateway/security/audit_store.py
- [[.query_events()]] - code - gateway/security/audit_store.py
- [[.store()]] - code - gateway/tests/test_audit_export.py
- [[.test_api_key_scrubbed()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_approved_write_executes_once()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_auth_denial_is_audited_and_counted()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_bad_ticket_does_not_execute()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_benign_read_call_dispatches()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_canary_blocks_and_suspends()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_concurrency_cap()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_daily_call_budget()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_daily_delegation_budget()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_daily_vault_write_budget_is_separate()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_disabled_vendor_gets_nothing()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_disabled_vendor_listing_is_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_each_write_needs_an_approval_ticket()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_encoded_injection_blocked()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_escalation_ladder()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_event_to_dict_includes_bot_id()]] - code - gateway/tests/test_audit_export.py
- [[.test_extra_argument_rejected()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_garbage_token()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_injection_in_arguments_blocked()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_killed_vendor_listing_is_denied_and_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_lists_only_profile_tools()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_local_agent_tools_hidden_without_local_agent()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_log_event_default_bot_id_is_openclaw()]] - code - gateway/tests/test_audit_export.py
- [[.test_log_event_stores_bot_id()]] - code - gateway/tests/test_audit_export.py
- [[.test_migration_adds_bot_id_column()]] - code - gateway/tests/test_audit_export.py
- [[.test_monitor_mode_logs_but_allows_injection()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_oversized_response_denied()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_per_client_rate_limit()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_per_vendor_rate_limit_spans_clients()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_pii_blocks_in_block_mode()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_pii_redacted_in_redact_mode()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_principal_is_never_the_owner()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_query_events_bot_filter()]] - code - gateway/tests/test_audit_export.py
- [[.test_query_events_bot_filter_combined_with_severity()]] - code - gateway/tests/test_audit_export.py
- [[.test_rate_window_slides()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_reads_need_no_ticket()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_recent_call_carries_vendor_and_timestamp()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_record_has_fr9_fields()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_successful_listing_writes_no_audit_row()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_tool_not_in_vendor_profile()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_traversal_and_bad_slug_denied_by_schema()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_unknown_budget_fails_closed()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_unknown_tool_denied_and_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_unverifiable_token_listing_is_audited_without_identity()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_vault_tools_hidden_without_facade()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_vendor_kill_denial_names_the_vendor()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_vendor_kill_switch()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_write_without_approval_never_executes()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_writes_disabled_at_escalated()]] - code - gateway/tests/test_edge_pipeline.py
- [[AuditStore_1]] - code - gateway/security/audit_store.py
- [[Close the database connection._1]] - rationale - gateway/security/audit_store.py
- [[Create audit store with test data.]] - rationale - gateway/tests/test_audit_export.py
- [[Create in-memory audit store for testing.]] - rationale - gateway/tests/test_audit_export.py
- [[Edge calls must not inherit the pipeline's owner exemption.]] - rationale - gateway/tests/test_edge_pipeline.py
- [[Get audit store statistics.]] - rationale - gateway/security/audit_store.py
- [[Get the entry_hash of the most recent event for chain continuation.]] - rationale - gateway/security/audit_store.py
- [[Log a new audit event with hash chain integrity.          Args             bot_]] - rationale - gateway/security/audit_store.py
- [[Open the database, create the schema, and run column migrations.          Initia]] - rationale - gateway/security/audit_store.py
- [[Opening a pre-migration DB (no bot_id column) should auto-migrate.]] - rationale - gateway/tests/test_audit_export.py
- [[Path_9]] - code - gateway/security/audit_store.py
- [[Query audit events with optional filters.          Args             bot_id Whe]] - rationale - gateway/security/audit_store.py
- [[Return the most recent audit entries (alias for query_events with limit).]] - rationale - gateway/security/audit_store.py
- [[SQLite-backed audit event store with tamper-evident hash chain.]] - rationale - gateway/security/audit_store.py
- [[TestAuditRecord]] - code - gateway/tests/test_edge_pipeline.py
- [[TestAuditStoreBotId]] - code - gateway/tests/test_audit_export.py
- [[TestCommandCenterStats]] - code - gateway/tests/test_edge_pipeline.py
- [[TestMonitorMode]] - code - gateway/tests/test_edge_pipeline.py
- [[TestObsidianVaultWrites]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT1ToolAbuse]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT2Exfiltration]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT3Writes]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT4AuthN]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT9Abuse]] - code - gateway/tests/test_edge_pipeline.py
- [[TestToolListing]] - code - gateway/tests/test_edge_pipeline.py
- [[The real ObsidianVault facade behind the real pipeline (fake REST API, no networ]] - rationale - gateway/tests/test_edge_pipeline.py
- [[Verify per-bot filtering in AuditStore (v1.1.0 multi-bot support).]] - rationale - gateway/tests/test_audit_export.py
- [[_pct()]] - code - gateway/tests/test_edge_benchmark.py
- [[_profile()_1]] - code - gateway/tests/test_edge_pipeline.py
- [[_text()_1]] - code - gateway/tests/test_edge_pipeline.py
- [[_token()_1]] - code - gateway/tests/test_edge_pipeline.py
- [[test_edge_benchmark.py]] - code - gateway/tests/test_edge_benchmark.py
- [[test_edge_pipeline.py]] - code - gateway/tests/test_edge_pipeline.py
- [[test_edge_read_call_latency()]] - code - gateway/tests/test_edge_benchmark.py
- [[throttle → writes disabled → token revoked → vendor disabled, each audited.]] - rationale - gateway/tests/test_edge_pipeline.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_67
SORT file.name ASC
```

## Connections to other communities
- 53 edges to [[_COMMUNITY_Community 148]]
- 48 edges to [[_COMMUNITY_Community 1239]]
- 24 edges to [[_COMMUNITY_Community 88]]
- 24 edges to [[_COMMUNITY_Community 436]]
- 22 edges to [[_COMMUNITY_Community 226]]
- 13 edges to [[_COMMUNITY_Community 97]]
- 11 edges to [[_COMMUNITY_Community 0]]
- 11 edges to [[_COMMUNITY_Community 306]]
- 11 edges to [[_COMMUNITY_Community 54]]
- 11 edges to [[_COMMUNITY_Community 47]]
- 11 edges to [[_COMMUNITY_Community 278]]
- 5 edges to [[_COMMUNITY_Community 544]]
- 2 edges to [[_COMMUNITY_Community 109]]
- 2 edges to [[_COMMUNITY_Community 986]]
- 1 edge to [[_COMMUNITY_Community 101]]
- 1 edge to [[_COMMUNITY_Community 250]]
- 1 edge to [[_COMMUNITY_Community 2909]]

## Top bridge nodes
- [[test_edge_pipeline.py]] - degree 39, connects to 13 communities
- [[TestObsidianVaultWrites]] - degree 29, connects to 10 communities
- [[TestToolListing]] - degree 28, connects to 10 communities
- [[TestT1ToolAbuse]] - degree 27, connects to 10 communities
- [[TestT9Abuse]] - degree 27, connects to 10 communities