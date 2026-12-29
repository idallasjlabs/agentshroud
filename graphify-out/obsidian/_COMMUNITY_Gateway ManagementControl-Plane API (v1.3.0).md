---
type: community
members: 13
---

# Gateway Management/Control-Plane API (v1.3.0)

**Members:** 13 nodes

## Members
- [[._mock_websocket()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_connects_to_bridge_port_with_ws_scheme_and_query()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_encoded_slash_in_query_value_is_relayed()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_relays_text_and_bytes_both_directions()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_traversal_in_path_closes_without_connecting()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_traversal_in_query_closes_without_connecting()]] - code - gateway/tests/test_main_endpoints.py
- [[.test_upstream_connect_failure_closes_gracefully()]] - code - gateway/tests/test_main_endpoints.py
- [[A deadunreachable bridge must not raise out of the route --         it closes t]] - rationale - gateway/tests/test_main_endpoints.py
- [[Relay the Hermes dashboard's WebSocket channels (apiws, apipub)     through]] - rationale - gateway/ingest_api/main.py
- [[TestHermesDashboardWsProxy]] - code - gateway/tests/test_main_endpoints.py
- [[Upstream URL must be ws (not http) at the bridge port, with         the cl]] - rationale - gateway/tests/test_main_endpoints.py
- [[hermes_dashboard_ws_proxy()]] - code - gateway/ingest_api/main.py
- [[hermes_dashboard_ws_proxy WebSocket counterpart of hermes_dashboard_proxy.]] - rationale - gateway/tests/test_main_endpoints.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Gateway_Management/Control-Plane_API_v130
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_TrustManager]]
- 4 edges to [[_COMMUNITY_.agentsskillsi-crSKILL]]
- 1 edge to [[_COMMUNITY_Canvas Skill]]
- 1 edge to [[_COMMUNITY_Skill Technical Illustrator (TI)]]

## Top bridge nodes
- [[TestHermesDashboardWsProxy]] - degree 11, connects to 3 communities
- [[hermes_dashboard_ws_proxy()]] - degree 10, connects to 1 community
- [[._mock_websocket()]] - degree 8, connects to 1 community
- [[.test_connects_to_bridge_port_with_ws_scheme_and_query()]] - degree 5, connects to 1 community
- [[.test_encoded_slash_in_query_value_is_relayed()]] - degree 4, connects to 1 community