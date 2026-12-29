---
source_file: "gateway/security/cron_state_monitor.py"
type: "rationale"
community: "GroupApprovalRouter"
location: "L127"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/GroupApprovalRouter
---

# Poll bot cron stores; dispatch AlertDispatcher alerts on failures.

## Connections
- [[CronStateMonitor]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/GroupApprovalRouter