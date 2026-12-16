---
type: community
members: 14
---

# ModeRequest

**Members:** 14 nodes

## Members
- [[dot-test_custom_revert_minutes()]] - code - gateway/tests/test_observatory_mode.py
- [[dot-test_default_revert_minutes()]] - code - gateway/tests/test_observatory_mode.py
- [[dot-test_get_mode_default_enforce()]] - code - gateway/tests/test_web_api_coverage.py
- [[dot-test_mode_request_defaults()]] - code - gateway/tests/test_web_api_coverage.py
- [[dot-test_set_mode_cancels_previous_revert_task()]] - code - gateway/tests/test_web_api_coverage.py
- [[dot-test_set_mode_clamps_high_revert()]] - code - gateway/tests/test_web_api_coverage.py
- [[dot-test_set_mode_enforce_revert_task_is_noop()]] - code - gateway/tests/test_web_api_coverage.py
- [[dot-test_set_mode_invalid_returns_400()]] - code - gateway/tests/test_web_api_coverage.py
- [[dot-test_set_mode_monitor_auto_reverts()]] - code - gateway/tests/test_web_api_coverage.py
- [[dot-test_valid_modes_constant()]] - code - gateway/tests/test_observatory_mode.py
- [[ModeRequest]] - code - gateway/web/api.py
- [[TestMode]] - code - gateway/tests/test_web_api_coverage.py
- [[TestModeRequestModel]] - code - gateway/tests/test_observatory_mode.py
- [[fake_sleep()_1]] - code - gateway/tests/test_web_api_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ModeRequest
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_set_mode]]
- 3 edges to [[_COMMUNITY_AsyncMock]]
- 2 edges to [[_COMMUNITY_test_observatory_mode.py]]
- 2 edges to [[_COMMUNITY_test_web_api_coverage.py]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_RuntimeConfig]]

## Top bridge nodes
- [[ModeRequest]] - degree 18, connects to 5 communities
- [[TestMode]] - degree 9, connects to 1 community
- [[TestModeRequestModel]] - degree 5, connects to 1 community
- [[dot-test_set_mode_clamps_high_revert()]] - degree 3, connects to 1 community
- [[dot-test_set_mode_enforce_revert_task_is_noop()]] - degree 3, connects to 1 community
