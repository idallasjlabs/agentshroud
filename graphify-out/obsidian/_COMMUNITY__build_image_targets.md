---
type: community
members: 4
---

# _build_image_targets

**Members:** 4 nodes

## Members
- [[._cleanup_old_denied_requests()]] - code - gateway/security/approval_hardening.py
- [[.record_denied_request()]] - code - gateway/security/approval_hardening.py
- [[Clean up old denied requests beyond cooldown period.]] - rationale - gateway/security/approval_hardening.py
- [[Record a denied request for cooldown tracking.]] - rationale - gateway/security/approval_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_build_image_targets
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_KeyRotationManager]]
- 1 edge to [[_COMMUNITY_test_a2a_proxy.py]]

## Top bridge nodes
- [[.record_denied_request()]] - degree 5, connects to 2 communities
- [[._cleanup_old_denied_requests()]] - degree 3, connects to 1 community