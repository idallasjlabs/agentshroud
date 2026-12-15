---
type: community
members: 24
---

# _ctx

**Members:** 24 nodes

## Members
- [[dot-test_after_use_a_new_request_needs_a_new_approval()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_approved_executes_exactly_once()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_changed_args_are_denied()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_concurrent_redeem_executes_once()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_expired_is_denied()]] - code - gateway/tests/test_edge_approvals.py
- [[dot-test_first_call_returns_pending_ticket_and_notifies()]] - code - gateway/tests/test_edge_approvals.py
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
- [[TestCallback]] - code - gateway/tests/test_edge_approvals.py
- [[TestIdempotency]] - code - gateway/tests/test_edge_approvals.py
- [[TestNoApprovalNoExecution]] - code - gateway/tests/test_edge_approvals.py
- [[TestTicketBinding]] - code - gateway/tests/test_edge_approvals.py
- [[_ctx()]] - code - gateway/tests/test_edge_approvals.py
- [[_principal()]] - code - gateway/tests/test_edge_approvals.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_ctx
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_EdgeStore]]

## Top bridge nodes
- [[_ctx()]] - degree 20, connects to 1 community
- [[TestNoApprovalNoExecution]] - degree 10, connects to 1 community
- [[TestTicketBinding]] - degree 7, connects to 1 community
- [[TestIdempotency]] - degree 5, connects to 1 community
- [[TestCallback]] - degree 4, connects to 1 community
