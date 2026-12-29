---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "DifferentialPIIDetector"
location: "L642"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/DifferentialPIIDetector
---

# Return True if user_id has active (non-expired) immunity.

## Connections
- [[._is_immune()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/DifferentialPIIDetector