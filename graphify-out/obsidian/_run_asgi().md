---
source_file: "gateway/tests/test_dns_canvas_coverage.py"
type: "code"
community: "Community 345"
location: "L564"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_345
---

# _run_asgi()

## Connections
- [[.send()_2]] - `indirect_call` [INFERRED]
- [[.test_authorized_request_proxied_upstream()]] - `calls` [EXTRACTED]
- [[.test_lifespan_startup_shutdown()]] - `calls` [EXTRACTED]
- [[.test_relay_with_trusted_origin()]] - `calls` [EXTRACTED]
- [[.test_sec_websocket_protocol_token_authenticates()]] - `calls` [EXTRACTED]
- [[.test_skip_basic_auth_bypasses_gate()]] - `calls` [EXTRACTED]
- [[.test_token_query_param_authenticates_ws()]] - `calls` [EXTRACTED]
- [[.test_unauthorized_returns_401()]] - `calls` [EXTRACTED]
- [[.test_unauthorized_ws_closed_4401()]] - `calls` [EXTRACTED]
- [[.test_upstream_failure_returns_502()]] - `calls` [EXTRACTED]
- [[.test_upstream_ws_exception_closes_gracefully()]] - `calls` [EXTRACTED]
- [[Drive the canvas ASGI app with scripted receive events; collect sends.]] - `rationale_for` [EXTRACTED]
- [[canvas_proxy_app()]] - `calls` [EXTRACTED]
- [[receive()]] - `indirect_call` [INFERRED]
- [[send()_4]] - `contains` [EXTRACTED]
- [[test_dns_canvas_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_345