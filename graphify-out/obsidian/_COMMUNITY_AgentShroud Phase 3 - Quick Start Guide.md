---
type: community
members: 10
---

# AgentShroud Phase 3 - Quick Start Guide

**Members:** 10 nodes

## Members
- [[.test_scoped_ws_token_is_single_use()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_accepts_scoped_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_rejects_empty_token()]] - code - gateway/tests/test_security_fixes.py
- [[.test_ws_activity_rejects_master_token()]] - code - gateway/tests/test_security_fixes.py
- [[Management WebSocket endpoints should use scoped tokens, not master auth.]] - rationale - gateway/tests/test_security_fixes.py
- [[Scoped WS token should be consumed after first use (single-use)]] - rationale - gateway/tests/test_security_fixes.py
- [[TestManagementWSTokenScoping]] - code - gateway/tests/test_security_fixes.py
- [[WS wsactivity should accept scoped ws_ token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsactivity should reject empty token]] - rationale - gateway/tests/test_security_fixes.py
- [[WS wsactivity should reject master auth token (R3-L4)]] - rationale - gateway/tests/test_security_fixes.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Phase_3_-_Quick_Start_Guide
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 2 edges to [[_COMMUNITY_test_e2e.py]]
- 1 edge to [[_COMMUNITY_test_redteam_probes.py]]

## Top bridge nodes
- [[TestManagementWSTokenScoping]] - degree 9, connects to 2 communities
- [[.test_ws_activity_accepts_scoped_token()]] - degree 3, connects to 1 community
- [[.test_scoped_ws_token_is_single_use()]] - degree 3, connects to 1 community