---
source_file: "gateway/tests/test_http_proxy_coverage.py"
type: "code"
community: "HTTPConnectProxy"
location: "L115"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/HTTPConnectProxy
---

# _open_conn()

## Connections
- [[_DummyTargetWriter]] - `calls` [EXTRACTED]
- [[_eof_target_connection()]] - `indirect_call` [INFERRED]
- [[test_keepalive_set_on_both_tunnel_ends()]] - `indirect_call` [INFERRED]
- [[test_tunnel_target_writer_close_failure_swallowed()]] - `indirect_call` [INFERRED]

#graphify/code #graphify/INFERRED #community/HTTPConnectProxy
