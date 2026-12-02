---
type: community
members: 24
---

# Community 485

**Members:** 24 nodes

## Members
- [[.rotate_session()]] - code - gateway/security/session_security.py
- [[.test_agent_registry_module()]] - code - gateway/tests/test_security_audit.py
- [[.test_consent_framework_loads()]] - code - gateway/tests/test_security_audit.py
- [[.test_oauth_confused_deputy()]] - code - gateway/tests/test_security_audit.py
- [[.test_oauth_pkce_violation()]] - code - gateway/tests/test_security_audit.py
- [[.test_reject_empty_token()]] - code - gateway/tests/test_security_audit.py
- [[.test_reject_garbage_token()]] - code - gateway/tests/test_security_audit.py
- [[.test_reject_malformed_jwt()]] - code - gateway/tests/test_security_audit.py
- [[.test_reject_none_algorithm()]] - code - gateway/tests/test_security_audit.py
- [[.test_session_binding()]] - code - gateway/tests/test_security_audit.py
- [[.test_session_different_fingerprints()]] - code - gateway/tests/test_security_audit.py
- [[.test_session_rate_limit()]] - code - gateway/tests/test_security_audit.py
- [[.test_trust_level_enforcement()]] - code - gateway/tests/test_security_audit.py
- [[.test_trust_recovery()]] - code - gateway/tests/test_security_audit.py
- [[Agent registry should be importable.]] - rationale - gateway/tests/test_security_audit.py
- [[Different fingerprints should create different sessions.]] - rationale - gateway/tests/test_security_audit.py
- [[Low-trust agents should be blocked from high-risk actions.]] - rationale - gateway/tests/test_security_audit.py
- [[Reject JWTs with alg=none (classic attack).]] - rationale - gateway/tests/test_security_audit.py
- [[Session]] - code - gateway/security/session_security.py
- [[Session must bind to user identity.]] - rationale - gateway/tests/test_security_audit.py
- [[Test authentication and authorization enforcement.]] - rationale - gateway/tests/test_security_audit.py
- [[TestAuth_1]] - code - gateway/tests/test_security_audit.py
- [[Trust should recover after good behavior.]] - rationale - gateway/tests/test_security_audit.py
- [[t_session()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_485
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Community 105]]
- 3 edges to [[_COMMUNITY_Community 10]]
- 2 edges to [[_COMMUNITY_Community 950]]
- 2 edges to [[_COMMUNITY_Community 147]]
- 2 edges to [[_COMMUNITY_Community 78]]
- 2 edges to [[_COMMUNITY_Community 579]]
- 2 edges to [[_COMMUNITY_Community 517]]
- 1 edge to [[_COMMUNITY_Community 74]]
- 1 edge to [[_COMMUNITY_Community 575]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 30]]

## Top bridge nodes
- [[Session]] - degree 14, connects to 7 communities
- [[TestAuth_1]] - degree 21, connects to 5 communities
- [[.rotate_session()]] - degree 3, connects to 2 communities
- [[.test_trust_level_enforcement()]] - degree 3, connects to 1 community
- [[.test_trust_recovery()]] - degree 3, connects to 1 community