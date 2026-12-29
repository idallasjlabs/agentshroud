---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "DifferentialPIIDetector"
location: "L3641"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/DifferentialPIIDetector
---

# Core outbound security scan shared by JSON, form, and multipart branches.

## Connections
- [[._scan_outbound_text()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/DifferentialPIIDetector