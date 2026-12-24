---
type: community
members: 43
---

# test_ssh_endpoints.py

**Members:** 43 nodes

## Members
- [[dot-__init__()_83]] - code - gateway/ssh_proxy/proxy.py
- [[dot-expand_key_path()]] - code - gateway/ingest_api/ssh_config.py
- [[dot-expand_known_hosts()]] - code - gateway/ingest_api/ssh_config.py
- [[dot-no_approval_client()]] - code - gateway/tests/test_ssh_endpoints.py
- [[dot-test_ssh_approval_sanitizes_command_pii()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_ssh_command_uses_strict_checking()]] - code - gateway/tests/test_security_fixes.py
- [[dot-test_ssh_disabled_config()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_ssh_hosts_list()]] - code - gateway/tests/test_ssh_endpoints.py
- [[dot-test_strict_host_key_checking_in_source()]] - code - gateway/tests/test_security_fixes.py
- [[Approval queue details must be PII-sanitized before storage]] - rationale - gateway/tests/test_security_fixes.py
- [[BaseModel_2]] - code
- [[Configuration for a single SSH host]] - rationale - gateway/ingest_api/ssh_config.py
- [[SSH exec requiring approval sanitizes PII in command before storing]] - rationale - gateway/tests/test_security_fixes.py
- [[SSH execute builds command with StrictHostKeyChecking=yes]] - rationale - gateway/tests/test_security_fixes.py
- [[SSHConfig]] - code - gateway/ingest_api/ssh_config.py
- [[SSHHostConfig]] - code - gateway/ingest_api/ssh_config.py
- [[Set up app state and provide TestClient.]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[Source code uses StrictHostKeyChecking=yes]] - rationale - gateway/tests/test_security_fixes.py
- [[Test SSH disabled returns 503 (Finding 12)]] - rationale - gateway/tests/test_ssh_proxy.py
- [[Test require_approval=false executes directly (Finding 5)]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[TestApprovalQueuePIISanitization]] - code - gateway/tests/test_security_fixes.py
- [[TestSSHDisabled]] - code - gateway/tests/test_ssh_proxy.py
- [[TestSSHHosts]] - code - gateway/tests/test_ssh_endpoints.py
- [[TestSSHRequireApprovalFalse]] - code - gateway/tests/test_ssh_endpoints.py
- [[TestSSHStrictHostKeyChecking]] - code - gateway/tests/test_security_fixes.py
- [[Tests for SSH API endpoints]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[Tests for SSH Proxy module]] - rationale - gateway/tests/test_ssh_proxy.py
- [[Top-level SSH proxy configuration]] - rationale - gateway/ingest_api/ssh_config.py
- [[Verify SSH proxy uses StrictHostKeyChecking=yes, not accept-new]] - rationale - gateway/tests/test_security_fixes.py
- [[auth_headers()]] - code - gateway/tests/test_ssh_endpoints.py
- [[client()_4]] - code - gateway/tests/test_ssh_endpoints.py
- [[field_validator_1]] - code
- [[fixture_49]] - code
- [[fixture_50]] - code
- [[mock_create_subprocess()]] - code - gateway/tests/test_security_fixes.py
- [[proxy()_1]] - code - gateway/tests/test_ssh_proxy.py
- [[proxy.py]] - code - gateway/ssh_proxy/proxy.py
- [[ssh_config()]] - code - gateway/tests/test_ssh_endpoints.py
- [[ssh_config()_1]] - code - gateway/tests/test_ssh_proxy.py
- [[ssh_config.py_2]] - code - gateway/ingest_api/ssh_config.py
- [[test_config_with_ssh()]] - code - gateway/tests/test_ssh_endpoints.py
- [[test_ssh_endpoints.py]] - code - gateway/tests/test_ssh_endpoints.py
- [[test_ssh_proxy.py]] - code - gateway/tests/test_ssh_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_ssh_endpointspy
SORT file.name ASC
```

## Connections to other communities
- 28 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 17 edges to [[_COMMUNITY_SSHProxy]]
- 9 edges to [[_COMMUNITY_PIIConfig]]
- 8 edges to [[_COMMUNITY_SSHResult]]
- 6 edges to [[_COMMUNITY_test_security_fixes.py]]
- 5 edges to [[_COMMUNITY_AgentTarget]]
- 5 edges to [[_COMMUNITY_ApprovalRequest]]
- 4 edges to [[_COMMUNITY_EdgeStore]]
- 4 edges to [[_COMMUNITY_TestConfigValidation]]
- 2 edges to [[_COMMUNITY_TestExecute]]
- 2 edges to [[_COMMUNITY_app]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY__b64]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_pydantic]]

## Top bridge nodes
- [[test_ssh_endpoints.py]] - degree 32, connects to 9 communities
- [[TestSSHRequireApprovalFalse]] - degree 17, connects to 8 communities
- [[dot-no_approval_client()]] - degree 15, connects to 8 communities
- [[proxy.py]] - degree 12, connects to 6 communities
- [[client()_4]] - degree 9, connects to 6 communities
