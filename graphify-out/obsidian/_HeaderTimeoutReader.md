---
source_file: "gateway/tests/test_http_proxy_coverage.py"
type: "code"
community: "_fake_kokoro_pipeline()"
location: "L75"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_fake_kokoro_pipeline
---

# _HeaderTimeoutReader

## Connections
- [[.__init__()_183]] - `method` [EXTRACTED]
- [[.readline()_1]] - `method` [EXTRACTED]
- [[First readline returns the request line; the next stalls.]] - `rationale_for` [EXTRACTED]
- [[HTTPConnectProxy]] - `uses` [INFERRED]
- [[WebProxy_1]] - `uses` [INFERRED]
- [[WebProxyConfig]] - `uses` [INFERRED]
- [[test_header_read_timeout_returns_408()]] - `calls` [EXTRACTED]
- [[test_http_proxy_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/_fake_kokoro_pipeline