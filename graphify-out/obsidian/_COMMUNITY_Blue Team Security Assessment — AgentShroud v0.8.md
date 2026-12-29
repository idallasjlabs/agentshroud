---
type: community
members: 10
---

# Blue Team Security Assessment — AgentShroud v0.8

**Members:** 10 nodes

## Members
- [[.test_auto_detect_priority()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_explicit_apple()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_explicit_docker()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_explicit_podman()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_invalid_runtime()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_no_runtime_available()]] - code - gateway/tests/test_runtime_engines.py
- [[ContainerEngine]] - code - gateway/runtime/__init__.py
- [[Return an appropriate container engine instance.      Args         preference]] - rationale - gateway/runtime/__init__.py
- [[TestGetEngine]] - code - gateway/tests/test_runtime_engines.py
- [[get_engine()]] - code - gateway/runtime/__init__.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Blue_Team_Security_Assessment__AgentShroud_v08
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_ServiceManager]]
- 2 edges to [[_COMMUNITY_PodmanEngine]]
- 2 edges to [[_COMMUNITY_MCPAuditTrail]]
- 2 edges to [[_COMMUNITY_run_test()]]
- 2 edges to [[_COMMUNITY_ConfigIntegrityMonitor]]
- 1 edge to [[_COMMUNITY_UserSession]]
- 1 edge to [[_COMMUNITY_TestBuildCollaboratorSafeInfoResponse]]
- 1 edge to [[_COMMUNITY_GSDE&G Skills Reference Guide]]
- 1 edge to [[_COMMUNITY_PermissionLevel]]
- 1 edge to [[_COMMUNITY_Skill UX Expert (UX)]]

## Top bridge nodes
- [[TestGetEngine]] - degree 12, connects to 5 communities
- [[get_engine()]] - degree 13, connects to 4 communities
- [[ContainerEngine]] - degree 5, connects to 4 communities