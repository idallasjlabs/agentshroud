---
type: community
members: 11
---

# _gate_fakes

**Members:** 11 nodes

## Members
- [[A scan-before.json from before this change has counts, not IDs.]] - rationale - gateway/tests/test_docker_overload_guards.py
- [[_baseline()]] - code - gateway/tests/test_docker_overload_guards.py
- [[_built_gate()]] - code - gateway/tests/test_docker_overload_guards.py
- [[_gate_fakes()]] - code - gateway/tests/test_docker_overload_guards.py
- [[crits {substring of image ref CVE ids} for the fake trivy.]] - rationale - gateway/tests/test_docker_overload_guards.py
- [[test_baseline_without_ids_is_judged_strictly()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_clean_build_still_passes()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_critical_already_in_the_running_image_does_not_block()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_critical_new_in_the_build_blocks()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_image_missing_from_the_baseline_is_judged_strictly()]] - code - gateway/tests/test_docker_overload_guards.py
- [[test_without_a_baseline_every_critical_blocks()]] - code - gateway/tests/test_docker_overload_guards.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_gate_fakes
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_test_docker_overload_guards.py]]
- 2 edges to [[_COMMUNITY__bash]]
- 1 edge to [[_COMMUNITY_Path_1]]

## Top bridge nodes
- [[_gate_fakes()]] - degree 10, connects to 3 communities
- [[_built_gate()]] - degree 8, connects to 2 communities
- [[_baseline()]] - degree 4, connects to 1 community
- [[test_baseline_without_ids_is_judged_strictly()]] - degree 4, connects to 1 community
- [[test_critical_already_in_the_running_image_does_not_block()]] - degree 4, connects to 1 community
