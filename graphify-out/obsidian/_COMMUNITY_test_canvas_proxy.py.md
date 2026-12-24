---
type: community
members: 25
---

# test_canvas_proxy.py

**Members:** 25 nodes

## Members
- [[Build headers to forward upstream, stripping hop-by-hop, Authorization and…]] - rationale - gateway/proxy/canvas_proxy.py
- [[Canvas reverse-proxy upstream wiring regression tests. The v1.1.0 container…]] - rationale - gateway/tests/test_canvas_proxy.py
- [[Drive _handle_http against a mocked upstream; return (start, body) events.]] - rationale - gateway/tests/test_canvas_proxy.py
- [[If upstream still returns a coding httpx cannot decode, the bytes are still…]] - rationale - gateway/tests/test_canvas_proxy.py
- [[Like _run_http, but sends client headers and records the upstream request.]] - rationale - gateway/tests/test_canvas_proxy.py
- [[Safari sends Accept-Encoding br. The gateway's httpx has no brotli decoder, so…]] - rationale - gateway/tests/test_canvas_proxy.py
- [[_build_proxy_headers()]] - code - gateway/proxy/canvas_proxy.py
- [[_handler()]] - code - gateway/tests/test_canvas_proxy.py
- [[_run_http()]] - code - gateway/tests/test_canvas_proxy.py
- [[_run_http_capture()]] - code - gateway/tests/test_canvas_proxy.py
- [[receive()_3]] - code - gateway/tests/test_canvas_proxy.py
- [[receive()_4]] - code - gateway/tests/test_canvas_proxy.py
- [[send()_3]] - code - gateway/tests/test_canvas_proxy.py
- [[send()_4]] - code - gateway/tests/test_canvas_proxy.py
- [[test_browser_accept_encoding_is_not_forwarded_upstream()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_canvas_proxy.py]] - code - gateway/tests/test_canvas_proxy.py
- [[test_client_forwarding_headers_are_never_forwarded()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_default_upstream_is_current_container_name()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_env_override_takes_precedence()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_every_tailscale_header_is_dropped()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_forwarding_headers_dropped_in_any_case()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_gzip_upstream_body_matches_content_length()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_head_response_headers_pass_through()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_plain_upstream_keeps_exact_content_length()]] - code - gateway/tests/test_canvas_proxy.py
- [[test_undecoded_upstream_encoding_is_relayed_with_its_header()]] - code - gateway/tests/test_canvas_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_canvas_proxypy
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_canvas_proxy.py]]

## Top bridge nodes
- [[test_canvas_proxy.py]] - degree 14, connects to 1 community
- [[_run_http_capture()]] - degree 10, connects to 1 community
- [[_run_http()]] - degree 8, connects to 1 community
- [[_build_proxy_headers()]] - degree 6, connects to 1 community
