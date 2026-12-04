---
type: community
members: 62
---

# test_edge_pipeline.py

**Members:** 62 nodes

## Members
- [[dot-__call__()_15]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-__init__()_230]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-__init__()_231]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-run()_12]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_api_key_scrubbed()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_approved_write_executes_once()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_auth_denial_is_audited_and_counted()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_bad_ticket_does_not_execute()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_benign_read_call_dispatches()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_canary_blocks_and_suspends()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_concurrency_cap()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_daily_call_budget()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_daily_delegation_budget()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_disabled_vendor_gets_nothing()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_disabled_vendor_listing_is_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_encoded_injection_blocked()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_escalation_ladder()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_extra_argument_rejected()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_garbage_token()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_injection_in_arguments_blocked()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_killed_vendor_listing_is_denied_and_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_lists_only_profile_tools()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_local_agent_tools_hidden_without_local_agent()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_monitor_mode_logs_but_allows_injection()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_oversized_response_denied()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_per_client_rate_limit()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_per_vendor_rate_limit_spans_clients()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_pii_blocks_in_block_mode()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_pii_redacted_in_redact_mode()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_principal_is_never_the_owner()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_rate_window_slides()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_recent_call_carries_vendor_and_timestamp()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_record_has_fr9_fields()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_successful_listing_writes_no_audit_row()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_tool_not_in_vendor_profile()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_unknown_tool_denied_and_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_unverifiable_token_listing_is_audited_without_identity()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_vendor_kill_denial_names_the_vendor()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_vendor_kill_switch()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_write_without_approval_never_executes()]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-test_writes_disabled_at_escalated()]] - code - gateway/tests/test_edge_pipeline.py
- [[Clock_1]] - code - gateway/tests/test_edge_pipeline.py
- [[Edge calls must not inherit the pipeline's owner exemption.]] - rationale - gateway/tests/test_edge_pipeline.py
- [[FakeFacade]] - code - gateway/tests/test_edge_pipeline.py
- [[TestAuditRecord]] - code - gateway/tests/test_edge_pipeline.py
- [[TestCommandCenterStats]] - code - gateway/tests/test_edge_pipeline.py
- [[TestMonitorMode_2]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT1ToolAbuse]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT2Exfiltration]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT3Writes]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT4AuthN]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT9Abuse]] - code - gateway/tests/test_edge_pipeline.py
- [[TestToolListing]] - code - gateway/tests/test_edge_pipeline.py
- [[_pct()]] - code - gateway/tests/test_edge_benchmark.py
- [[_profile()_2]] - code - gateway/tests/test_edge_pipeline.py
- [[_text()]] - code - gateway/tests/test_edge_pipeline.py
- [[_token()_1]] - code - gateway/tests/test_edge_pipeline.py
- [[slow()]] - code - gateway/tests/test_edge_pipeline.py
- [[test_edge_benchmark.py]] - code - gateway/tests/test_edge_benchmark.py
- [[test_edge_pipeline.py]] - code - gateway/tests/test_edge_pipeline.py
- [[test_edge_read_call_latency()]] - code - gateway/tests/test_edge_benchmark.py
- [[throttle → writes disabled → token revoked → vendor disabled, each audited.]] - rationale - gateway/tests/test_edge_pipeline.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_edge_pipelinepy
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 5 edges to [[_COMMUNITY_test_edge_e2e_sdk.py]]
- 4 edges to [[_COMMUNITY_call_pipeline.py]]
- 4 edges to [[_COMMUNITY_LockdownLevel]]
- 3 edges to [[_COMMUNITY_PIIConfig]]
- 2 edges to [[_COMMUNITY_CanaryTripwire]]
- 2 edges to [[_COMMUNITY_PromptGuard]]
- 2 edges to [[_COMMUNITY_test_mfa_guard.py]]
- 2 edges to [[_COMMUNITY_test_ws_e_rt2_inbound_encoding.py]]
- 1 edge to [[_COMMUNITY_ProgressiveLockdown]]
- 1 edge to [[_COMMUNITY_EdgeStore]]
- 1 edge to [[_COMMUNITY_AuditStore]]
- 1 edge to [[_COMMUNITY_AuditEvent]]

## Top bridge nodes
- [[test_edge_pipeline.py]] - degree 50, connects to 13 communities
- [[_profile()_2]] - degree 15, connects to 2 communities
- [[TestT9Abuse]] - degree 9, connects to 1 community
- [[TestT2Exfiltration]] - degree 7, connects to 1 community
- [[test_edge_benchmark.py]] - degree 5, connects to 1 community
