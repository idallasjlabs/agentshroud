---
type: community
members: 84
---

# SessionManager

**Members:** 84 nodes

## Members
- [[dot-__init__()_173]] - code - gateway/security/session_security.py
- [[dot-_fingerprint()]] - code - gateway/security/session_security.py
- [[dot-cleanup_expired()_1]] - code - gateway/security/session_security.py
- [[dot-create_session()]] - code - gateway/security/session_security.py
- [[dot-destroy_session()]] - code - gateway/security/session_security.py
- [[dot-generate_instruction_nonce()]] - code - gateway/security/session_security.py
- [[dot-manager()_2]] - code - gateway/tests/test_session_security.py
- [[dot-register_event_source()]] - code - gateway/security/session_security.py
- [[dot-rotate_session()]] - code - gateway/security/session_security.py
- [[dot-test_agent_registry_module()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_cleanup_expired()]] - code - gateway/tests/test_session_security.py
- [[dot-test_consent_framework_loads()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_create_session()]] - code - gateway/tests/test_session_security.py
- [[dot-test_destroy_session()]] - code - gateway/tests/test_session_security.py
- [[dot-test_different_ips_not_rate_limited()]] - code - gateway/tests/test_session_security.py
- [[dot-test_expired_session_rejected()]] - code - gateway/tests/test_session_security.py
- [[dot-test_nonce_expired_rejected()]] - code - gateway/tests/test_session_security.py
- [[dot-test_nonce_first_use_passes()]] - code - gateway/tests/test_session_security.py
- [[dot-test_nonce_generation_unique()]] - code - gateway/tests/test_session_security.py
- [[dot-test_nonce_replay_blocked()]] - code - gateway/tests/test_session_security.py
- [[dot-test_oauth_confused_deputy()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_oauth_pkce_violation()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_rate_limit_exceeded()]] - code - gateway/tests/test_session_security.py
- [[dot-test_rate_limit_resets_after_window()]] - code - gateway/tests/test_session_security.py
- [[dot-test_reject_empty_token()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_garbage_token()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_malformed_jwt()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_none_algorithm()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_rotate_session()]] - code - gateway/tests/test_session_security.py
- [[dot-test_rotated_session_valid()]] - code - gateway/tests/test_session_security.py
- [[dot-test_session_binding()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_session_bound_to_identity()]] - code - gateway/tests/test_session_security.py
- [[dot-test_session_different_fingerprints()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_session_id_is_cryptographically_random()]] - code - gateway/tests/test_session_security.py
- [[dot-test_session_rate_limit()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_trust_level_enforcement()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_trust_recovery()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_unknown_event_source_rejected()]] - code - gateway/tests/test_session_security.py
- [[dot-test_unknown_session_rejected()]] - code - gateway/tests/test_session_security.py
- [[dot-test_unregistered_session_event_rejected()]] - code - gateway/tests/test_session_security.py
- [[dot-test_valid_event_source_accepted()]] - code - gateway/tests/test_session_security.py
- [[dot-test_valid_session_accepted()]] - code - gateway/tests/test_session_security.py
- [[dot-test_wrong_ip_rejected()]] - code - gateway/tests/test_session_security.py
- [[dot-test_wrong_user_agent_rejected()]] - code - gateway/tests/test_session_security.py
- [[dot-validate_event()]] - code - gateway/security/session_security.py
- [[dot-validate_nonce()]] - code - gateway/security/session_security.py
- [[dot-validate_session()]] - code - gateway/security/session_security.py
- [[A freshly generated nonce validates on first use.]] - rationale - gateway/tests/test_session_security.py
- [[A nonce with a timestamp outside the 5-min window is rejected.]] - rationale - gateway/tests/test_session_security.py
- [[Agent registry should be importable.]] - rationale - gateway/tests/test_security_audit.py
- [[Any_62]] - code
- [[Different fingerprints should create different sessions.]] - rationale - gateway/tests/test_security_audit.py
- [[Each call generates a distinct nonce.]] - rationale - gateway/tests/test_session_security.py
- [[EventInjectionError]] - code - gateway/security/session_security.py
- [[Exception_19]] - code
- [[Generate a single-use, time-bound nonce for an instruction. Format…]] - rationale - gateway/security/session_security.py
- [[Low-trust agents should be blocked from high-risk actions.]] - rationale - gateway/tests/test_security_audit.py
- [[RateLimitExceeded]] - code - gateway/security/session_security.py
- [[Reject JWTs with alg=none (classic attack).]] - rationale - gateway/tests/test_security_audit.py
- [[Replaying the same nonce is rejected.]] - rationale - gateway/tests/test_session_security.py
- [[Return True if the nonce is valid (not replayed, within 5-min window). Side-…]] - rationale - gateway/security/session_security.py
- [[Session]] - code - gateway/security/session_security.py
- [[Session Security Module - Secure session management for MCP gateway. Provides…]] - rationale - gateway/security/session_security.py
- [[Session must bind to user identity.]] - rationale - gateway/tests/test_security_audit.py
- [[SessionBindingError]] - code - gateway/security/session_security.py
- [[SessionError]] - code - gateway/security/session_security.py
- [[SessionExpired]] - code - gateway/security/session_security.py
- [[SessionManager]] - code - gateway/security/session_security.py
- [[Test authentication and authorization enforcement.]] - rationale - gateway/tests/test_security_audit.py
- [[TestAuth]] - code - gateway/tests/test_security_audit.py
- [[TestEventInjection]] - code - gateway/tests/test_session_security.py
- [[TestInstructionNonce]] - code - gateway/tests/test_session_security.py
- [[TestRateLimiting_1]] - code - gateway/tests/test_session_security.py
- [[TestSessionCleanup]] - code - gateway/tests/test_session_security.py
- [[TestSessionCreation]] - code - gateway/tests/test_session_security.py
- [[TestSessionRotation]] - code - gateway/tests/test_session_security.py
- [[TestSessionValidation]] - code - gateway/tests/test_session_security.py
- [[Tests for session_security module. TDD Written before implementation.]] - rationale - gateway/tests/test_session_security.py
- [[Trust should recover after good behavior.]] - rationale - gateway/tests/test_security_audit.py
- [[fixture_109]] - code
- [[manager()_3]] - code - gateway/tests/test_session_security.py
- [[session_security.py]] - code - gateway/security/session_security.py
- [[t_session()]] - code - gateway/ingest_api/main.py
- [[test_session_security.py]] - code - gateway/tests/test_session_security.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SessionManager
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_OAuthSecurityValidator]]
- 2 edges to [[_COMMUNITY_ResourceGuard]]
- 2 edges to [[_COMMUNITY_test_security_audit.py]]
- 2 edges to [[_COMMUNITY_deep_security_test]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_middleware.py]]
- 1 edge to [[_COMMUNITY_TokenValidator]]
- 1 edge to [[_COMMUNITY_ServerConfig]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_FileSandbox]]
- 1 edge to [[_COMMUNITY_SubagentMonitor]]
- 1 edge to [[_COMMUNITY_EdgeStore]]

## Top bridge nodes
- [[TestAuth]] - degree 22, connects to 7 communities
- [[Session]] - degree 14, connects to 5 communities
- [[SessionManager]] - degree 26, connects to 2 communities
- [[session_security.py]] - degree 10, connects to 2 communities
- [[dot-test_trust_level_enforcement()]] - degree 3, connects to 1 community
