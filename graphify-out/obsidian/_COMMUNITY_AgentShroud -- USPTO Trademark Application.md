---
type: community
members: 35
---

# AgentShroud -- USPTO Trademark Application

**Members:** 35 nodes

## Members
- [[.setup_method()_34]] - code - gateway/tests/test_soc_auth.py
- [[.setup_method()_35]] - code - gateway/tests/test_soc_auth.py
- [[.test_different_keys_produce_different_tokens()]] - code - gateway/tests/test_soc_auth.py
- [[.test_different_owners_produce_different_tokens()]] - code - gateway/tests/test_soc_auth.py
- [[.test_empty_token_rejected()]] - code - gateway/tests/test_soc_auth.py
- [[.test_expired_token_rejected()]] - code - gateway/tests/test_soc_auth.py
- [[.test_invalid_token_rejected()]] - code - gateway/tests/test_soc_auth.py
- [[.test_issue_and_redeem()]] - code - gateway/tests/test_soc_auth.py
- [[.test_issue_returns_hex_string()]] - code - gateway/tests/test_soc_auth.py
- [[.test_issue_session_token_prunes_expired()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_issue_ws_token_prunes_expired()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_multiple_tokens_independent()]] - code - gateway/tests/test_soc_auth.py
- [[.test_redeem_expired_ws_token_returns_none()]] - code - gateway/tests/test_soc_realtime_coverage.py
- [[.test_single_use()]] - code - gateway/tests/test_soc_auth.py
- [[.test_verify_after_clear_returns_none()]] - code - gateway/tests/test_soc_auth.py
- [[.test_verify_expired_token_returns_none()]] - code - gateway/tests/test_soc_auth.py
- [[.test_verify_unknown_token_returns_none()]] - code - gateway/tests/test_soc_auth.py
- [[.test_verify_valid_token()]] - code - gateway/tests/test_soc_auth.py
- [[Clear token store before each test.]] - rationale - gateway/tests/test_soc_auth.py
- [[Consume a WS token and return the user_id, or None if invalidexpired.]] - rationale - gateway/soc/auth.py
- [[Derive an HMAC session token and register it in the session store.]] - rationale - gateway/soc/auth.py
- [[Exchange gateway token for a session cookie.]] - rationale - gateway/soc/router.py
- [[Issue a short-lived, single-use WebSocket token for a user.]] - rationale - gateway/soc/auth.py
- [[Public FastAPI dependency injected by SCL route handlers.]] - rationale - gateway/soc/auth.py
- [[Return user_id if token is a valid unexpired session token, else None.]] - rationale - gateway/soc/auth.py
- [[TestSessionTokens]] - code - gateway/tests/test_soc_auth.py
- [[TestWSTokens]] - code - gateway/tests/test_soc_auth.py
- [[_verify_session_token()]] - code - gateway/soc/auth.py
- [[auth.py_1]] - code - gateway/soc/auth.py
- [[auth_login()]] - code - gateway/soc/router.py
- [[get_caller()]] - code - gateway/soc/auth.py
- [[issue_session_token()]] - code - gateway/soc/auth.py
- [[issue_ws_token()]] - code - gateway/soc/auth.py
- [[redeem_ws_token()]] - code - gateway/soc/auth.py
- [[test_soc_auth.py]] - code - gateway/tests/test_soc_auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_--_USPTO_Trademark_Application
SORT file.name ASC
```

## Connections to other communities
- 16 edges to [[_COMMUNITY_TrustManager]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY__make_cve()]]
- 1 edge to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_Credential Management - 1Password Integration]]

## Top bridge nodes
- [[auth.py_1]] - degree 14, connects to 5 communities
- [[auth_login()]] - degree 6, connects to 3 communities
- [[issue_ws_token()]] - degree 12, connects to 2 communities
- [[get_caller()]] - degree 4, connects to 2 communities
- [[issue_session_token()]] - degree 11, connects to 1 community