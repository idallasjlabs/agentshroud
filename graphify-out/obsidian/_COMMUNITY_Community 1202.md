---
type: community
members: 8
---

# Community 1202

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
TABLE source_file, type FROM #community/Community_1202
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Community 61]]
- 3 edges to [[_COMMUNITY_Community 123]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 22]]
- 1 edge to [[_COMMUNITY_Community 1996]]

## Top bridge nodes
- [[verify_token()]] - degree 11, connects to 5 communities
- [[test_verify_token_valid()]] - degree 3, connects to 1 community
- [[test_verify_token_invalid()]] - degree 3, connects to 1 community
- [[test_verify_token_constant_time()]] - degree 3, connects to 1 community