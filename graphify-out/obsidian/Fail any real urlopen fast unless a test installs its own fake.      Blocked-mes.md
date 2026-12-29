---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "test_dashboard.py"
location: "L47"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_dashboardpy
---

# Fail any real urlopen fast unless a test installs its own fake.      Blocked-mes

## Connections
- [[_no_real_telegram_network()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_dashboardpy