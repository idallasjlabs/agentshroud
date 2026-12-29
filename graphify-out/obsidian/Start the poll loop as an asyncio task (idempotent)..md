---
source_file: "gateway/security/cron_state_monitor.py"
type: "rationale"
community: "GroupApprovalRouter"
location: "L428"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/GroupApprovalRouter
---

# Start the poll loop as an asyncio task (idempotent).

## Connections
- [[.start()_2]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/GroupApprovalRouter