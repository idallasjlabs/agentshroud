---
type: community
members: 123
---

# EdgeStore

**Members:** 123 nodes

## Members
- [[dot-__call__()_8]] - code - gateway/tests/test_edge_jwt.py
- [[dot-__call__()_9]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-__init__()_115]] - code - gateway/inbound_edge/approvals.py
- [[dot-__init__()_116]] - code - gateway/inbound_edge/edge_jwt.py
- [[dot-__init__()_117]] - code - gateway/inbound_edge/edge_jwt.py
- [[dot-__init__()_118]] - code - gateway/inbound_edge/store.py
- [[dot-__init__()_119]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-__init__()_120]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-__init__()_121]] - code - gateway/tests/test_edge_jwt.py
- [[dot-__init__()_122]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-__init__()_123]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-_one()]] - code - gateway/inbound_edge/store.py
- [[dot-add_client()]] - code - gateway/inbound_edge/store.py
- [[dot-add_ticket()]] - code - gateway/inbound_edge/store.py
- [[dot-approval_for_ticket()]] - code - gateway/inbound_edge/store.py
- [[dot-close()_11]] - code - gateway/inbound_edge/service.py
- [[dot-close()_12]] - code - gateway/inbound_edge/store.py
- [[dot-consume_approval()]] - code - gateway/inbound_edge/store.py
- [[dot-consume_enrollment()]] - code - gateway/inbound_edge/store.py
- [[dot-enrollment_window_vendor()]] - code - gateway/inbound_edge/store.py
- [[dot-get_client()]] - code - gateway/inbound_edge/store.py
- [[dot-get_client_info()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-get_tokens()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-handle_callback()]] - code - gateway/inbound_edge/approvals.py
- [[dot-has_jti()]] - code - gateway/inbound_edge/store.py
- [[dot-init()]] - code - gateway/inbound_edge/store.py
- [[dot-jti_issued()]] - code - gateway/inbound_edge/store.py
- [[dot-kill()_1]] - code - gateway/inbound_edge/store.py
- [[dot-killed_reason()]] - code - gateway/inbound_edge/store.py
- [[dot-list_clients()]] - code - gateway/inbound_edge/store.py
- [[dot-list_kills()]] - code - gateway/inbound_edge/store.py
- [[dot-mint_access()]] - code - gateway/inbound_edge/edge_jwt.py
- [[dot-open_approval_for()]] - code - gateway/inbound_edge/store.py
- [[dot-open_enrollment()]] - code - gateway/inbound_edge/store.py
- [[dot-peek_code()]] - code - gateway/inbound_edge/store.py
- [[dot-peek_pending()]] - code - gateway/inbound_edge/store.py
- [[dot-peek_refresh()]] - code - gateway/inbound_edge/store.py
- [[dot-put_approval()]] - code - gateway/inbound_edge/store.py
- [[dot-put_code()]] - code - gateway/inbound_edge/store.py
- [[dot-put_pending()]] - code - gateway/inbound_edge/store.py
- [[dot-put_refresh()]] - code - gateway/inbound_edge/store.py
- [[dot-record_jti()]] - code - gateway/inbound_edge/store.py
- [[dot-revoke_refresh_family()]] - code - gateway/inbound_edge/store.py
- [[dot-rotate_refresh()]] - code - gateway/inbound_edge/store.py
- [[dot-run()_3]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-run()_4]] - code - gateway/tests/test_edge_pipeline.py
- [[dot-service_token_ok()]] - code - gateway/inbound_edge/service.py
- [[dot-set_client_info()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-set_tokens()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-take_code()]] - code - gateway/inbound_edge/store.py
- [[dot-take_pending()]] - code - gateway/inbound_edge/store.py
- [[dot-test_enrollment_code_single_use_and_vendor_bound()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_enrollment_expires()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_open_window_names_vendor()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_signed_by_another_key()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_wrong_audience()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-unkill()]] - code - gateway/inbound_edge/store.py
- [[dot-verify_access()]] - code - gateway/inbound_edge/edge_jwt.py
- [[AES-256 key for sealing client secrets, derived from the gateway-only signing…]] - rationale - gateway/inbound_edge/oauth_service.py
- [[Any_39]] - code
- [[Any_40]] - code
- [[Async SQLite store. One instance per gateway process.]] - rationale - gateway/inbound_edge/store.py
- [[Atomically mark an approval used. True for exactly one caller.]] - rationale - gateway/inbound_edge/store.py
- [[Clock]] - code - gateway/tests/test_edge_jwt.py
- [[Clock_1]] - code - gateway/tests/test_edge_pipeline.py
- [[Consume a refresh token. Reuse of a consumed token revokes its family.]] - rationale - gateway/inbound_edge/store.py
- [[Edge-side pre-screen signature, alg, iss, aud, exp. No revocation check.]] - rationale - gateway/inbound_edge/edge_jwt.py
- [[EdgeApprovals]] - code - gateway/inbound_edge/approvals.py
- [[EdgeDeps]] - code - gateway/inbound_edge/call_pipeline.py
- [[EdgeService]] - code - gateway/inbound_edge/service.py
- [[EdgeStore]] - code - gateway/inbound_edge/store.py
- [[Exception_13]] - code
- [[Facade]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[FakeFacade]] - code - gateway/tests/test_edge_pipeline.py
- [[MemoryTokenStorage]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[Mint a one-time code the owner types on the consent page. Returned once.]] - rationale - gateway/inbound_edge/store.py
- [[Mint and authoritatively verify edge access tokens (gateway only).]] - rationale - gateway/inbound_edge/edge_jwt.py
- [[Notifier]] - code
- [[Path_38]] - code
- [[RFC 7009 revocation of a refresh token kills its whole family.]] - rationale - gateway/inbound_edge/store.py
- [[Return and delete an unexpired code. A second call returns None.]] - rationale - gateway/inbound_edge/store.py
- [[Shared secret-reading utilities for gateway components.]] - rationale - gateway/utils/secrets.py
- [[Telegram inline-button handler. Returns the toast text to show.]] - rationale - gateway/inbound_edge/approvals.py
- [[TestEnrollment]] - code - gateway/tests/test_edge_jwt.py
- [[The newest unconsumed, unexpired request_id for this idempotency key.]] - rationale - gateway/inbound_edge/store.py
- [[The presented token must not be honoured. ``str(exc)`` is safe to audit.…]] - rationale - gateway/inbound_edge/edge_jwt.py
- [[The vendor with an open (unused, unexpired) enrollment, if exactly one.]] - rationale - gateway/inbound_edge/store.py
- [[TokenRejected]] - code - gateway/inbound_edge/edge_jwt.py
- [[TokenService]] - code - gateway/inbound_edge/edge_jwt.py
- [[True exactly once for an unexpired code bound to ``vendor``; else None.]] - rationale - gateway/inbound_edge/store.py
- [[Whether ``jti`` was ever issued (and not yet purged) — guards a typo'd kill.]] - rationale - gateway/inbound_edge/store.py
- [[_client()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[_decode()]] - code - gateway/inbound_edge/edge_jwt.py
- [[_h()]] - code - gateway/inbound_edge/store.py
- [[approvals.py]] - code - gateway/inbound_edge/approvals.py
- [[callback_handler()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[derive_seal_key()]] - code - gateway/inbound_edge/oauth_service.py
- [[edge()]] - code - gateway/tests/test_edge_pipeline.py
- [[edge_jwt.py]] - code - gateway/inbound_edge/edge_jwt.py
- [[emit()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[emit()_1]] - code - gateway/tests/test_edge_pipeline.py
- [[fixture_69]] - code
- [[fixture_70]] - code
- [[generate_signing_key_pem()]] - code - gateway/inbound_edge/edge_jwt.py
- [[inbound_edgestore.py]] - code - gateway/inbound_edge/store.py
- [[notify()]] - code - gateway/tests/test_edge_oauth.py
- [[oauth_service.py]] - code - gateway/inbound_edge/oauth_service.py
- [[redirect_handler()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[secrets.py]] - code - gateway/utils/secrets.py
- [[service.py]] - code - gateway/inbound_edge/service.py
- [[stack()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[store()_3]] - code - gateway/tests/test_edge_jwt.py
- [[svc()]] - code - gateway/tests/test_edge_jwt.py
- [[svc()_1]] - code - gateway/tests/test_edge_oauth.py
- [[test_edge_e2e_sdk.py]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[test_edge_guard()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[test_edge_jwt.py]] - code - gateway/tests/test_edge_jwt.py
- [[test_edge_oauth.py]] - code - gateway/tests/test_edge_oauth.py
- [[test_edge_pipeline.py]] - code - gateway/tests/test_edge_pipeline.py
- [[test_full_oauth_and_tool_calls_with_sdk_client()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[test_gateway_rpc_requires_service_token()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[test_registration_refused_without_enrollment_window()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[verify_signature_only()]] - code - gateway/inbound_edge/edge_jwt.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EdgeStore
SORT file.name ASC
```

## Connections to other communities
- 35 edges to [[_COMMUNITY_call_pipeline.py]]
- 34 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 30 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 16 edges to [[_COMMUNITY_EdgeOAuthService]]
- 16 edges to [[_COMMUNITY__token]]
- 15 edges to [[_COMMUNITY_TestRejected]]
- 13 edges to [[_COMMUNITY_PromptGuard]]
- 10 edges to [[_COMMUNITY__ctx]]
- 10 edges to [[_COMMUNITY__linked]]
- 7 edges to [[_COMMUNITY_test_ws_e_rt2_inbound_encoding.py]]
- 7 edges to [[_COMMUNITY_CanaryTripwire]]
- 6 edges to [[_COMMUNITY_PIIConfig]]
- 6 edges to [[_COMMUNITY_test_mfa_guard.py]]
- 5 edges to [[_COMMUNITY_EnvelopeSigner]]
- 5 edges to [[_COMMUNITY_test_soc_edge.py]]
- 5 edges to [[_COMMUNITY_facades.py]]
- 4 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 4 edges to [[_COMMUNITY_AuditStore]]
- 4 edges to [[_COMMUNITY_descriptors.py]]
- 4 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 3 edges to [[_COMMUNITY_LockdownLevel]]
- 3 edges to [[_COMMUNITY_read_secret]]
- 3 edges to [[_COMMUNITY_AgentTarget]]
- 2 edges to [[_COMMUNITY_ApprovalRequest]]
- 2 edges to [[_COMMUNITY_ObsidianVault]]
- 2 edges to [[_COMMUNITY_make_event]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_AuditEvent]]
- 1 edge to [[_COMMUNITY_TestSingleUseGrants]]
- 1 edge to [[_COMMUNITY_archive_old_events]]
- 1 edge to [[_COMMUNITY_HeuristicClassifier]]
- 1 edge to [[_COMMUNITY_OAuthSecurityValidator]]
- 1 edge to [[_COMMUNITY_aiosqlite]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_api.py]]
- 1 edge to [[_COMMUNITY_mcp_oauth_preflight.py]]
- 1 edge to [[_COMMUNITY_dot-test_events_api_envelope_dispatches_handle_event]]
- 1 edge to [[_COMMUNITY_SessionManager]]
- 1 edge to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 1 edge to [[_COMMUNITY_Role]]

## Top bridge nodes
- [[test_edge_e2e_sdk.py]] - degree 54, connects to 16 communities
- [[test_edge_pipeline.py]] - degree 53, connects to 15 communities
- [[service.py]] - degree 43, connects to 13 communities
- [[secrets.py]] - degree 22, connects to 13 communities
- [[stack()]] - degree 31, connects to 11 communities
