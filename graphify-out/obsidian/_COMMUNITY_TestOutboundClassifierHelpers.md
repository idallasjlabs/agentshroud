---
type: community
members: 8
---

# TestOutboundClassifierHelpers

**Members:** 8 nodes

## Members
- [[Test that token verification uses constant-time comparison]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with invalid token]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with valid token]] - rationale - gateway/tests/test_auth.py
- [[Verify token using constant-time comparison      Uses hmac.compare_digest to pre]] - rationale - gateway/ingest_api/auth.py
- [[test_verify_token_constant_time()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_invalid()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_valid()]] - code - gateway/tests/test_auth.py
- [[verify_token()]] - code - gateway/ingest_api/auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestOutboundClassifierHelpers
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 2 edges to [[_COMMUNITY_TestEgressTelegramNotify]]
- 1 edge to [[_COMMUNITY_Any]]
- 1 edge to [[_COMMUNITY_Release Notes - AgentShroud v0.9.0]]

## Top bridge nodes
- [[verify_token()]] - degree 8, connects to 3 communities
- [[test_verify_token_valid()]] - degree 3, connects to 1 community
- [[test_verify_token_invalid()]] - degree 3, connects to 1 community
- [[test_verify_token_constant_time()]] - degree 3, connects to 1 community