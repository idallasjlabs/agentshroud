---
type: community
members: 10
---

# .get_or_create_group_session()

**Members:** 10 nodes

## Members
- [[.test_clean_code_passes()]] - code - gateway/tests/test_credential_isolation.py
- [[.test_clean_content_passes()_1]] - code - gateway/tests/test_credential_isolation.py
- [[.test_detect_1password_token()]] - code - gateway/tests/test_credential_isolation.py
- [[.test_detect_aws_key()]] - code - gateway/tests/test_credential_isolation.py
- [[.test_detect_github_token()]] - code - gateway/tests/test_credential_isolation.py
- [[.test_detect_google_oauth_secret()]] - code - gateway/tests/test_credential_isolation.py
- [[.test_detect_jwt_token()]] - code - gateway/tests/test_credential_isolation.py
- [[.test_detect_openai_key()]] - code - gateway/tests/test_credential_isolation.py
- [[Test that credential patterns are detected in outbound content.]] - rationale - gateway/tests/test_credential_isolation.py
- [[TestCredentialLeakDetection]] - code - gateway/tests/test_credential_isolation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/get_or_create_group_session
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_mcp-proxy-wrapper.js]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation]]

## Top bridge nodes
- [[TestCredentialLeakDetection]] - degree 12, connects to 2 communities