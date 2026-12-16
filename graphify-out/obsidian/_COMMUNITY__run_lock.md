---
type: community
members: 9
---

# _run_lock

**Members:** 9 nodes

## Members
- [[_age()]] - code - gateway/tests/test_docker_overload_guards.py
- [[_run_lock()]] - code - gateway/tests/test_docker_overload_guards.py
- [[parametrize_11]] - code
- [[test_exit_never_removes_another_runs_lock()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_lock_is_released_after_a_normal_run()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_lock_of_a_dead_owner_is_taken_over_at_once()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_lock_whose_pid_now_belongs_to_something_else_is_taken_over()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_lock_without_an_owner_falls_back_to_its_age()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_old_lock_with_a_live_owner_is_respected()]] - code - gateway/tests/test_docker_overload_guards.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_run_lock
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_test_docker_overload_guards.py]]
- 2 edges to [[_COMMUNITY_Path_1]]
- 1 edge to [[_COMMUNITY__bash]]

## Top bridge nodes
- [[_run_lock()]] - degree 9, connects to 3 communities
- [[_age()]] - degree 4, connects to 2 communities
- [[test_lock_without_an_owner_falls_back_to_its_age()]] - degree 4, connects to 1 community
- [[test_old_lock_with_a_live_owner_is_respected()]] - degree 3, connects to 1 community
- [[test_exit_never_removes_another_runs_lock()]] - degree 2, connects to 1 community
