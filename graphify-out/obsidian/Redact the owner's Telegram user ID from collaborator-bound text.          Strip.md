---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "DifferentialPIIDetector"
location: "L4016"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/DifferentialPIIDetector
---

# Redact the owner's Telegram user ID from collaborator-bound text.          Strip

## Connections
- [[._redact_owner_ids()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/DifferentialPIIDetector