---
type: community
members: 7
---

# patch

**Members:** 7 nodes

## Members
- [[dot-test_cleanup_old_denied_requests()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_cooldown_period_enforcement()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_different_requests_not_in_cooldown()]] - code - gateway/tests/test_approval_hardening.py
- [[Test cleanup of old denied requests.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test cooldown period enforcement for denied requests.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test that different requests are not affected by cooldown.]] - rationale - gateway/tests/test_approval_hardening.py
- [[patch_4]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/patch
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_TestApprovalHardening]]

## Top bridge nodes
- [[dot-test_cleanup_old_denied_requests()]] - degree 3, connects to 1 community
- [[dot-test_cooldown_period_enforcement()]] - degree 3, connects to 1 community
- [[dot-test_different_requests_not_in_cooldown()]] - degree 3, connects to 1 community
