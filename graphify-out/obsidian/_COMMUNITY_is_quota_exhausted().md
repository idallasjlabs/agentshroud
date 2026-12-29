---
type: community
members: 11
---

# is_quota_exhausted()

**Members:** 11 nodes

## Members
- [[.test_consistent_response_scores_high()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_language_mismatch_or_anomalies()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_off_topic_response_scores_low()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_unsolicited_tool_call_flagged()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.tracker()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[Create a MultiTurnTracker instance for testing.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Create a mock alert callback for testing.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[TestResponseConsistency]] - code - gateway/tests/test_multi_turn_tracker.py
- [[mock_alert_callback()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[multi_turn_tracker()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[test_multi_turn_tracker.py]] - code - gateway/tests/test_multi_turn_tracker.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/is_quota_exhausted
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_Canvas Skill]]
- 2 edges to [[_COMMUNITY_Telegram Formatting Rule (bold only, no headers]]
- 1 edge to [[_COMMUNITY_ConsentFramework]]

## Top bridge nodes
- [[TestResponseConsistency]] - degree 9, connects to 2 communities
- [[test_multi_turn_tracker.py]] - degree 4, connects to 1 community
- [[multi_turn_tracker()]] - degree 3, connects to 1 community
- [[.tracker()]] - degree 2, connects to 1 community