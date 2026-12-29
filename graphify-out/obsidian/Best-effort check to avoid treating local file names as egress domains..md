---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "scanner_integration.py"
location: "L1181"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/scanner_integrationpy
---

# Best-effort check to avoid treating local file names as egress domains.

## Connections
- [[._looks_like_filename_reference()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/scanner_integrationpy