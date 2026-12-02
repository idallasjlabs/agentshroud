---
source_file: "gateway/tests/test_http_proxy_coverage.py"
type: "code"
community: "Community 32"
location: "L485"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_32
---

# test_keepalive_set_on_both_tunnel_ends()

## Connections
- [[HTTPConnectProxy]] - `calls` [EXTRACTED]
- [[_SocketTransportWriter]] - `calls` [EXTRACTED]
- [[_make_stream()]] - `calls` [EXTRACTED]
- [[_open_conn()]] - `indirect_call` [INFERRED]
- [[_open_conn()_1]] - `contains` [EXTRACTED]
- [[test_http_proxy_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_32