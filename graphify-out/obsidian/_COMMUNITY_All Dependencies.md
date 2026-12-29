---
type: community
members: 33
---

# All Dependencies.md

**Members:** 33 nodes

## Members
- [[.denials()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_client_secret_is_sealed_at_rest()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_code_bound_to_client()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_code_is_single_use()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_consent_view_shows_vendor_not_client_supplied_text()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_dcr_off_in_profile()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_disabled_vendor_cannot_register()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_expires_in_is_the_issued_lifetime_even_when_the_clock_ticks()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_failing_hook_never_breaks_the_refusal()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_foreign_resource_rejected()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_full_flow_issues_working_tokens()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_garbage_token_is_not_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_killed_access_token_is_reported_with_jti()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_killed_vendor_cannot_refresh()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_redirect_must_be_allowlisted()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_refresh_rotates_and_reuse_kills_family()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_refresh_token_survives_kill_and_works_after_unkill()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_refused_code_exchange_is_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_refused_refresh_is_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_requires_open_enrollment_window()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_revoke_access_token()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_revoke_refresh_token()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_vendor_without_redirects_cannot_register()]] - code - gateway/tests/test_edge_oauth.py
- [[.test_wrong_enrollment_code_and_attempt_limit()]] - code - gateway/tests/test_edge_oauth.py
- [[K1 rerun on prod a killed vendor whose access token had lapsed was refused at]] - rationale - gateway/tests/test_edge_oauth.py
- [[TestAuthorizeAndConsent]] - code - gateway/tests/test_edge_oauth.py
- [[TestKilledAuthIsAuditedAndRecoverable]] - code - gateway/tests/test_edge_oauth.py
- [[TestRefreshAndRevoke]] - code - gateway/tests/test_edge_oauth.py
- [[TestRegistration]] - code - gateway/tests/test_edge_oauth.py
- [[_client_info()]] - code - gateway/tests/test_edge_oauth.py
- [[_linked()]] - code - gateway/tests/test_edge_oauth.py
- [[_pkce()]] - code - gateway/tests/test_edge_oauth.py
- [[_profile()]] - code - gateway/tests/test_edge_oauth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/All_Dependenciesmd
SORT file.name ASC
```

## Connections to other communities
- 21 edges to [[_COMMUNITY__t()]]

## Top bridge nodes
- [[_linked()]] - degree 16, connects to 1 community
- [[TestKilledAuthIsAuditedAndRecoverable]] - degree 12, connects to 1 community
- [[_client_info()]] - degree 11, connects to 1 community
- [[TestAuthorizeAndConsent]] - degree 11, connects to 1 community
- [[TestRegistration]] - degree 10, connects to 1 community