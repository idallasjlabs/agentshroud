---
type: community
members: 24
---

# auto_remediate_cves.py

**Members:** 24 nodes

## Members
- [[.__init__()_37]] - code - gateway/proxy/forwarder.py
- [[.forward()_1]] - code - gateway/proxy/forwarder.py
- [[.forward()_4]] - code - gateway/tests/test_e2e_proxy.py
- [[.get_stats()_2]] - code - gateway/proxy/forwarder.py
- [[.health_check()_1]] - code - gateway/proxy/forwarder.py
- [[.set_response_handler()]] - code - gateway/proxy/forwarder.py
- [[Any_23]] - code - gateway/proxy/forwarder.py
- [[Check if the OpenClaw backend is healthy.]] - rationale - gateway/proxy/forwarder.py
- [[Configuration for the HTTP forwarder.]] - rationale - gateway/proxy/forwarder.py
- [[Forward a request to the OpenClaw backend.]] - rationale - gateway/proxy/forwarder.py
- [[ForwardResult]] - code - gateway/proxy/forwarder.py
- [[ForwarderConfig]] - code - gateway/proxy/forwarder.py
- [[Forwards sanitized requests to the OpenClaw backend.      In production, uses ai]] - rationale - gateway/proxy/forwarder.py
- [[HTTPForwarder]] - code - gateway/proxy/forwarder.py
- [[Result of forwarding a request.]] - rationale - gateway/proxy/forwarder.py
- [[Set a mock response handler for testing.]] - rationale - gateway/proxy/forwarder.py
- [[Verify forwarder handles errors gracefully.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[Verify forwarder mock works correctly.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[forwarder()_1]] - code - gateway/tests/test_e2e_proxy.py
- [[forwarder.py]] - code - gateway/proxy/forwarder.py
- [[healthy_forwarder()]] - code - gateway/tests/test_canary.py
- [[test_forwarder_error_handling()]] - code - gateway/tests/test_e2e_proxy.py
- [[test_forwarder_mock()]] - code - gateway/tests/test_e2e_proxy.py
- [[unhealthy_forwarder()]] - code - gateway/tests/test_canary.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/auto_remediate_cvespy
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_triage-cve-mitigations.py]]
- 3 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 2 edges to [[_COMMUNITY_test_a2a_proxy.py]]

## Top bridge nodes
- [[HTTPForwarder]] - degree 13, connects to 1 community
- [[ForwarderConfig]] - degree 9, connects to 1 community
- [[test_forwarder_error_handling()]] - degree 5, connects to 1 community
- [[healthy_forwarder()]] - degree 3, connects to 1 community
- [[unhealthy_forwarder()]] - degree 3, connects to 1 community