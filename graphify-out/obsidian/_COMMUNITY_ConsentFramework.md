---
type: community
members: 57
---

# ConsentFramework

**Members:** 57 nodes

## Members
- [[.test_agent_response_analysis()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_alert_callbacks()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_basic_message_tracking()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_blocked_session_behavior()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_consistent_response_scores_high()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_credential_detection()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_cumulative_scoring()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_disabled_tracker()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_edge_cases()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_file_reference_detection()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_global_stats()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_infrastructure_detection()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_initialization()_1]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_language_mismatch_or_anomalies()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_off_topic_response_scores_low()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_pii_fragment_detection()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_repeated_query_detection()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_sequential_extraction_detection()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_session_blocking()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_session_cleanup()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_session_reset()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_session_stats()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_system_info_detection()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_threshold_warnings()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_tool_name_detection()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.test_unsolicited_tool_call_flagged()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[.tracker()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[Create a MultiTurnTracker instance for testing.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Create a mock alert callback for testing.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test alert callback functionality.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test analysis of agent responses for potential leaks.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test basic message tracking functionality.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test behavior of blocked sessions.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test cases for MultiTurnTracker class.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test cleanup of old sessions.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test detection of PII fragment patterns.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test detection of credential-related queries.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test detection of file reference patterns.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test detection of infrastructure-related queries.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test detection of repeated queries with different phrasing.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test detection of sequential extraction patterns.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test detection of system information queries.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test detection of tool inventory queries.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test edge cases and error conditions.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test getting global statistics.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test getting session statistics.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test proper initialization of MultiTurnTracker.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test session reset functionality.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test that disabled tracker doesn't track or score.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test that scores accumulate across turns.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test that sessions get blocked at high scores.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[Test threshold-based warning system.]] - rationale - gateway/tests/test_multi_turn_tracker.py
- [[TestMultiTurnTracker_1]] - code - gateway/tests/test_multi_turn_tracker.py
- [[TestResponseConsistency]] - code - gateway/tests/test_multi_turn_tracker.py
- [[mock_alert_callback()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[multi_turn_tracker()]] - code - gateway/tests/test_multi_turn_tracker.py
- [[test_multi_turn_tracker.py]] - code - gateway/tests/test_multi_turn_tracker.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ConsentFramework
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_Canvas Skill]]
- 4 edges to [[_COMMUNITY_TelegramAPIProxy]]

## Top bridge nodes
- [[TestMultiTurnTracker_1]] - degree 27, connects to 2 communities
- [[TestResponseConsistency]] - degree 9, connects to 2 communities
- [[multi_turn_tracker()]] - degree 3, connects to 1 community
- [[.test_disabled_tracker()]] - degree 3, connects to 1 community
- [[.tracker()]] - degree 2, connects to 1 community