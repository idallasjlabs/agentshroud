---
type: community
members: 7
---

# SSHWriteResult

**Members:** 7 nodes

## Members
- [[dot-test_write_file_success_and_denial_both_create_distinct_ledger_entries()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_success_creates_matching_ledger_entry()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[Both outcomes append to the SAME audit trail — a denial is not silently dropped…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Gap coverage confirm a real audit-ledger row is created for BOTH a successful…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Result of a structured SSH file-write operation (SSHProxy.write_file())]] - rationale - gateway/ssh_proxy/proxy.py
- [[SSHWriteResult]] - code - gateway/ssh_proxy/proxy.py
- [[TestSSHWriteFileLedgerAudit]] - code - gateway/tests/test_ssh_write_file_endpoint.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SSHWriteResult
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY__b64]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_SSHProxy]]

## Top bridge nodes
- [[SSHWriteResult]] - degree 10, connects to 3 communities
- [[TestSSHWriteFileLedgerAudit]] - degree 5, connects to 1 community
- [[dot-test_write_file_success_and_denial_both_create_distinct_ledger_entries()]] - degree 4, connects to 1 community
- [[dot-test_write_file_success_creates_matching_ledger_entry()]] - degree 3, connects to 1 community
