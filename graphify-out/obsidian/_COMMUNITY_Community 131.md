---
type: community
members: 45
---

# Community 131

**Members:** 45 nodes

## Members
- [[.__init__()_83]] - code - gateway/ssh_proxy/proxy.py
- [[.is_auto_approved()]] - code - gateway/ssh_proxy/proxy.py
- [[.test_absolute_path_accepted()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_backtick_rejected()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_home_tilde_accepted()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_is_auto_approved_no()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_is_auto_approved_unknown_host()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_is_auto_approved_yes()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_pipe_rejected()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_relative_path_rejected()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_semicolon_rejected()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_validate_auto_approve_exact_only()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_allowed()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_backslash_n_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_carriage_return_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_denied()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_dollar_brace_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_dollar_var_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_global_denied()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_injection_blocked_and()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_injection_blocked_backticks()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_injection_blocked_dollar_paren()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_injection_blocked_or()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_injection_blocked_pipe()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_injection_blocked_semicolon()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_newline_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_not_in_allowlist()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_command_unknown_host()]] - code - gateway/tests/test_ssh_proxy.py
- [[.test_validate_empty_command()]] - code - gateway/tests/test_ssh_proxy.py
- [[.validate_command()]] - code - gateway/ssh_proxy/proxy.py
- [[.validate_cwd()]] - code - gateway/ssh_proxy/proxy.py
- [[.validate_write_file()]] - code - gateway/ssh_proxy/proxy.py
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
TABLE source_file, type FROM #community/Community_131
SORT file.name ASC
```

## Connections to other communities
- 22 edges to [[_COMMUNITY_Community 2]]
- 14 edges to [[_COMMUNITY_Community 211]]
- 7 edges to [[_COMMUNITY_Community 348]]
- 5 edges to [[_COMMUNITY_Community 1604]]
- 3 edges to [[_COMMUNITY_Community 1]]
- 2 edges to [[_COMMUNITY_Community 460]]
- 2 edges to [[_COMMUNITY_Community 1506]]
- 1 edge to [[_COMMUNITY_Community 0]]
- 1 edge to [[_COMMUNITY_Community 18]]
- 1 edge to [[_COMMUNITY_Community 1023]]

## Top bridge nodes
- [[SSHProxy]] - degree 90, connects to 10 communities
- [[TestValidateCommand]] - degree 14, connects to 1 community
- [[TestSSHValidateCwd]] - degree 9, connects to 1 community
- [[TestInjectionNewline]] - degree 9, connects to 1 community
- [[TestIsAutoApproved]] - degree 5, connects to 1 community