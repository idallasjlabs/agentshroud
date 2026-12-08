---
type: community
members: 9
---

# get_engine

**Members:** 9 nodes

## Members
- [[dot-test_auto_detect_priority()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_explicit_apple()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_explicit_docker()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_explicit_podman()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_invalid_runtime()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_no_runtime_available()]] - code - gateway/tests/test_runtime_engines.py
- [[Return an appropriate container engine instance. Args preference Explicit…]] - rationale - gateway/runtime/__init__.py
- [[TestGetEngine]] - code - gateway/tests/test_runtime_engines.py
- [[get_engine()]] - code - gateway/runtime/__init__.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/get_engine
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_patch]]
- 2 edges to [[_COMMUNITY_ContainerEngine]]
- 2 edges to [[_COMMUNITY_test_runtime_engines.py]]
- 2 edges to [[_COMMUNITY_DockerEngine]]
- 2 edges to [[_COMMUNITY_PodmanEngine]]
- 2 edges to [[_COMMUNITY_AppleContainerEngine]]
- 2 edges to [[_COMMUNITY_RuntimeConfig]]
- 1 edge to [[_COMMUNITY_detect_runtime]]
- 1 edge to [[_COMMUNITY_test_dashboard.py]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_ServiceManager]]

## Top bridge nodes
- [[get_engine()]] - degree 19, connects to 10 communities
- [[TestGetEngine]] - degree 10, connects to 4 communities
- [[dot-test_auto_detect_priority()]] - degree 3, connects to 1 community
- [[dot-test_explicit_apple()]] - degree 3, connects to 1 community
- [[dot-test_explicit_docker()]] - degree 3, connects to 1 community
