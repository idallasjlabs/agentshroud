---
source_file: "gateway/tests/test_http_proxy_coverage.py"
type: "code"
community: "Community 32"
location: "L767"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_32
---

# test_clamav_scan_unavailable_degrades_silently()

## Connections
- [[HTTPConnectProxy]] - `calls` [EXTRACTED]
- [[_fake_clamscan()_1]] - `indirect_call` [INFERRED]
- [[_fake_clamscan()_2]] - `contains` [EXTRACTED]
- [[clamscan binary missing (sidecar down) - no exception, temp file removed.]] - `rationale_for` [EXTRACTED]
- [[test_http_proxy_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_32