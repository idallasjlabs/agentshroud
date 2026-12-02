---
type: community
members: 13
---

# Community 1023

**Members:** 13 nodes

## Members
- [[.test_write_file_remote_failure_returns_200_with_success_false()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_success_and_denial_both_create_distinct_ledger_entries()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_success_creates_matching_ledger_entry()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_valid_round_trip()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.write_file()]] - code - gateway/ssh_proxy/proxy.py
- [[Both outcomes append to the SAME audit trail — a denial is not silently dropped…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Gap coverage confirm a real audit-ledger row is created for BOTH a successful…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Mirrors sshexec a nonzero remote exit code is surfaced in the 200 response…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Result of a structured SSH file-write operation (SSHProxy.write_file())]] - rationale - gateway/ssh_proxy/proxy.py
- [[SSHWriteResult]] - code - gateway/ssh_proxy/proxy.py
- [[TestSSHWriteFileLedgerAudit]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[Valid request SSHProxy.write_file() is invoked with decoded pathcontent…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Write file content to a remote host via structured (non-shell-string)…]] - rationale - gateway/ssh_proxy/proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1023
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_Community 211]]
- 3 edges to [[_COMMUNITY_Community 2]]
- 1 edge to [[_COMMUNITY_Community 131]]

## Top bridge nodes
- [[SSHWriteResult]] - degree 10, connects to 2 communities
- [[TestSSHWriteFileLedgerAudit]] - degree 5, connects to 1 community
- [[.test_write_file_remote_failure_returns_200_with_success_false()]] - degree 4, connects to 1 community
- [[.test_write_file_valid_round_trip()]] - degree 4, connects to 1 community
- [[.test_write_file_success_and_denial_both_create_distinct_ledger_entries()]] - degree 4, connects to 1 community