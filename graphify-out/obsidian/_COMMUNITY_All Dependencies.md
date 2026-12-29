---
type: community
members: 21
---

# All Dependencies.md

**Members:** 21 nodes

## Members
- [[.denials()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_code_bound_to_client()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_code_is_single_use()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_expires_in_is_the_issued_lifetime_even_when_the_clock_ticks()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_failing_hook_never_breaks_the_refusal()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_foreign_resource_rejected()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_full_flow_issues_working_tokens()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_garbage_token_is_not_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_killed_access_token_is_reported_with_jti()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_killed_vendor_cannot_refresh()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_refresh_rotates_and_reuse_kills_family()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_refresh_token_survives_kill_and_works_after_unkill()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_refused_code_exchange_is_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_refused_refresh_is_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_revoke_access_token()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_revoke_refresh_token()]] - code - gateway/tests/test_edge_oauth.py
- [[K1 rerun on prod a killed vendor whose access token had lapsed was refused at]] - rationale - gateway/tests/test_edge_oauth.py
- [[TestAuthorizeAndConsent]] - code - gateway/tests/test_edge_oauth.py
- [[TestKilledAuthIsAuditedAndRecoverable]] - code - gateway/tests/test_edge_oauth.py
- [[TestRefreshAndRevoke]] - code - gateway/tests/test_edge_oauth.py
- [[_linked()]] - code - gateway/tests/test_edge_oauth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/All_Dependenciesmd
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_AgentShroud v1.2.0 Master Plan]]
- 6 edges to [[_COMMUNITY_A2APolicyEngine]]
- 3 edges to [[_COMMUNITY__t()]]

## Top bridge nodes
- [[TestKilledAuthIsAuditedAndRecoverable]] - degree 12, connects to 3 communities
- [[TestAuthorizeAndConsent]] - degree 11, connects to 3 communities
- [[TestRefreshAndRevoke]] - degree 8, connects to 3 communities
- [[_linked()]] - degree 16, connects to 1 community
- [[.test_foreign_resource_rejected()]] - degree 2, connects to 1 community