---
type: community
members: 44
---

# SSHProxy

**Members:** 44 nodes

## Members
- [[dot-is_auto_approved()]] - code - gateway/ssh_proxy/proxy.py
- [[dot-test_absolute_path_accepted()]] - code - gateway/tests/test_ssh_endpoints.py
- [[dot-test_backtick_rejected()]] - code - gateway/tests/test_ssh_endpoints.py
- [[dot-test_home_tilde_accepted()]] - code - gateway/tests/test_ssh_endpoints.py
- [[dot-test_is_auto_approved_no()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_is_auto_approved_unknown_host()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_is_auto_approved_yes()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_pipe_rejected()]] - code - gateway/tests/test_ssh_endpoints.py
- [[dot-test_relative_path_rejected()]] - code - gateway/tests/test_ssh_endpoints.py
- [[dot-test_semicolon_rejected()]] - code - gateway/tests/test_ssh_endpoints.py
- [[dot-test_validate_auto_approve_exact_only()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_allowed()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_backslash_n_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_carriage_return_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_denied()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_dollar_brace_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_dollar_var_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_global_denied()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_injection_blocked_and()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_injection_blocked_backticks()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_injection_blocked_dollar_paren()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_injection_blocked_or()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_injection_blocked_pipe()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_injection_blocked_semicolon()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_newline_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_not_in_allowlist()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_unknown_host()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_empty_command()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-validate_command()]] - code - gateway/ssh_proxy/proxy.py
- [[dot-validate_cwd()]] - code - gateway/ssh_proxy/proxy.py
- [[dot-validate_write_file()]] - code - gateway/ssh_proxy/proxy.py
- [[Auto-approve must be exact match, not prefix (Finding 3)]] - rationale - gateway/tests/test_ssh_proxy.py
- [[Check if a command is auto-approved (no human approval needed). Auto-approve…]] - rationale - gateway/ssh_proxy/proxy.py
- [[SSH command proxy with validation and audit support]] - rationale - gateway/ssh_proxy/proxy.py
- [[SSHProxy]] - code - gateway/ssh_proxy/proxy.py
- [[Test newline-based injection attempts (Finding 11)]] - rationale - gateway/tests/test_ssh_proxy.py
- [[TestInjectionNewline]] - code - gateway/tests/test_ssh_proxy.py
- [[TestIsAutoApproved]] - code - gateway/tests/test_ssh_proxy.py
- [[TestSSHValidateCwd]] - code - gateway/tests/test_ssh_endpoints.py
- [[TestValidateCommand]] - code - gateway/tests/test_ssh_proxy.py
- [[Unit tests for SSHProxy.validate_cwd().]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[Validate a command against allowdeny lists and injection patterns. Returns…]] - rationale - gateway/ssh_proxy/proxy.py
- [[Validate a remote working-directory path. Must be absolute and shell-safe.]] - rationale - gateway/ssh_proxy/proxy.py
- [[Validate a structured sshwrite_file request (host, path, content). Returns…]] - rationale - gateway/ssh_proxy/proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SSHProxy
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_test_ssh_endpoints.py]]
- 15 edges to [[_COMMUNITY__b64]]
- 7 edges to [[_COMMUNITY_dot-test_write_file_non_numeric_stdout_falls_back_to_zero_bytes]]
- 5 edges to [[_COMMUNITY_TestExecute]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_dot-test_content_with_semicolon_backtick_redirect_round_trips_through_full_endpoint]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_SSHResult]]
- 2 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 1 edge to [[_COMMUNITY_test_security_fixes.py]]
- 1 edge to [[_COMMUNITY_make_event]]

## Top bridge nodes
- [[SSHProxy]] - degree 90, connects to 11 communities
- [[TestValidateCommand]] - degree 14, connects to 1 community
- [[TestSSHValidateCwd]] - degree 9, connects to 1 community
- [[TestInjectionNewline]] - degree 9, connects to 1 community
- [[TestIsAutoApproved]] - degree 5, connects to 1 community
