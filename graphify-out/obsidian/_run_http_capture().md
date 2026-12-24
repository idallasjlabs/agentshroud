---
source_file: "gateway/tests/test_canvas_proxy.py"
type: "code"
community: "test_canvas_proxy.py"
location: "L167"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_canvas_proxypy
---

# _run_http_capture()

## Connections
- [[Like _run_http, but sends client headers and records the upstream request.]] - `rationale_for` [EXTRACTED]
- [[_handle_http()]] - `calls` [EXTRACTED]
- [[_handler()]] - `indirect_call` [INFERRED]
- [[receive()_3]] - `contains` [EXTRACTED]
- [[receive()_4]] - `indirect_call` [INFERRED]
- [[send()_3]] - `contains` [EXTRACTED]
- [[send()_4]] - `indirect_call` [INFERRED]
- [[test_browser_accept_encoding_is_not_forwarded_upstream()]] - `calls` [EXTRACTED]
- [[test_canvas_proxy.py]] - `contains` [EXTRACTED]
- [[test_undecoded_upstream_encoding_is_relayed_with_its_header()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_canvas_proxypy
