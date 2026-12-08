---
type: community
members: 34
---

# test_shared_memory_write_acl.py

**Members:** 34 nodes

## Members
- [[dot-test_cross_group_member_write_is_blocked()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_foreign_writer_blocked()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_group_write_io_failure_returns_false()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_legacy_no_author_write_still_appends()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_legacy_no_rbac_write_still_appends()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_member_write_succeeds()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_non_member_write_is_blocked()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_owner_write_into_user_memory_succeeds()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_owner_write_succeeds()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_self_write_succeeds()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_unknown_group_write_is_blocked()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[dot-test_user_write_io_failure_returns_false()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[A legitimate group member's write lands.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[A member of group B cannot write into group A's memory.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[A non-owner author cannot write into another user's private memory.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[A user may write into their own private memory.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[A user who is NOT a member of the target group cannot poison its memory.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[Back-compat existing callers that pass no author_idrbac_config keep working.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[Back-compat with no RBAC context supplied, the namespace-isolation callers…]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[If the underlying session store raises, the authorized write reports failure…]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[TDD — WS-E finding RT-5 (HIGH) shared-memory write access control. Before this…]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[TestGroupMemoryWriteACL]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[TestUserMemoryWriteACL]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[TestWriteFailurePath]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[The owner may write into any group's memory.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[The owner may write into any user's private memory.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[Writing to a group that does not exist in the RBAC config is denied.]] - rationale - gateway/tests/test_shared_memory_write_acl.py
- [[_boom()_1]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[_boom()_2]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[fixture_15]] - code
- [[rbac()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[session_manager()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[shared_memory()]] - code - gateway/tests/test_shared_memory_write_acl.py
- [[test_shared_memory_write_acl.py]] - code - gateway/tests/test_shared_memory_write_acl.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_shared_memory_write_aclpy
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_UserSessionManager]]
- 3 edges to [[_COMMUNITY_TeamsConfig]]
- 3 edges to [[_COMMUNITY_SharedMemoryManager]]
- 3 edges to [[_COMMUNITY_RBACConfig]]

## Top bridge nodes
- [[test_shared_memory_write_acl.py]] - degree 16, connects to 4 communities
- [[rbac()]] - degree 4, connects to 2 communities
- [[session_manager()]] - degree 3, connects to 1 community
- [[shared_memory()]] - degree 3, connects to 1 community
