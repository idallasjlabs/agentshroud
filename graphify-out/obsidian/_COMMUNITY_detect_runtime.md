---
type: community
members: 8
---

# detect_runtime

**Members:** 8 nodes

## Members
- [[dot-test_detect_apple()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_detect_docker()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_detect_multiple()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_detect_none()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_detect_podman()]] - code - gateway/tests/test_runtime_engines.py
- [[Auto-detect which container runtimes are available on this system.]] - rationale - gateway/runtime/__init__.py
- [[TestDetectRuntime]] - code - gateway/tests/test_runtime_engines.py
- [[detect_runtime()]] - code - gateway/runtime/__init__.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/detect_runtime
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_api.py]]
- 5 edges to [[_COMMUNITY_patch]]
- 2 edges to [[_COMMUNITY_test_runtime_engines.py]]
- 1 edge to [[_COMMUNITY_get_engine]]
- 1 edge to [[_COMMUNITY_ContainerEngine]]

## Top bridge nodes
- [[detect_runtime()]] - degree 14, connects to 4 communities
- [[TestDetectRuntime]] - degree 6, connects to 1 community
- [[dot-test_detect_apple()]] - degree 3, connects to 1 community
- [[dot-test_detect_docker()]] - degree 3, connects to 1 community
- [[dot-test_detect_multiple()]] - degree 3, connects to 1 community
