---
type: community
members: 12
---

# One Shroud Over Every Wire (founding mantra)

**Members:** 12 nodes

## Members
- [[.test_default_revert_minutes_is_30()]] - code - gateway/tests/test_observatory_mode.py
- [[.test_invalid_mode_returns_400()]] - code - gateway/tests/test_observatory_mode.py
- [[.test_response_includes_previous_mode()]] - code - gateway/tests/test_observatory_mode.py
- [[.test_response_includes_revert_minutes()]] - code - gateway/tests/test_observatory_mode.py
- [[.test_revert_minutes_clamped_max()]] - code - gateway/tests/test_observatory_mode.py
- [[.test_revert_minutes_clamped_min()]] - code - gateway/tests/test_observatory_mode.py
- [[.test_set_enforce_mode()]] - code - gateway/tests/test_observatory_mode.py
- [[.test_set_monitor_mode()]] - code - gateway/tests/test_observatory_mode.py
- [[.test_set_observatory_mode()]] - code - gateway/tests/test_observatory_mode.py
- [[TestSetMode]] - code - gateway/tests/test_observatory_mode.py
- [[revert_after_minutes above 480 is clamped to 480.]] - rationale - gateway/tests/test_observatory_mode.py
- [[revert_after_minutes below 1 is clamped to 1.]] - rationale - gateway/tests/test_observatory_mode.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/One_Shroud_Over_Every_Wire_founding_mantra
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_URLAnalyzer]]
- 1 edge to [[_COMMUNITY_test_security_integration.py]]
- 1 edge to [[_COMMUNITY_Community 1406]]
- 1 edge to [[_COMMUNITY_Community 1996]]

## Top bridge nodes
- [[TestSetMode]] - degree 14, connects to 5 communities