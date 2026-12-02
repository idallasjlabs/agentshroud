---
source_file: "gateway/tests/test_approval_queue.py"
type: "code"
community: "Community 0"
location: "L470"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_0
---

# test_persist_pending_store_writes_atomically()

## Connections
- [[ApprovalQueue]] - `uses` [INFERRED]
- [[ApprovalRequest]] - `uses` [INFERRED]
- [[SCRUM-110 writes go through a temp file + os.replace so a crash mid-write can…]] - `rationale_for` [EXTRACTED]
- [[asyncio_7]] - `references` [EXTRACTED]
- [[test_approval_queue.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_0