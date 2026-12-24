---
source_file: "gateway/tests/test_canvas_proxy.py"
type: "rationale"
community: "test_canvas_proxy.py"
location: "L207"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_canvas_proxypy
---

# Safari sends Accept-Encoding: br. The gateway's httpx has no brotli decoder, so…

## Connections
- [[test_browser_accept_encoding_is_not_forwarded_upstream()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_canvas_proxypy
