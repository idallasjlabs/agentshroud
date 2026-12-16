---
type: community
members: 104
---

# test_edge_e2e_sdk.py

**Members:** 104 nodes

## Members
- [[dot-__call__()_9]] - code - gateway/tests/test_edge_jwt.py
- [[dot-__init__()_110]] - code - gateway/inbound_edge/edge_jwt.py
- [[dot-__init__()_111]] - code - gateway/inbound_edge/edge_jwt.py
- [[dot-__init__()_112]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-__init__()_113]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-__init__()_114]] - code - gateway/tests/test_edge_jwt.py
- [[dot-_idem_key()]] - code - gateway/inbound_edge/approvals.py
- [[dot-close()_9]] - code - gateway/inbound_edge/service.py
- [[dot-get_client_info()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-get_tokens()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-handle_callback()]] - code - gateway/inbound_edge/approvals.py
- [[dot-mint_access()]] - code - gateway/inbound_edge/edge_jwt.py
- [[dot-request()_1]] - code - gateway/inbound_edge/approvals.py
- [[dot-run()_1]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-service_token_ok()]] - code - gateway/inbound_edge/service.py
- [[dot-set_client_info()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-set_tokens()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[dot-test_auth_code_is_single_use()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_bad_kill_scope_rejected()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_edge_can_check_signature_with_public_key_only()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_enrollment_code_single_use_and_vendor_bound()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_enrollment_expires()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_es256_with_wrong_curve_key_rejected()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_expired()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_expired_auth_code()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_hs256_signed_with_public_key()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_issued_in_the_future()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_jti_never_issued_is_rejected()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_kill_takes_effect_within_one_second()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_killed_client()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_killed_vendor_blocks_all_its_tokens()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_lifetime_is_15_minutes()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_lifetime_longer_than_policy()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_minted_token_verifies()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_missing_required_claims()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_open_window_names_vendor()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_refresh_rotation_and_reuse_revokes_family()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_revoked_jti()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_secrets_are_stored_hashed()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_signed_by_another_key()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_sub_must_match_vendor_and_client()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_tampered_payload()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_unkill_restores()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_unsigned_alg_none()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_wrong_audience()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-test_wrong_issuer()]] - code - gateway/tests/test_edge_jwt.py
- [[dot-verify_access()]] - code - gateway/inbound_edge/edge_jwt.py
- [[A correctly signed token the issuer has no record of (e.g. from another…]] - rationale - gateway/tests/test_edge_jwt.py
- [[AES-256 key for sealing client secrets, derived from the gateway-only signing…]] - rationale - gateway/inbound_edge/oauth_service.py
- [[Algorithm confusion HMAC 'signed' with the published public key.]] - rationale - gateway/tests/test_edge_jwt.py
- [[Any_43]] - code
- [[Clock]] - code - gateway/tests/test_edge_jwt.py
- [[Edge-side pre-screen signature, alg, iss, aud, exp. No revocation check.]] - rationale - gateway/inbound_edge/edge_jwt.py
- [[EdgeApprovals]] - code - gateway/inbound_edge/approvals.py
- [[EdgeDeps]] - code - gateway/inbound_edge/call_pipeline.py
- [[EdgeService]] - code - gateway/inbound_edge/service.py
- [[Exception_12]] - code
- [[Facade]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[MemoryTokenStorage]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[Mint and authoritatively verify edge access tokens (gateway only).]] - rationale - gateway/inbound_edge/edge_jwt.py
- [[PendingApproval]] - code - gateway/inbound_edge/approvals.py
- [[Queue (or re-use) the approval for this exact call and issue a ticket.]] - rationale - gateway/inbound_edge/approvals.py
- [[Shared secret-reading utilities for gateway components.]] - rationale - gateway/utils/secrets.py
- [[Sign arbitrary claims with the real key (as if minted outside the issuer).]] - rationale - gateway/tests/test_edge_jwt.py
- [[Telegram inline-button handler. Returns the toast text to show.]] - rationale - gateway/inbound_edge/approvals.py
- [[TestEnrollment]] - code - gateway/tests/test_edge_jwt.py
- [[TestRejected]] - code - gateway/tests/test_edge_jwt.py
- [[TestRevocationAndKill]] - code - gateway/tests/test_edge_jwt.py
- [[TestSingleUseGrants]] - code - gateway/tests/test_edge_jwt.py
- [[TestValidToken]] - code - gateway/tests/test_edge_jwt.py
- [[The presented token must not be honoured. ``str(exc)`` is safe to audit.…]] - rationale - gateway/inbound_edge/edge_jwt.py
- [[TokenRejected]] - code - gateway/inbound_edge/edge_jwt.py
- [[TokenService]] - code - gateway/inbound_edge/edge_jwt.py
- [[_client()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[_decode()]] - code - gateway/inbound_edge/edge_jwt.py
- [[_forge()]] - code - gateway/tests/test_edge_jwt.py
- [[_iso()]] - code - gateway/inbound_edge/approvals.py
- [[_token()]] - code - gateway/tests/test_edge_jwt.py
- [[approvals.py]] - code - gateway/inbound_edge/approvals.py
- [[callback_handler()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[derive_seal_key()]] - code - gateway/inbound_edge/oauth_service.py
- [[edge_jwt.py]] - code - gateway/inbound_edge/edge_jwt.py
- [[emit()_1]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[fixture_78]] - code
- [[generate_signing_key_pem()]] - code - gateway/inbound_edge/edge_jwt.py
- [[inbound_edgestore.py]] - code - gateway/inbound_edge/store.py
- [[notify()_1]] - code - gateway/tests/test_edge_oauth.py
- [[oauth_service.py]] - code - gateway/inbound_edge/oauth_service.py
- [[redirect_handler()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[secrets.py]] - code - gateway/utils/secrets.py
- [[service.py]] - code - gateway/inbound_edge/service.py
- [[stack()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[store()_2]] - code - gateway/tests/test_edge_jwt.py
- [[svc()]] - code - gateway/tests/test_edge_jwt.py
- [[svc()_1]] - code - gateway/tests/test_edge_oauth.py
- [[test_edge_approvals.py]] - code - gateway/tests/test_edge_approvals.py
- [[test_edge_e2e_sdk.py]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[test_edge_guard()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[test_edge_jwt.py]] - code - gateway/tests/test_edge_jwt.py
- [[test_edge_oauth.py]] - code - gateway/tests/test_edge_oauth.py
- [[test_full_oauth_and_tool_calls_with_sdk_client()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[test_gateway_rpc_requires_service_token()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[test_registration_refused_without_enrollment_window()]] - code - gateway/tests/test_edge_e2e_sdk.py
- [[verify_signature_only()]] - code - gateway/inbound_edge/edge_jwt.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_edge_e2e_sdkpy
SORT file.name ASC
```

## Connections to other communities
- 41 edges to [[_COMMUNITY_call_pipeline.py]]
- 19 edges to [[_COMMUNITY_EdgeStore]]
- 15 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 14 edges to [[_COMMUNITY_ApprovalRequest]]
- 14 edges to [[_COMMUNITY_GatewayBackedProvider]]
- 14 edges to [[_COMMUNITY_EdgeOAuthService]]
- 13 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 13 edges to [[_COMMUNITY__ctx]]
- 11 edges to [[_COMMUNITY_test_edge_pipeline.py]]
- 10 edges to [[_COMMUNITY__linked]]
- 6 edges to [[_COMMUNITY_PIIConfig]]
- 5 edges to [[_COMMUNITY_PromptGuard]]
- 5 edges to [[_COMMUNITY_test_mfa_guard.py]]
- 5 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_EnvelopeSigner]]
- 4 edges to [[_COMMUNITY_EncodingDetector]]
- 4 edges to [[_COMMUNITY_CanaryTripwire]]
- 4 edges to [[_COMMUNITY_descriptors.py]]
- 4 edges to [[_COMMUNITY_read_secret]]
- 3 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 3 edges to [[_COMMUNITY_test_soc_edge.py]]
- 3 edges to [[_COMMUNITY_test_edge_facades.py]]
- 3 edges to [[_COMMUNITY_ApprovalStore]]
- 3 edges to [[_COMMUNITY_ObsidianVault]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_AuditStore]]
- 2 edges to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_TestTelegramDispatch]]
- 1 edge to [[_COMMUNITY_normalize_input]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_test_security_audit.py]]
- 1 edge to [[_COMMUNITY_telegram_proxy.py]]
- 1 edge to [[_COMMUNITY_aiosqlite]]
- 1 edge to [[_COMMUNITY_api.py]]
- 1 edge to [[_COMMUNITY_mcp_oauth_preflight.py]]
- 1 edge to [[_COMMUNITY_AuditEvent]]
- 1 edge to [[_COMMUNITY_SessionManager]]
- 1 edge to [[_COMMUNITY_RBACConfig]]

## Top bridge nodes
- [[test_edge_e2e_sdk.py]] - degree 54, connects to 17 communities
- [[service.py]] - degree 43, connects to 16 communities
- [[stack()]] - degree 31, connects to 14 communities
- [[secrets.py]] - degree 22, connects to 11 communities
- [[test_edge_approvals.py]] - degree 30, connects to 10 communities
