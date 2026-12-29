---
source_file: "gateway/tests/test_http_proxy_coverage.py"
type: "code"
community: "_fake_kokoro_pipeline()"
location: "L128"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_fake_kokoro_pipeline
---

# test_start_serves_and_stop_closes_loopback()

## Connections
- [[.close()_17]] - `calls` [EXTRACTED]
- [[.drain()_3]] - `calls` [EXTRACTED]
- [[.readline()_1]] - `calls` [EXTRACTED]
- [[.write()_3]] - `calls` [EXTRACTED]
- [[HTTPConnectProxy]] - `calls` [EXTRACTED]
- [[HTTPConnectProxy_1]] - `calls` [EXTRACTED]
- [[start() binds a real loopback server; a client gets a parsed response;     stop(]] - `rationale_for` [EXTRACTED]
- [[test_http_proxy_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/_fake_kokoro_pipeline