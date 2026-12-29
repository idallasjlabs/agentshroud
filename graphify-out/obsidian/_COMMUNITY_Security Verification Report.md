---
type: community
members: 6
---

# Security Verification Report

**Members:** 6 nodes

## Members
- [[Returns a copy — never mutates the caller's headers dict in place.]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[_is_local_oom returns True for backend_unavailable 503 bodies.]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[oMLX's gemma-4-12B-it-4bit must win over the generic 'gemma' LM Studio     route]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[test_is_local_oom_detects_backend_unavailable()]] - code - gateway/tests/test_llm_proxy_local_parity.py
- [[test_local_backend_headers_does_not_mutate_input()]] - code - gateway/tests/test_llm_proxy_local_parity.py
- [[test_local_failover_base_routes_omlx_gemma_before_generic_gemma()]] - code - gateway/tests/test_llm_proxy_local_parity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Security_Verification_Report
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_test_voice_gateway.py]]

## Top bridge nodes
- [[test_local_failover_base_routes_omlx_gemma_before_generic_gemma()]] - degree 2, connects to 1 community
- [[test_local_backend_headers_does_not_mutate_input()]] - degree 2, connects to 1 community
- [[test_is_local_oom_detects_backend_unavailable()]] - degree 2, connects to 1 community