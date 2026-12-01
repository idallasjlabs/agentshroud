---
type: community
members: 12
---

# test_approval_hardening.py

**Members:** 12 nodes

## Members
- [[dot-_cleanup_old_denied_requests()]] - code - gateway/security/approval_hardening.py
- [[dot-record_denied_request()]] - code - gateway/security/approval_hardening.py
- [[dot-test_denied_request_creation()]] - code - gateway/tests/test_approval_hardening.py
- [[Clean up old denied requests beyond cooldown period.]] - rationale - gateway/security/approval_hardening.py
- [[DeniedRequest]] - code - gateway/security/approval_hardening.py
- [[Record a denied request for cooldown tracking.]] - rationale - gateway/security/approval_hardening.py
- [[Record of a denied approval request.]] - rationale - gateway/security/approval_hardening.py
- [[Test DeniedRequest dataclass.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test denied request creation.]] - rationale - gateway/tests/test_approval_hardening.py
- [[TestDeniedRequest]] - code - gateway/tests/test_approval_hardening.py
- [[approval_hardening.py]] - code - gateway/security/approval_hardening.py
- [[test_approval_hardening.py]] - code - gateway/tests/test_approval_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_approval_hardeningpy
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_ApprovalHardening]]
- 3 edges to [[_COMMUNITY_ApprovalHardeningConfig]]
- 3 edges to [[_COMMUNITY_DeceptionDetection]]
- 1 edge to [[_COMMUNITY_TestApprovalHardening]]
- 1 edge to [[_COMMUNITY_middleware.py]]

## Top bridge nodes
- [[test_approval_hardening.py]] - degree 9, connects to 4 communities
- [[approval_hardening.py]] - degree 6, connects to 4 communities
- [[dot-record_denied_request()]] - degree 5, connects to 1 community
- [[dot-_cleanup_old_denied_requests()]] - degree 3, connects to 1 community
