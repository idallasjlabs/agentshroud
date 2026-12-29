---
type: community
members: 15
---

# Core Security Principles

**Members:** 15 nodes

## Members
- [[Create a router configuration for testing]] - rationale - gateway/tests/test_router.py
- [[Create a router instance for testing]] - rationale - gateway/tests/test_router.py
- [[Test health check for offline agent]] - rationale - gateway/tests/test_router.py
- [[Test health check for single target]] - rationale - gateway/tests/test_router.py
- [[Test health check with healthy agent]] - rationale - gateway/tests/test_router.py
- [[Test listing all configured targets]] - rationale - gateway/tests/test_router.py
- [[load_config computes CORS origins from the configured port.]] - rationale - gateway/tests/test_router.py
- [[router()_1]] - code - gateway/tests/test_router.py
- [[router_config()]] - code - gateway/tests/test_router.py
- [[test_cors_origins_include_configured_port()]] - code - gateway/tests/test_router.py
- [[test_health_check_healthy_agent()]] - code - gateway/tests/test_router.py
- [[test_health_check_offline_agent()]] - code - gateway/tests/test_router.py
- [[test_health_check_single_target()]] - code - gateway/tests/test_router.py
- [[test_list_targets()]] - code - gateway/tests/test_router.py
- [[test_router.py]] - code - gateway/tests/test_router.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Core_Security_Principles
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_TestNormalizeForSpeech]]
- 5 edges to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 3 edges to [[_COMMUNITY_TestEgressTelegramNotify]]

## Top bridge nodes
- [[test_router.py]] - degree 20, connects to 3 communities
- [[router_config()]] - degree 3, connects to 1 community
- [[router()_1]] - degree 3, connects to 1 community
- [[test_cors_origins_include_configured_port()]] - degree 3, connects to 1 community