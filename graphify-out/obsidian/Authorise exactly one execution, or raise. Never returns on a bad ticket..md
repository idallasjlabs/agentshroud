---
source_file: "gateway/inbound_edge/approvals.py"
type: "rationale"
community: "TestProcScans"
location: "L218"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestProcScans
---

# Authorise exactly one execution, or raise. Never returns on a bad ticket.

## Connections
- [[.redeem()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestProcScans