---
type: community
members: 9
---

# TestInjectionNewline

**Members:** 9 nodes

## Members
- [[dot-test_validate_auto_approve_exact_only()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_backslash_n_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_carriage_return_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_dollar_brace_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_dollar_var_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[dot-test_validate_command_newline_injection()]] - code - gateway/tests/test_ssh_proxy.py
- [[Auto-approve must be exact match, not prefix (Finding 3)]] - rationale - gateway/tests/test_ssh_proxy.py
- [[Test newline-based injection attempts (Finding 11)]] - rationale - gateway/tests/test_ssh_proxy.py
- [[TestInjectionNewline]] - code - gateway/tests/test_ssh_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestInjectionNewline
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_lifespan.py]]

## Top bridge nodes
- [[TestInjectionNewline]] - degree 9, connects to 2 communities
- [[dot-test_validate_auto_approve_exact_only()]] - degree 3, connects to 1 community
- [[dot-test_validate_command_backslash_n_injection()]] - degree 2, connects to 1 community
- [[dot-test_validate_command_carriage_return_injection()]] - degree 2, connects to 1 community
- [[dot-test_validate_command_dollar_brace_injection()]] - degree 2, connects to 1 community
