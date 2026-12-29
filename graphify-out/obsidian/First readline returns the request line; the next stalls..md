---
source_file: "gateway/tests/test_http_proxy_coverage.py"
type: "rationale"
community: "_fake_kokoro_pipeline()"
location: "L76"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_fake_kokoro_pipeline
---

# First readline returns the request line; the next stalls.

## Connections
- [[_HeaderTimeoutReader]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_fake_kokoro_pipeline