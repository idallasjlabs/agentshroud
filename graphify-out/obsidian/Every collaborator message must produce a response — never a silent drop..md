---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "test_dashboard.py"
location: "L7946"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_dashboardpy
---

# Every collaborator message must produce a response — never a silent drop.

## Connections
- [[TestNoResponseGuarantee]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_dashboardpy