---
source_file: "gateway/proxy/url_analyzer.py"
type: "rationale"
community: "test_e2e_proxy.py"
location: "L217"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_e2e_proxypy
---

# Check if hostname is a private/reserved address (SSRF attempt).

## Connections
- [[._is_ssrf()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_e2e_proxypy