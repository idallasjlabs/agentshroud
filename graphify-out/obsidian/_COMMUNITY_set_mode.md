---
type: community
members: 20
---

# set_mode

**Members:** 20 nodes

## Members
- [[dot-test_auto_revert_restores_enforce()]] - code - gateway/tests/test_observatory_mode.py
- [[dot-test_auto_revert_timer_logic()]] - code - gateway/tests/test_observatory_mode.py
- [[dot-test_get_observatory_mode_endpoint()]] - code - gateway/tests/test_observatory_mode.py
- [[dot-test_revert_task_created_on_put()]] - code - gateway/tests/test_observatory_mode.py
- [[dot-test_second_put_cancels_previous_task()]] - code - gateway/tests/test_observatory_mode.py
- [[dot-test_set_observatory_mode_endpoint()]] - code - gateway/tests/test_observatory_mode.py
- [[A revert task is created (and is an asyncio.Task).]] - rationale - gateway/tests/test_observatory_mode.py
- [[Auto-revert task sets mode back to enforce after delay.]] - rationale - gateway/tests/test_observatory_mode.py
- [[Integration tests for Observatory Mode API endpoints.]] - rationale - gateway/tests/test_observatory_mode.py
- [[Second PUT cancels the first revert task.]] - rationale - gateway/tests/test_observatory_mode.py
- [[Set AGENTSHROUD_MODE at runtime with automatic revert to 'enforce'.]] - rationale - gateway/web/api.py
- [[Test GET managemode endpoint returns correct structure.]] - rationale - gateway/tests/test_observatory_mode.py
- [[Test POST managemode endpoint requestresponse.]] - rationale - gateway/tests/test_observatory_mode.py
- [[Test auto-revert timer functionality.]] - rationale - gateway/tests/test_observatory_mode.py
- [[TestAutoRevert]] - code - gateway/tests/test_observatory_mode.py
- [[TestObservatoryModeAPI]] - code - gateway/tests/test_observatory_mode.py
- [[_auto_revert()]] - code - gateway/web/api.py
- [[asyncio_13]] - code
- [[fast_sleep()]] - code - gateway/tests/test_observatory_mode.py
- [[set_mode()]] - code - gateway/web/api.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/set_mode
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_test_observatory_mode.py]]
- 5 edges to [[_COMMUNITY_ModeRequest]]
- 2 edges to [[_COMMUNITY_TestObservatoryMode]]
- 1 edge to [[_COMMUNITY_RuntimeConfig]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[set_mode()]] - degree 9, connects to 4 communities
- [[asyncio_13]] - degree 8, connects to 2 communities
- [[dot-test_revert_task_created_on_put()]] - degree 6, connects to 2 communities
- [[TestAutoRevert]] - degree 5, connects to 2 communities
- [[dot-test_auto_revert_restores_enforce()]] - degree 6, connects to 1 community
