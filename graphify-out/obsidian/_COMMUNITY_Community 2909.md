---
type: community
members: 85
---

# Community 2909

**Members:** 85 nodes

## Members
- [[.__init__()_26]] - code - gateway/inbound_edge/store.py
- [[._one()]] - code - gateway/inbound_edge/store.py
- [[.add_client()]] - code - gateway/inbound_edge/store.py
- [[.add_ticket()]] - code - gateway/inbound_edge/store.py
- [[.approval_for_ticket()]] - code - gateway/inbound_edge/store.py
- [[.close()_6]] - code - gateway/inbound_edge/store.py
- [[.consume_approval()]] - code - gateway/inbound_edge/store.py
- [[.consume_enrollment()]] - code - gateway/inbound_edge/store.py
- [[.db()]] - code - gateway/inbound_edge/store.py
- [[.denials()]] - code - gateway/tests/test_edge_oauth.py
- [[.enrollment_window_vendor()]] - code - gateway/inbound_edge/store.py
- [[.get_client()_2]] - code - gateway/inbound_edge/store.py
- [[.has_jti()]] - code - gateway/inbound_edge/store.py
- [[.jti_issued()]] - code - gateway/inbound_edge/store.py
- [[.kill()]] - code - gateway/inbound_edge/store.py
- [[.killed_reason()]] - code - gateway/inbound_edge/store.py
- [[.list_clients()]] - code - gateway/inbound_edge/store.py
- [[.list_kills()]] - code - gateway/inbound_edge/store.py
- [[.open_approval_for()]] - code - gateway/inbound_edge/store.py
- [[.open_enrollment()]] - code - gateway/inbound_edge/store.py
- [[.peek_code()]] - code - gateway/inbound_edge/store.py
- [[.peek_pending()]] - code - gateway/inbound_edge/store.py
- [[.peek_refresh()]] - code - gateway/inbound_edge/store.py
- [[.put_approval()]] - code - gateway/inbound_edge/store.py
- [[.put_code()]] - code - gateway/inbound_edge/store.py
- [[.put_pending()]] - code - gateway/inbound_edge/store.py
- [[.put_refresh()]] - code - gateway/inbound_edge/store.py
- [[.record_jti()]] - code - gateway/inbound_edge/store.py
- [[.revoke_refresh_family()]] - code - gateway/inbound_edge/store.py
- [[.rotate_refresh()]] - code - gateway/inbound_edge/store.py
- [[.take_code()]] - code - gateway/inbound_edge/store.py
- [[.take_pending()]] - code - gateway/inbound_edge/store.py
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
- [[.unkill()]] - code - gateway/inbound_edge/store.py
- [[AES-256 key for sealing client secrets, derived from the gateway-only signing ke]] - rationale - gateway/inbound_edge/oauth_service.py
- [[Any_14]] - code - gateway/inbound_edge/store.py
- [[Async SQLite store. One instance per gateway process.]] - rationale - gateway/inbound_edge/store.py
- [[Atomically mark an approval used. True for exactly one caller.]] - rationale - gateway/inbound_edge/store.py
- [[Connection]] - code - gateway/inbound_edge/store.py
- [[Consume a refresh token. Reuse of a consumed token revokes its family.]] - rationale - gateway/inbound_edge/store.py
- [[EdgeStore_4]] - code - gateway/inbound_edge/store.py
- [[K1 rerun on prod a killed vendor whose access token had lapsed was refused at]] - rationale - gateway/tests/test_edge_oauth.py
- [[Mint a one-time code the owner types on the consent page. Returned once.]] - rationale - gateway/inbound_edge/store.py
- [[Path_2]] - code - gateway/inbound_edge/store.py
- [[RFC 7009 revocation of a refresh token kills its whole family.]] - rationale - gateway/inbound_edge/store.py
- [[Return and delete an unexpired code. A second call returns None.]] - rationale - gateway/inbound_edge/store.py
- [[TestAuthorizeAndConsent]] - code - gateway/tests/test_edge_oauth.py
- [[TestKilledAuthIsAuditedAndRecoverable]] - code - gateway/tests/test_edge_oauth.py
- [[TestRefreshAndRevoke]] - code - gateway/tests/test_edge_oauth.py
- [[TestRegistration]] - code - gateway/tests/test_edge_oauth.py
- [[The newest unconsumed, unexpired request_id for this idempotency key.]] - rationale - gateway/inbound_edge/store.py
- [[The vendor with an open (unused, unexpired) enrollment, if exactly one.]] - rationale - gateway/inbound_edge/store.py
- [[True exactly once for an unexpired code bound to ``vendor``; else None.]] - rationale - gateway/inbound_edge/store.py
- [[Whether ``jti`` was ever issued (and not yet purged) — guards a typo'd kill.]] - rationale - gateway/inbound_edge/store.py
- [[_client_info()]] - code - gateway/tests/test_edge_oauth.py
- [[_h()]] - code - gateway/inbound_edge/store.py
- [[_linked()]] - code - gateway/tests/test_edge_oauth.py
- [[_pkce()]] - code - gateway/tests/test_edge_oauth.py
- [[_profile()]] - code - gateway/tests/test_edge_oauth.py
- [[derive_seal_key()]] - code - gateway/inbound_edge/oauth_service.py
- [[store.py_1]] - code - gateway/inbound_edge/store.py
- [[svc()_1]] - code - gateway/tests/test_edge_oauth.py
- [[test_edge_oauth.py]] - code - gateway/tests/test_edge_oauth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_2909
SORT file.name ASC
```

## Connections to other communities
- 30 edges to [[_COMMUNITY_Community 198]]
- 4 edges to [[_COMMUNITY_Community 544]]
- 4 edges to [[_COMMUNITY_Community 1239]]
- 2 edges to [[_COMMUNITY_Community 71]]
- 1 edge to [[_COMMUNITY_Community 752]]

## Top bridge nodes
- [[EdgeStore_4]] - degree 52, connects to 4 communities
- [[test_edge_oauth.py]] - degree 16, connects to 2 communities
- [[derive_seal_key()]] - degree 8, connects to 2 communities
- [[TestKilledAuthIsAuditedAndRecoverable]] - degree 12, connects to 1 community
- [[TestAuthorizeAndConsent]] - degree 11, connects to 1 community