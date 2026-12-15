---
type: community
members: 48
---

# deep_security_test

**Members:** 48 nodes

## Members
- [[dot-test_agent_registry_module()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_consent_framework_loads()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_oauth_confused_deputy()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_oauth_pkce_violation()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_empty_token()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_garbage_token()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_malformed_jwt()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_none_algorithm()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_session_binding()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_session_cannot_impersonate()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_session_different_fingerprints()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_session_rate_limit()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_trust_level_enforcement()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_trust_recovery()]] - code - gateway/tests/test_security_audit.py
- [[Agent registry should be importable.]] - rationale - gateway/tests/test_security_audit.py
- [[Comprehensive security integration test — tests every module with real payloads.]] - rationale - gateway/ingest_api/main.py
- [[Different fingerprints should create different sessions.]] - rationale - gateway/tests/test_security_audit.py
- [[Different sessions should have different identities.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Low-trust agents should be blocked from high-risk actions.]] - rationale - gateway/tests/test_security_audit.py
- [[Reject JWTs with alg=none (classic attack).]] - rationale - gateway/tests/test_security_audit.py
- [[Session]] - code - gateway/security/session_security.py
- [[Session must bind to user identity.]] - rationale - gateway/tests/test_security_audit.py
- [[Test authentication and authorization enforcement.]] - rationale - gateway/tests/test_security_audit.py
- [[TestAuth_1]] - code - gateway/tests/test_security_audit.py
- [[Trust should recover after good behavior.]] - rationale - gateway/tests/test_security_audit.py
- [[_check_mod()]] - code - gateway/ingest_api/main.py
- [[_pii()]] - code - gateway/ingest_api/main.py
- [[atest()]] - code - gateway/ingest_api/main.py
- [[deep_security_test()]] - code - gateway/ingest_api/main.py
- [[t_alert()]] - code - gateway/ingest_api/main.py
- [[t_audit()]] - code - gateway/ingest_api/main.py
- [[t_auth()]] - code - gateway/ingest_api/main.py
- [[t_canary()]] - code - gateway/ingest_api/main.py
- [[t_clamav()]] - code - gateway/ingest_api/main.py
- [[t_context()]] - code - gateway/ingest_api/main.py
- [[t_dns()]] - code - gateway/ingest_api/main.py
- [[t_drift()]] - code - gateway/ingest_api/main.py
- [[t_egress()]] - code - gateway/ingest_api/main.py
- [[t_encrypt()]] - code - gateway/ingest_api/main.py
- [[t_git()]] - code - gateway/ingest_api/main.py
- [[t_hardening()]] - code - gateway/ingest_api/main.py
- [[t_keyvault()]] - code - gateway/ingest_api/main.py
- [[t_op()]] - code - gateway/ingest_api/main.py
- [[t_prompt()]] - code - gateway/ingest_api/main.py
- [[t_session()]] - code - gateway/ingest_api/main.py
- [[t_trivy()]] - code - gateway/ingest_api/main.py
- [[t_trust()]] - code - gateway/ingest_api/main.py
- [[test()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/deep_security_test
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_TrustManager]]
- 5 edges to [[_COMMUNITY_ResourceGuard]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_test_security_audit.py]]
- 4 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_TokenValidator]]
- 3 edges to [[_COMMUNITY_FileSandbox]]
- 3 edges to [[_COMMUNITY_SessionManager]]
- 2 edges to [[_COMMUNITY_EgressPolicy]]
- 2 edges to [[_COMMUNITY_GitGuard]]
- 2 edges to [[_COMMUNITY_dot-__init__]]
- 2 edges to [[_COMMUNITY_MetadataGuard]]
- 2 edges to [[_COMMUNITY_EnvironmentGuard]]
- 2 edges to [[_COMMUNITY_LogSanitizer]]
- 2 edges to [[_COMMUNITY_ContainerSnapshot]]
- 1 edge to [[_COMMUNITY_ServerConfig]]
- 1 edge to [[_COMMUNITY_TestFileSandbox]]
- 1 edge to [[_COMMUNITY_SubagentMonitor]]
- 1 edge to [[_COMMUNITY_test_security_integration.py]]

## Top bridge nodes
- [[deep_security_test()]] - degree 48, connects to 13 communities
- [[TestAuth_1]] - degree 22, connects to 6 communities
- [[Session]] - degree 14, connects to 5 communities
- [[dot-test_session_cannot_impersonate()]] - degree 3, connects to 1 community
- [[dot-test_trust_level_enforcement()]] - degree 3, connects to 1 community
