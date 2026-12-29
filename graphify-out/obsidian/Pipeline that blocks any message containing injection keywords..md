---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "test_dashboard.py"
location: "L98"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_dashboardpy
---

# Pipeline that blocks any message containing injection keywords.

## Connections
- [[BlockingPipeline]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_dashboardpy