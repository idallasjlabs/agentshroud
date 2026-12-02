---
type: community
members: 6
---

# Community 1587

**Members:** 6 nodes

## Members
- [[.test_audit_chain_hash_chained()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_blocked_message_has_audit_entry()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_forwarded_message_has_audit_entry()]] - code - gateway/tests/test_e2e_watchtower.py
- [[Audit chain is a hash chain each entry references the previous hash.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-08 Every pipeline event — block or forward — produces an audit entry.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[TestE2E08AuditChainIntegrity]] - code - gateway/tests/test_e2e_watchtower.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1587
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_Community 272]]
- 2 edges to [[_COMMUNITY_Community 519]]
- 1 edge to [[_COMMUNITY_Community 7]]

## Top bridge nodes
- [[TestE2E08AuditChainIntegrity]] - degree 6, connects to 2 communities
- [[.test_audit_chain_hash_chained()]] - degree 3, connects to 1 community
- [[.test_blocked_message_has_audit_entry()]] - degree 2, connects to 1 community
- [[.test_forwarded_message_has_audit_entry()]] - degree 2, connects to 1 community