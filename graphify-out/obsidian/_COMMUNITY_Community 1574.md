---
type: community
members: 6
---

# Community 1574

**Members:** 6 nodes

## Members
- [[._sanitize_reason()]] - code - gateway/proxy/telegram_proxy.py
- [[.test_sanitize_reason_preserves_simple_text()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_sanitize_reason_strips_file_paths()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_sanitize_reason_strips_module_paths()]] - code - gateway/tests/test_round2_hardening.py
- [[Strip internal paths and module names from block reasons before user display.]] - rationale - gateway/proxy/telegram_proxy.py
- [[TestNotifyUserBlockedSanitization]] - code - gateway/tests/test_round2_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1574
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_Community 16]]
- 1 edge to [[_COMMUNITY_Community 30]]
- 1 edge to [[_COMMUNITY_Community 35]]

## Top bridge nodes
- [[._sanitize_reason()]] - degree 7, connects to 2 communities
- [[TestNotifyUserBlockedSanitization]] - degree 5, connects to 2 communities