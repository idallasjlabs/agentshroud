---
type: community
members: 10
---

# .claude/settings.json (hook + permission wiring)

**Members:** 10 nodes

## Members
- [[.test_delete_entry_removes_it()]] - code - gateway/tests/test_audit_chain.py
- [[.test_delete_nonexistent_returns_false()]] - code - gateway/tests/test_audit_chain.py
- [[.test_entry_retrieval_by_id()]] - code - gateway/tests/test_audit_chain.py
- [[.test_nonexistent_entry_returns_none()]] - code - gateway/tests/test_audit_chain.py
- [[Can retrieve specific entry by ID for verification.]] - rationale - gateway/tests/test_audit_chain.py
- [[Deleted entry is gone (right to erasure).]] - rationale - gateway/tests/test_audit_chain.py
- [[Deleting nonexistent entry returns False.]] - rationale - gateway/tests/test_audit_chain.py
- [[Looking up nonexistent entry returns None.]] - rationale - gateway/tests/test_audit_chain.py
- [[Tamper detection at various chain positions.]] - rationale - gateway/tests/test_audit_chain.py
- [[TestTamperDetection]] - code - gateway/tests/test_audit_chain.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/claude/settingsjson_hook__permission_wiring
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_KillSwitchMonitor]]

## Top bridge nodes
- [[TestTamperDetection]] - degree 8, connects to 1 community