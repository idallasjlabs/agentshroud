---
type: community
members: 26
---

# Community 549

**Members:** 26 nodes

## Members
- [[.execute()]] - code - gateway/ssh_proxy/proxy.py
- [[.test_non_auto_approved_executes_directly()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_auto_approved()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_command_not_in_allowlist()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_cwd_accepted_and_forwarded()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_cwd_invalid_rejects_400()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_cwd_none_forwards_none()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_cwd_relative_path_rejects_400()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_denied_command()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_injection_attempt()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_no_auth()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_requires_approval()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_exec_unknown_host()]] - code - gateway/tests/test_ssh_endpoints.py
- [[.test_ssh_history()]] - code - gateway/tests/test_ssh_endpoints.py
- [[Execute a command on a remote host via SSH.]] - rationale - gateway/ssh_proxy/proxy.py
- [[Omitting cwd passes cwd=None to proxy.execute().]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[Result of an SSH command execution]] - rationale - gateway/ssh_proxy/proxy.py
- [[SSHResult]] - code - gateway/ssh_proxy/proxy.py
- [[TestSSHExec]] - code - gateway/tests/test_ssh_endpoints.py
- [[TestSSHHistory]] - code - gateway/tests/test_ssh_endpoints.py
- [[When require_approval=false, non-auto-approved commands execute directly.]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[__init__.py_13]] - code - gateway/ssh_proxy/__init__.py
- [[cwd is validated and passed to proxy.execute().]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[cwd must be an absolute path.]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[cwd with shell metacharacters is rejected before execution.]] - rationale - gateway/tests/test_ssh_endpoints.py
- [[proxy.py]] - code - gateway/ssh_proxy/proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_549
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_Community 19]]
- 9 edges to [[_COMMUNITY_Community 60]]
- 7 edges to [[_COMMUNITY_Community 38]]
- 5 edges to [[_COMMUNITY_Community 141]]
- 4 edges to [[_COMMUNITY_Community 1239]]
- 3 edges to [[_COMMUNITY_Community 1]]
- 2 edges to [[_COMMUNITY_Community 208]]
- 2 edges to [[_COMMUNITY_Community 2]]

## Top bridge nodes
- [[TestSSHExec]] - degree 25, connects to 6 communities
- [[TestSSHHistory]] - degree 15, connects to 6 communities
- [[SSHResult]] - degree 25, connects to 4 communities
- [[proxy.py]] - degree 8, connects to 3 communities
- [[__init__.py_13]] - degree 3, connects to 1 community