---
type: community
members: 84
---

# EdgeCallPipeline

**Members:** 84 nodes

## Members
- [[dot-__init__()_121]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-__init__()_122]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-__init__()_123]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_alert()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_authenticate()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_card()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-_check_limits()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_count_denial()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_idem_key()]] - code - gateway/inbound_edge/approvals.py
- [[dot-_p0()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_record()_1]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_scrub()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_status()]] - code - gateway/inbound_edge/approvals.py
- [[dot-_strike()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_visible_tools()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-call_tool()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-hit()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-list_tools()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-principal_id()]] - code - gateway/inbound_edge/edge_jwt.py
- [[dot-record_auth_denial()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-redeem()]] - code - gateway/inbound_edge/approvals.py
- [[dot-request()_1]] - code - gateway/inbound_edge/approvals.py
- [[dot-run()_5]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-test_after_use_a_new_request_needs_a_new_approval()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_approved_executes_exactly_once()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_card_has_no_field_for_agent_prose()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_card_snapshot()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_changed_args_are_denied()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_concurrent_redeem_executes_once()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_expired_is_denied()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_first_call_returns_pending_ticket_and_notifies()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_large_args_truncated_with_full_hash()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_markup_cannot_break_out_of_the_card()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_non_owner_button_ignored()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_one_approval_cannot_run_twice_via_two_tickets()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_other_client_cannot_use_ticket()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_other_tool_cannot_use_ticket()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_owner_button_approves()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_queue_timeout_is_deny()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_rejected_is_denied()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_repeat_request_reuses_the_pending_approval()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_ticket_is_excluded_from_args_hash()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_unapproved_ticket_is_pending_not_executed()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_unknown_request_and_garbage()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_unknown_ticket()]] - code - gateway/tests/test_edge_approvals.py
- [[Any_48]] - code
- [[Any_49]] - code
- [[ApprovalContext]] - code - gateway/inbound_edge/approvals.py
- [[ApprovalDenied]] - code - gateway/inbound_edge/approvals.py
- [[ApprovalPending]] - code - gateway/inbound_edge/approvals.py
- [[Audit an OAuth-layer refusal of an identified vendor…]] - rationale - gateway/inbound_edge/call_pipeline.py
- [[Authorise exactly one execution, or raise. Never returns on a bad ticket.]] - rationale - gateway/inbound_edge/approvals.py
- [[CallContext]] - code - gateway/inbound_edge/call_pipeline.py
- [[EdgeCallPipeline]] - code - gateway/inbound_edge/call_pipeline.py
- [[EdgePrincipal]] - code - gateway/inbound_edge/edge_jwt.py
- [[Exception_11]] - code
- [[Exception_12]] - code
- [[Facade]] - code - gateway/inbound_edge/call_pipeline.py
- [[Hash of the canonical arguments, excluding the ticket itself.]] - rationale - gateway/inbound_edge/approvals.py
- [[Namespaced identity used by every downstream module. Never an owner ID.]] - rationale - gateway/inbound_edge/edge_jwt.py
- [[PendingApproval]] - code - gateway/inbound_edge/approvals.py
- [[Plain-text card (no parse mode, so nothing in the args can format it).]] - rationale - gateway/inbound_edge/approvals.py
- [[Protocol_1]] - code
- [[Queue (or re-use) the approval for this exact call and issue a ticket.]] - rationale - gateway/inbound_edge/approvals.py
- [[Sliding one-minute window counter keyed by principal or vendor.]] - rationale - gateway/inbound_edge/call_pipeline.py
- [[T5 the owner sees raw arguments and their hash — never agent-written prose.]] - rationale - gateway/tests/test_edge_approvals.py
- [[TestApprovalCard]] - code - gateway/tests/test_edge_approvals.py
- [[TestCallback]] - code - gateway/tests/test_edge_approvals.py
- [[TestIdempotency]] - code - gateway/tests/test_edge_approvals.py
- [[TestNoApprovalNoExecution]] - code - gateway/tests/test_edge_approvals.py
- [[TestTicketBinding]] - code - gateway/tests/test_edge_approvals.py
- [[The owner has not decided yet. Not an error for the caller — try again later.]] - rationale - gateway/inbound_edge/approvals.py
- [[The ticket cannot authorise this call. ``str(exc)`` is safe to return.]] - rationale - gateway/inbound_edge/approvals.py
- [[There is no summaryjustification input to render_card at all.]] - rationale - gateway/tests/test_edge_approvals.py
- [[_Denied]] - code - gateway/inbound_edge/call_pipeline.py
- [[_Window]] - code - gateway/inbound_edge/call_pipeline.py
- [[_ctx()]] - code - gateway/tests/test_edge_approvals.py
- [[_iso()]] - code - gateway/inbound_edge/approvals.py
- [[_principal()]] - code - gateway/tests/test_edge_approvals.py
- [[_rank()]] - code - gateway/inbound_edge/call_pipeline.py
- [[_result()]] - code - gateway/inbound_edge/call_pipeline.py
- [[_string_leaves()]] - code - gateway/inbound_edge/call_pipeline.py
- [[args_sha256()]] - code - gateway/inbound_edge/approvals.py
- [[render_card()]] - code - gateway/inbound_edge/approvals.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EdgeCallPipeline
SORT file.name ASC
```

## Connections to other communities
- 41 edges to [[_COMMUNITY_EdgeStore]]
- 14 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 4 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 2 edges to [[_COMMUNITY_LockdownLevel]]
- 2 edges to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]

## Top bridge nodes
- [[dot-request()_1]] - degree 12, connects to 4 communities
- [[args_sha256()]] - degree 12, connects to 3 communities
- [[EdgeCallPipeline]] - degree 28, connects to 2 communities
- [[EdgePrincipal]] - degree 15, connects to 2 communities
- [[ApprovalContext]] - degree 12, connects to 2 communities
