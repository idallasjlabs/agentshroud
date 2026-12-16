---
type: community
members: 20
---

# decide_approval

**Members:** 20 nodes

## Members
- [[dot-test_cookie_not_secure_on_http()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_status_returns_current_version()]] - code - gateway/tests/test_security_fixes.py
- [[Approve or reject a pending action Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Auth dependency that uses the app state config._3]] - rationale - gateway/ingest_api/routes/approval.py
- [[AuthRequired_2]] - code
- [[Cookie secure=False on HTTP requests]] - rationale - gateway/tests/test_security_fixes.py
- [[Dashboard cookie secure flag is dynamic based on request scheme]] - rationale - gateway/tests/test_security_fixes.py
- [[GET status should return current version]] - rationale - gateway/tests/test_security_fixes.py
- [[List all pending approval requests Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Request_2]] - code
- [[Submit an action for human approval Called by agents when attempting sensitive…]] - rationale - gateway/ingest_api/routes/approval.py
- [[TestDashboardSecureCookie]] - code - gateway/tests/test_security_fixes.py
- [[TestVersionConsistency]] - code - gateway/tests/test_security_fixes.py
- [[Version strings should be consistent across the codebase.]] - rationale - gateway/tests/test_security_fixes.py
- [[auth_dep()_3]] - code - gateway/ingest_api/routes/approval.py
- [[decide_approval()]] - code - gateway/ingest_api/routes/approval.py
- [[get_2]] - code
- [[list_pending_approvals()]] - code - gateway/ingest_api/routes/approval.py
- [[post_1]] - code
- [[submit_approval_request()]] - code - gateway/ingest_api/routes/approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/decide_approval
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_make_event]]
- 2 edges to [[_COMMUNITY_asyncio_3]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_test_main_simple.py]]

## Top bridge nodes
- [[decide_approval()]] - degree 7, connects to 3 communities
- [[submit_approval_request()]] - degree 7, connects to 3 communities
- [[list_pending_approvals()]] - degree 5, connects to 1 community
- [[auth_dep()_3]] - degree 4, connects to 1 community
- [[TestDashboardSecureCookie]] - degree 3, connects to 1 community
