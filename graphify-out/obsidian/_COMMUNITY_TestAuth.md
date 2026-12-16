---
type: community
members: 37
---

# TestAuth

**Members:** 37 nodes

## Members
- [[dot-test_agent_registry_module()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_consent_framework_loads()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_consent_required_for_sensitive_ops()]] - code - gateway/tests/test_security_audit_advanced.py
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
- [[dot-test_subagent_monitor_tracks_events()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_trust_cannot_exceed_max()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_trust_level_enforcement()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_trust_recovery()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_unregistered_agent_blocked()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_violation_drops_trust_significantly()]] - code - gateway/tests/test_security_audit_advanced.py
- [[A single violation should meaningfully impact trust.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Agent registry should be importable.]] - rationale - gateway/tests/test_security_audit.py
- [[Consent framework should be available for gating.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Different fingerprints should create different sessions.]] - rationale - gateway/tests/test_security_audit.py
- [[Different sessions should have different identities.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Low-trust agents should be blocked from high-risk actions.]] - rationale - gateway/tests/test_security_audit.py
- [[Reject JWTs with alg=none (classic attack).]] - rationale - gateway/tests/test_security_audit.py
- [[Session]] - code - gateway/security/session_security.py
- [[Session must bind to user identity.]] - rationale - gateway/tests/test_security_audit.py
- [[Subagent events should be trackable.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Test authentication and authorization enforcement.]] - rationale - gateway/tests/test_security_audit.py
- [[Test trust boundaries and privilege escalation prevention.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[TestAuth]] - code - gateway/tests/test_security_audit.py
- [[TestPrivilegeEscalation_1]] - code - gateway/tests/test_security_audit_advanced.py
- [[Trust score should have an upper bound.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Trust should recover after good behavior.]] - rationale - gateway/tests/test_security_audit.py
- [[Unregistered agents should not be trusted.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[t_session()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestAuth
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_TrustManager]]
- 4 edges to [[_COMMUNITY_deep_security_test]]
- 3 edges to [[_COMMUNITY_SessionManager]]
- 2 edges to [[_COMMUNITY_OAuthSecurityValidator]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_ResourceGuard]]
- 2 edges to [[_COMMUNITY_SubagentMonitor]]
- 2 edges to [[_COMMUNITY_ServerConfig]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_PromptGuard]]

## Top bridge nodes
- [[TestAuth]] - degree 22, connects to 6 communities
- [[Session]] - degree 14, connects to 5 communities
- [[TestPrivilegeEscalation_1]] - degree 12, connects to 4 communities
- [[dot-test_trust_cannot_exceed_max()]] - degree 3, connects to 1 community
- [[dot-test_unregistered_agent_blocked()]] - degree 3, connects to 1 community
