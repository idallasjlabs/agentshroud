---
type: community
members: 9
---

# ._scan_for_canary

**Members:** 9 nodes

## Members
- [[dot-_scan_for_canary()]] - code - gateway/security/output_canary.py
- [[dot-check_response()_1]] - code - gateway/security/output_canary.py
- [[dot-get_status()]] - code - gateway/security/output_canary.py
- [[Any_16]] - code
- [[CanaryResult]] - code - gateway/security/output_canary.py
- [[Check if response contains the session's canary (prompt leakage detected).…]] - rationale - gateway/security/output_canary.py
- [[Result of checking a response for canary presence.]] - rationale - gateway/security/output_canary.py
- [[Return canary status for dashboard. Args session_id Session identifier…]] - rationale - gateway/security/output_canary.py
- [[Scan response text for a specific canary. Args session_id Session identifier…]] - rationale - gateway/security/output_canary.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_scan_for_canary
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_OutputCanary]]
- 1 edge to [[_COMMUNITY_output_canary.py]]

## Top bridge nodes
- [[dot-_scan_for_canary()]] - degree 5, connects to 1 community
- [[CanaryResult]] - degree 4, connects to 1 community
- [[dot-check_response()_1]] - degree 4, connects to 1 community
- [[dot-get_status()]] - degree 3, connects to 1 community
