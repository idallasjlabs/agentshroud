---
type: community
members: 55
---

# Community 96

**Members:** 55 nodes

## Members
- [[.test_api_key_scrubbed()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_approved_write_executes_once()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_auth_denial_is_audited_and_counted()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_bad_ticket_does_not_execute()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_benign_read_call_dispatches()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_canary_blocks_and_suspends()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_concurrency_cap()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_daily_call_budget()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_daily_delegation_budget()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_disabled_vendor_gets_nothing()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_disabled_vendor_listing_is_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_encoded_injection_blocked()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_escalation_ladder()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_extra_argument_rejected()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_garbage_token()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_injection_in_arguments_blocked()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_killed_vendor_listing_is_denied_and_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_lists_only_profile_tools()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_local_agent_tools_hidden_without_local_agent()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_monitor_mode_logs_but_allows_injection()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_oversized_response_denied()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_per_client_rate_limit()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_per_vendor_rate_limit_spans_clients()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_pii_blocks_in_block_mode()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_pii_redacted_in_redact_mode()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_principal_is_never_the_owner()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_rate_window_slides()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_recent_call_carries_vendor_and_timestamp()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_record_has_fr9_fields()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_successful_listing_writes_no_audit_row()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_tool_not_in_vendor_profile()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_unknown_tool_denied_and_audited()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_unverifiable_token_listing_is_audited_without_identity()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_vendor_kill_denial_names_the_vendor()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_vendor_kill_switch()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_write_without_approval_never_executes()]] - code - gateway/tests/test_edge_pipeline.py
- [[.test_writes_disabled_at_escalated()]] - code - gateway/tests/test_edge_pipeline.py
- [[Edge calls must not inherit the pipeline's owner exemption.]] - rationale - gateway/tests/test_edge_pipeline.py
- [[TestAuditRecord]] - code - gateway/tests/test_edge_pipeline.py
- [[TestCommandCenterStats]] - code - gateway/tests/test_edge_pipeline.py
- [[TestMonitorMode]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT1ToolAbuse]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT2Exfiltration]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT3Writes]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT4AuthN]] - code - gateway/tests/test_edge_pipeline.py
- [[TestT9Abuse]] - code - gateway/tests/test_edge_pipeline.py
- [[TestToolListing]] - code - gateway/tests/test_edge_pipeline.py
- [[_pct()]] - code - gateway/tests/test_edge_benchmark.py
- [[_profile()]] - code - gateway/tests/test_edge_pipeline.py
- [[_text()]] - code - gateway/tests/test_edge_pipeline.py
- [[_token()]] - code - gateway/tests/test_edge_pipeline.py
- [[slow()]] - code - gateway/tests/test_edge_pipeline.py
- [[test_edge_benchmark.py]] - code - gateway/tests/test_edge_benchmark.py
- [[test_edge_read_call_latency()]] - code - gateway/tests/test_edge_benchmark.py
- [[throttle → writes disabled → token revoked → vendor disabled, each audited.]] - rationale - gateway/tests/test_edge_pipeline.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_96
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_Community 0]]
- 2 edges to [[_COMMUNITY_Community 459]]
- 1 edge to [[_COMMUNITY_Community 3]]

## Top bridge nodes
- [[_profile()]] - degree 15, connects to 2 communities
- [[TestT9Abuse]] - degree 9, connects to 2 communities
- [[TestT2Exfiltration]] - degree 7, connects to 2 communities
- [[_token()]] - degree 37, connects to 1 community
- [[_text()]] - degree 16, connects to 1 community