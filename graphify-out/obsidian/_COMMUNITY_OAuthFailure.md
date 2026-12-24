---
type: community
members: 65
---

# OAuthFailure

**Members:** 65 nodes

## Members
- [[dot-__init__()_87]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-_denied()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-_issue()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-_profile()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-_refuse_if_killed()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-_say()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-_vendor_of()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-authorize()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-consent_submit()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-consent_view()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-denials()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-exchange_authorization_code()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-exchange_refresh_token()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-get_client()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-load_access_token()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-load_authorization_code()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-load_refresh_token()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-register_client()]] - code - gateway/inbound_edge/oauth_service.py
- [[dot-test_client_secret_is_sealed_at_rest()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_code_bound_to_client()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_code_is_single_use()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_consent_view_shows_vendor_not_client_supplied_text()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_dcr_off_in_profile()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_disabled_vendor_cannot_register()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_expires_in_is_the_issued_lifetime_even_when_the_clock_ticks()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_failing_hook_never_breaks_the_refusal()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_foreign_resource_rejected()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_full_flow_issues_working_tokens()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_garbage_token_is_not_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_killed_access_token_is_reported_with_jti()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_killed_vendor_cannot_refresh()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_redirect_must_be_allowlisted()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_refresh_rotates_and_reuse_kills_family()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_refresh_token_survives_kill_and_works_after_unkill()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_refused_code_exchange_is_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_refused_refresh_is_reported()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_requires_open_enrollment_window()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_revoke_access_token()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_revoke_refresh_token()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_vendor_without_redirects_cannot_register()]] - code - gateway/tests/test_edge_oauth.py
- [[dot-test_wrong_enrollment_code_and_attempt_limit()]] - code - gateway/tests/test_edge_oauth.py
- [[Any_31]] - code
- [[Any_32]] - code
- [[Exception_12]] - code
- [[JSONResponse]] - code
- [[K1 rerun on prod a killed vendor whose access token had lapsed was refused at…]] - rationale - gateway/tests/test_edge_oauth.py
- [[Maps onto an RFC 6749  7591 error code at the HTTP layer.]] - rationale - gateway/inbound_edge/oauth_service.py
- [[OAuthFailure]] - code - gateway/inbound_edge/oauth_service.py
- [[Request_4]] - code
- [[TestAuthorizeAndConsent]] - code - gateway/tests/test_edge_oauth.py
- [[TestKilledAuthIsAuditedAndRecoverable]] - code - gateway/tests/test_edge_oauth.py
- [[TestRefreshAndRevoke]] - code - gateway/tests/test_edge_oauth.py
- [[TestRegistration]] - code - gateway/tests/test_edge_oauth.py
- [[_client_info()]] - code - gateway/tests/test_edge_oauth.py
- [[_edge()]] - code - gateway/inbound_edge/routes.py
- [[_linked()]] - code - gateway/tests/test_edge_oauth.py
- [[_methods()]] - code - gateway/inbound_edge/routes.py
- [[_pkce()]] - code - gateway/tests/test_edge_oauth.py
- [[boom()_4]] - code - gateway/tests/test_edge_oauth.py
- [[edge_rpc()]] - code - gateway/inbound_edge/routes.py
- [[fixture_52]] - code
- [[hook()]] - code - gateway/tests/test_edge_oauth.py
- [[keys()]] - code - gateway/inbound_edge/routes.py
- [[post_1]] - code
- [[routes.py]] - code - gateway/inbound_edge/routes.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/OAuthFailure
SORT file.name ASC
```

## Connections to other communities
- 33 edges to [[_COMMUNITY_EdgeStore]]
- 3 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_fastapi]]

## Top bridge nodes
- [[routes.py]] - degree 10, connects to 4 communities
- [[OAuthFailure]] - degree 20, connects to 2 communities
- [[_linked()]] - degree 16, connects to 1 community
- [[_client_info()]] - degree 11, connects to 1 community
- [[Any_31]] - degree 11, connects to 1 community
