---
source_file: "gateway/tests/test_http_proxy_coverage.py"
type: "code"
community: "test_http_proxy_coverage.py"
location: "L767"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_http_proxy_coveragepy
---

# test_clamav_scan_unavailable_degrades_silently()

## Connections
- [[HTTPConnectProxy]] - `calls` [EXTRACTED]
- [[_fake_clamscan()_2]] - `contains` [EXTRACTED]
- [[_fake_clamscan()_1]] - `indirect_call` [INFERRED]
- [[clamscan binary missing (sidecar down) - no exception, temp file removed.]] - `rationale_for` [EXTRACTED]
- [[test_http_proxy_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_http_proxy_coveragepy
