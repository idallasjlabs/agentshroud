---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "DifferentialPIIDetector"
location: "L3243"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/DifferentialPIIDetector
---

# Return True only when every Telegram-supported HTML open tag has a matching clos

## Connections
- [[._html_tags_balanced()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/DifferentialPIIDetector