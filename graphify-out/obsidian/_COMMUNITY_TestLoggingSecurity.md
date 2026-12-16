---
type: community
members: 13
---

# TestLoggingSecurity

**Members:** 13 nodes

## Members
- [[dot-_make_record()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_aws_key_redaction()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_aws_key_redaction_via_pattern()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_credit_card_in_logs()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_env_guard_command_check()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_env_guard_monitoring()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_env_guard_scrub_output()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_git_guard_scan_repo()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_github_token_redaction()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_jwt_redaction()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_ssn_redaction_in_logs()]] - code - gateway/tests/test_security_audit.py
- [[Test log sanitization and information leakage prevention.]] - rationale - gateway/tests/test_security_audit.py
- [[TestLoggingSecurity]] - code - gateway/tests/test_security_audit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestLoggingSecurity
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_EnvironmentGuard]]
- 2 edges to [[_COMMUNITY_GitGuard]]
- 1 edge to [[_COMMUNITY_test_security_audit.py]]
- 1 edge to [[_COMMUNITY_FileSandbox]]
- 1 edge to [[_COMMUNITY_deep_security_test]]

## Top bridge nodes
- [[TestLoggingSecurity]] - degree 17, connects to 5 communities
- [[dot-test_env_guard_command_check()]] - degree 2, connects to 1 community
- [[dot-test_env_guard_monitoring()]] - degree 2, connects to 1 community
- [[dot-test_env_guard_scrub_output()]] - degree 2, connects to 1 community
- [[dot-test_git_guard_scan_repo()]] - degree 2, connects to 1 community
