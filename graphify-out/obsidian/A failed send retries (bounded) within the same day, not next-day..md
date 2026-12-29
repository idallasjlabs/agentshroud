---
source_file: "gateway/tests/test_daily_cve_report.py"
type: "rationale"
community: "iCloud Services"
location: "L1767"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/iCloud_Services
---

# A failed send retries (bounded) within the same day, not next-day.

## Connections
- [[.test_retries_on_failed_send_before_giving_up()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/iCloud_Services