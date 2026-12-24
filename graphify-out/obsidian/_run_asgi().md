---
source_file: "gateway/tests/test_dns_canvas_coverage.py"
type: "code"
community: "_run_asgi"
location: "L564"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_run_asgi
---

# _run_asgi()

## Connections
- [[dot-send()_2]] - `indirect_call` [INFERRED]
- [[dot-test_authorized_request_proxied_upstream()]] - `calls` [EXTRACTED]
- [[dot-test_lifespan_startup_shutdown()]] - `calls` [EXTRACTED]
- [[dot-test_relay_with_trusted_origin()]] - `calls` [EXTRACTED]
- [[dot-test_sec_websocket_protocol_token_authenticates()]] - `calls` [EXTRACTED]
- [[dot-test_skip_basic_auth_bypasses_gate()]] - `calls` [EXTRACTED]
- [[dot-test_token_query_param_authenticates_ws()]] - `calls` [EXTRACTED]
- [[dot-test_unauthorized_returns_401()]] - `calls` [EXTRACTED]
- [[dot-test_unauthorized_ws_closed_4401()]] - `calls` [EXTRACTED]
- [[dot-test_upstream_failure_returns_502()]] - `calls` [EXTRACTED]
- [[dot-test_upstream_ws_exception_closes_gracefully()]] - `calls` [EXTRACTED]
- [[Drive the canvas ASGI app with scripted receive events; collect sends.]] - `rationale_for` [EXTRACTED]
- [[canvas_proxy_app()]] - `calls` [EXTRACTED]
- [[receive()_1]] - `indirect_call` [INFERRED]
- [[send()_1]] - `contains` [EXTRACTED]
- [[test_dns_canvas_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/_run_asgi
