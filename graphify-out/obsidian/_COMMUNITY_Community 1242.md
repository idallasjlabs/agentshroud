---
type: community
members: 8
---

# Community 1242

**Members:** 8 nodes

## Members
- [[.test_concurrent_log_event_single_store_keeps_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[.test_concurrent_log_event_two_connections_keeps_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[Concurrent log_event calls must not fork the SHA-256 chain (SCRUM-204).]] - rationale - gateway/tests/test_audit_export.py
- [[TestAuditStoreConcurrentAppend]] - code - gateway/tests/test_audit_export.py
- [[Two stores sharing one SQLite file (e.g. two workers) must not fork the chain.]] - rationale - gateway/tests/test_audit_export.py
- [[_assert_linear_chain()]] - code - gateway/tests/test_audit_export.py
- [[_chain_rows()]] - code - gateway/tests/test_audit_export.py
- [[test_audit_export.py]] - code - gateway/tests/test_audit_export.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1242
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Community 392]]
- 3 edges to [[_COMMUNITY_Community 510]]
- 3 edges to [[_COMMUNITY_Community 436]]
- 2 edges to [[_COMMUNITY_Community 1007]]
- 1 edge to [[_COMMUNITY_Community 981]]
- 1 edge to [[_COMMUNITY_Community 986]]
- 1 edge to [[_COMMUNITY_Community 1083]]

## Top bridge nodes
- [[test_audit_export.py]] - degree 12, connects to 7 communities
- [[TestAuditStoreConcurrentAppend]] - degree 8, connects to 4 communities
- [[.test_concurrent_log_event_two_connections_keeps_linear_chain()]] - degree 5, connects to 1 community
- [[.test_concurrent_log_event_single_store_keeps_linear_chain()]] - degree 4, connects to 1 community