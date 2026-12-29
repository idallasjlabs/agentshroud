---
type: community
members: 9
---

# Sprint Cadence Decision

**Members:** 9 nodes

## Members
- [[.test_credential_never_in_logs()]] - code - gateway/tests/test_credential_injector.py
- [[.test_get_status_structure()]] - code - gateway/tests/test_credential_injector.py
- [[Create a temp secrets directory with a test credential.]] - rationale - gateway/tests/test_credential_injector.py
- [[CredentialInjector with a custom mapping pointing at the temp secrets.]] - rationale - gateway/tests/test_credential_injector.py
- [[TestStatus]] - code - gateway/tests/test_credential_injector.py
- [[Verify that raw credential values never appear in log output.]] - rationale - gateway/tests/test_credential_injector.py
- [[injector()]] - code - gateway/tests/test_credential_injector.py
- [[secrets_dir()]] - code - gateway/tests/test_credential_injector.py
- [[test_credential_injector.py]] - code - gateway/tests/test_credential_injector.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Sprint_Cadence_Decision
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_init-openclaw-config.sh]]
- 1 edge to [[_COMMUNITY_TestSessionIsolation]]
- 1 edge to [[_COMMUNITY_Atlas — Curriculum Architect]]
- 1 edge to [[_COMMUNITY_TestRunAndSendCveReportImageScans]]
- 1 edge to [[_COMMUNITY_mcp-proxy-wrapper.js]]

## Top bridge nodes
- [[test_credential_injector.py]] - degree 7, connects to 4 communities
- [[injector()]] - degree 3, connects to 1 community