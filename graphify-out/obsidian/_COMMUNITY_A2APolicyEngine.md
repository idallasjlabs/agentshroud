---
type: community
members: 65
---

# A2APolicyEngine

**Members:** 65 nodes

## Members
- [[.__init__()_21]] - code - gateway/inbound_edge/oauth_service.py
- [[._denied()]] - code - gateway/inbound_edge/oauth_service.py
- [[._issue()]] - code - gateway/inbound_edge/oauth_service.py
- [[._profile()]] - code - gateway/inbound_edge/oauth_service.py
- [[._refuse_if_killed()]] - code - gateway/inbound_edge/oauth_service.py
- [[._say()]] - code - gateway/inbound_edge/oauth_service.py
- [[._vendor_of()]] - code - gateway/inbound_edge/oauth_service.py
- [[.authorize()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[.consent_submit()]] - code - gateway/inbound_edge/oauth_service.py
- [[.consent_view()]] - code - gateway/inbound_edge/oauth_service.py
- [[.denials()]] - code - gateway/tests/test_edge_oauth.py
- [[.exchange_authorization_code()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[.exchange_refresh_token()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[.get_client()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[.load_access_token()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[.load_authorization_code()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[.load_refresh_token()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[.register_client()_1]] - code - gateway/inbound_edge/oauth_service.py
- [[.revoke_token()_1]] - code - gateway/inbound_edge/oauth_service.py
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
- [[Any_11]] - code - gateway/inbound_edge/oauth_service.py
- [[Any_12]] - code - gateway/inbound_edge/routes.py
- [[EdgeOAuthService]] - code - gateway/inbound_edge/oauth_service.py
- [[JSONResponse]] - code - gateway/inbound_edge/routes.py
- [[K1 rerun on prod a killed vendor whose access token had lapsed was refused at]] - rationale - gateway/tests/test_edge_oauth.py
- [[Maps onto an RFC 6749  7591 error code at the HTTP layer.]] - rationale - gateway/inbound_edge/oauth_service.py
- [[OAuthFailure]] - code - gateway/inbound_edge/oauth_service.py
- [[Request_1]] - code - gateway/inbound_edge/routes.py
- [[TestAuthorizeAndConsent]] - code - gateway/tests/test_edge_oauth.py
- [[TestKilledAuthIsAuditedAndRecoverable]] - code - gateway/tests/test_edge_oauth.py
- [[TestRefreshAndRevoke]] - code - gateway/tests/test_edge_oauth.py
- [[TestRegistration]] - code - gateway/tests/test_edge_oauth.py
- [[_client_info()]] - code - gateway/tests/test_edge_oauth.py
- [[_edge()]] - code - gateway/inbound_edge/routes.py
- [[_linked()]] - code - gateway/tests/test_edge_oauth.py
- [[_methods()]] - code - gateway/inbound_edge/routes.py
- [[_pkce()]] - code - gateway/tests/test_edge_oauth.py
- [[_profile()]] - code - gateway/tests/test_edge_oauth.py
- [[edge_rpc()]] - code - gateway/inbound_edge/routes.py
- [[oauth_service.py]] - code - gateway/inbound_edge/oauth_service.py
- [[routes.py]] - code - gateway/inbound_edge/routes.py
- [[svc()_1]] - code - gateway/tests/test_edge_oauth.py
- [[test_edge_oauth.py]] - code - gateway/tests/test_edge_oauth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/A2APolicyEngine
SORT file.name ASC
```

## Connections to other communities
- 19 edges to [[_COMMUNITY__t()]]
- 7 edges to [[_COMMUNITY_._run_and_read()]]
- 3 edges to [[_COMMUNITY_MCPInspector]]
- 1 edge to [[_COMMUNITY__w()]]
- 1 edge to [[_COMMUNITY_agentshroud-ieee-paper]]
- 1 edge to [[_COMMUNITY_TestProcScans]]
- 1 edge to [[_COMMUNITY_main.rs]]
- 1 edge to [[_COMMUNITY_Community 2909]]

## Top bridge nodes
- [[EdgeOAuthService]] - degree 36, connects to 4 communities
- [[svc()_1]] - degree 7, connects to 4 communities
- [[OAuthFailure]] - degree 23, connects to 2 communities
- [[Any_11]] - degree 14, connects to 1 community
- [[TestKilledAuthIsAuditedAndRecoverable]] - degree 12, connects to 1 community