---
type: community
members: 50
---

# ContainerEngine

**Members:** 50 nodes

## Members
- [[dot-_run()]] - code - gateway/runtime/engine.py
- [[dot-build()]] - code - gateway/runtime/engine.py
- [[dot-compose_down()]] - code - gateway/runtime/engine.py
- [[dot-compose_up()]] - code - gateway/runtime/engine.py
- [[dot-exec()]] - code - gateway/runtime/engine.py
- [[dot-health_check()]] - code - gateway/runtime/engine.py
- [[dot-inspect()]] - code - gateway/runtime/engine.py
- [[dot-logs()]] - code - gateway/runtime/engine.py
- [[dot-network_create()]] - code - gateway/runtime/engine.py
- [[dot-network_rm()]] - code - gateway/runtime/engine.py
- [[dot-pause()]] - code - gateway/runtime/engine.py
- [[dot-ps()]] - code - gateway/runtime/apple_engine.py
- [[dot-ps()_1]] - code - gateway/runtime/docker_engine.py
- [[dot-ps()_2]] - code - gateway/runtime/engine.py
- [[dot-ps()_3]] - code - gateway/runtime/podman_engine.py
- [[dot-pull()]] - code - gateway/runtime/engine.py
- [[dot-push()]] - code - gateway/runtime/engine.py
- [[dot-rm()]] - code - gateway/runtime/engine.py
- [[dot-stop()]] - code - gateway/runtime/engine.py
- [[dot-test_defaults()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-test_with_data()]] - code - gateway/tests/test_runtime_engines.py
- [[dot-unpause()]] - code - gateway/runtime/engine.py
- [[dot-volume_create()]] - code - gateway/runtime/engine.py
- [[dot-volume_rm()]] - code - gateway/runtime/engine.py
- [[ABC]] - code
- [[Any_3]] - code
- [[Bring up services from a compose file.]] - rationale - gateway/runtime/engine.py
- [[Build an image. Returns the image idtag.]] - rationale - gateway/runtime/engine.py
- [[CompletedProcess]] - code
- [[ContainerEngine]] - code - gateway/runtime/engine.py
- [[ContainerInfo]] - code - gateway/runtime/engine.py
- [[Execute a command inside a running container.]] - rationale - gateway/runtime/engine.py
- [[Lightweight container metadata returned by psinspect.]] - rationale - gateway/runtime/engine.py
- [[Multi-runtime container abstraction layer. Supports Docker, Podman, and Apple…]] - rationale - gateway/runtime/__init__.py
- [[Pull an image from a registry.]] - rationale - gateway/runtime/engine.py
- [[Push an image to a registry.]] - rationale - gateway/runtime/engine.py
- [[Retrieve container logs.]] - rationale - gateway/runtime/engine.py
- [[Return True if the runtime is available and responsive.]] - rationale - gateway/runtime/engine.py
- [[Return detailed container metadata.]] - rationale - gateway/runtime/engine.py
- [[Run a CLI command and return the result.]] - rationale - gateway/runtime/engine.py
- [[Start a container. Returns container id.]] - rationale - gateway/runtime/engine.py
- [[Stop a running container.]] - rationale - gateway/runtime/engine.py
- [[Tear down services from a compose file.]] - rationale - gateway/runtime/engine.py
- [[TestContainerInfo]] - code - gateway/tests/test_runtime_engines.py
- [[Unified interface for container runtimes (Docker  Podman  Apple Containers).]] - rationale - gateway/runtime/engine.py
- [[apple_engine.py]] - code - gateway/runtime/apple_engine.py
- [[docker_engine.py]] - code - gateway/runtime/docker_engine.py
- [[engine.py]] - code - gateway/runtime/engine.py
- [[podman_engine.py]] - code - gateway/runtime/podman_engine.py
- [[runtime__init__.py]] - code - gateway/runtime/__init__.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ContainerEngine
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_AppleContainerEngine]]
- 5 edges to [[_COMMUNITY_DockerEngine]]
- 5 edges to [[_COMMUNITY_PodmanEngine]]
- 2 edges to [[_COMMUNITY_get_engine]]
- 2 edges to [[_COMMUNITY_test_runtime_engines.py]]
- 2 edges to [[_COMMUNITY_detect_runtime]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[runtime__init__.py]] - degree 13, connects to 6 communities
- [[ContainerEngine]] - degree 30, connects to 4 communities
- [[ContainerInfo]] - degree 16, connects to 4 communities
- [[apple_engine.py]] - degree 5, connects to 1 community
- [[docker_engine.py]] - degree 5, connects to 1 community
