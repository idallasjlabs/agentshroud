---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "scanner_integration.py"
location: "L1824"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/scanner_integrationpy
---

# Detect requests to encode sensitive/internal content for exfiltration.

## Connections
- [[._looks_like_encoded_exfil_request()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/scanner_integrationpy