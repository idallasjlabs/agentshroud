---
type: community
members: 29
---

# TestInteractiveApproval

**Members:** 29 nodes

## Members
- [[dot-__init__()_203]] - code - gateway/tests/test_egress_filter.py
- [[dot-log_event()_2]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_allow_is_not_persisted_to_audit_store()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_allowlisted_domain_still_prompts_when_approval_all_enabled()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_deny_is_persisted_to_audit_store()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_emits_egress_event_to_event_bus()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_unknown_domain_allowed_when_approved()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_unknown_domain_denied_when_denied()]] - code - gateway/tests/test_egress_filter.py
- [[EgressFilter must NOT notify when domain is allowed.]] - rationale - gateway/tests/test_egress_filter.py
- [[EgressFilter must call notifier when blocking an unknown domain.]] - rationale - gateway/tests/test_egress_filter.py
- [[FakeAuditStore]] - code - gateway/tests/test_egress_filter.py
- [[Interactive egress approval flow (allow once  deny).]] - rationale - gateway/tests/test_egress_filter.py
- [[Only DENY decisions are persisted to the tamper-evident audit store. ALLOW…]] - rationale - gateway/tests/test_egress_filter.py
- [[TestAuditStorePersistence]] - code - gateway/tests/test_egress_filter.py
- [[TestInteractiveApproval]] - code - gateway/tests/test_egress_filter.py
- [[__init__()_21]] - code - gateway/tests/test_egress_filter.py
- [[__init__()_22]] - code - gateway/tests/test_egress_filter.py
- [[asyncio_81]] - code
- [[emit()_8]] - code - gateway/tests/test_egress_filter.py
- [[get_pending_requests()_2]] - code - gateway/tests/test_egress_filter.py
- [[get_pending_requests()_3]] - code - gateway/tests/test_egress_filter.py
- [[get_pending_requests()_4]] - code - gateway/tests/test_egress_filter.py
- [[notify_pending()]] - code - gateway/tests/test_egress_filter.py
- [[notify_pending()_1]] - code - gateway/tests/test_egress_filter.py
- [[request_approval()]] - code - gateway/tests/test_egress_filter.py
- [[request_approval()_1]] - code - gateway/tests/test_egress_filter.py
- [[request_approval()_2]] - code - gateway/tests/test_egress_filter.py
- [[test_egress_filter_no_notification_on_allow()]] - code - gateway/tests/test_egress_filter.py
- [[test_egress_filter_notifies_on_deny()]] - code - gateway/tests/test_egress_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestInteractiveApproval
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_EgressFilter]]
- 7 edges to [[_COMMUNITY__make_filter]]
- 3 edges to [[_COMMUNITY_make_proxy]]
- 2 edges to [[_COMMUNITY_EgressPolicy]]
- 1 edge to [[_COMMUNITY_ApprovalMode]]

## Top bridge nodes
- [[TestInteractiveApproval]] - degree 10, connects to 3 communities
- [[test_egress_filter_no_notification_on_allow()]] - degree 7, connects to 3 communities
- [[test_egress_filter_notifies_on_deny()]] - degree 7, connects to 3 communities
- [[TestAuditStorePersistence]] - degree 7, connects to 2 communities
- [[dot-test_allowlisted_domain_still_prompts_when_approval_all_enabled()]] - degree 7, connects to 2 communities
