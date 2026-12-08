---
type: community
members: 16
---

# .escalate_to

**Members:** 16 nodes

## Members
- [[dot-_action()]] - code - gateway/security/progressive_lockdown.py
- [[dot-_claim_notify()]] - code - gateway/security/progressive_lockdown.py
- [[dot-_effective_level()]] - code - gateway/security/progressive_lockdown.py
- [[dot-_get_state()]] - code - gateway/security/progressive_lockdown.py
- [[dot-_refresh()]] - code - gateway/security/progressive_lockdown.py
- [[dot-escalate_to()]] - code - gateway/security/progressive_lockdown.py
- [[dot-record_block()]] - code - gateway/security/progressive_lockdown.py
- [[Apply decay (if enabled) and recompute the principal's level.]] - rationale - gateway/security/progressive_lockdown.py
- [[Jump a principal directly to `level` (never lowers its current level). The…]] - rationale - gateway/security/progressive_lockdown.py
- [[LockdownAction]] - code - gateway/security/progressive_lockdown.py
- [[Record one blocked request for a principal and return the resulting action.…]] - rationale - gateway/security/progressive_lockdown.py
- [[Return True the first time `level` is reached; mark it as notified.]] - rationale - gateway/security/progressive_lockdown.py
- [[UserLockdownState]] - code - gateway/security/progressive_lockdown.py
- [[What the caller should do in response to this block.]] - rationale - gateway/security/progressive_lockdown.py
- [[_level_for_count()]] - code - gateway/security/progressive_lockdown.py
- [[_max_level()]] - code - gateway/security/progressive_lockdown.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/escalate_to
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_test_soc_edge.py]]
- 7 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 1 edge to [[_COMMUNITY_dot-get_status]]
- 1 edge to [[_COMMUNITY_dot-level_of]]

## Top bridge nodes
- [[dot-_refresh()]] - degree 8, connects to 3 communities
- [[dot-escalate_to()]] - degree 10, connects to 2 communities
- [[dot-_effective_level()]] - degree 7, connects to 2 communities
- [[dot-_claim_notify()]] - degree 6, connects to 2 communities
- [[dot-_action()]] - degree 5, connects to 2 communities
