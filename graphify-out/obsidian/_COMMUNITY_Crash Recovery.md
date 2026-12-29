---
type: community
members: 12
---

# Crash Recovery

**Members:** 12 nodes

## Members
- [[Test that token verification uses constant-time comparison]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with invalid token]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with valid token]] - rationale - gateway/tests/test_auth.py
- [[Verify authentication doesn't leak timing information]] - rationale - gateway/tests/test_security.py
- [[Verify token comparison is constant-time]] - rationale - gateway/tests/test_security.py
- [[Verify token using constant-time comparison      Uses hmac.compare_digest to pre]] - rationale - gateway/ingest_api/auth.py
- [[test_constant_time_comparison()]] - code - gateway/tests/test_security.py
- [[test_timing_attack_resistance()]] - code - gateway/tests/test_security.py
- [[test_verify_token_constant_time()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_invalid()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_valid()]] - code - gateway/tests/test_auth.py
- [[verify_token()]] - code - gateway/ingest_api/auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Crash_Recovery
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_AWS Cloud Management & FinOps Agent]]
- 2 edges to [[_COMMUNITY_test_scorecard_integrity.py]]
- 1 edge to [[_COMMUNITY_Release Notes - AgentShroud v0.9.0]]

## Top bridge nodes
- [[verify_token()]] - degree 8, connects to 2 communities
- [[test_verify_token_valid()]] - degree 3, connects to 1 community
- [[test_verify_token_invalid()]] - degree 3, connects to 1 community
- [[test_verify_token_constant_time()]] - degree 3, connects to 1 community
- [[test_constant_time_comparison()]] - degree 3, connects to 1 community