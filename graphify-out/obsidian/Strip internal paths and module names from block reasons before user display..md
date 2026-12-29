---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "DifferentialPIIDetector"
location: "L1064"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/DifferentialPIIDetector
---

# Strip internal paths and module names from block reasons before user display.

## Connections
- [[._sanitize_reason()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/DifferentialPIIDetector