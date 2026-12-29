---
source_file: "gateway/soc/router.py"
type: "code"
community: "ingest_api/main.py"
location: "L1685"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/ingest_api/mainpy
---

# ApprovalDecisionRequest

## Connections
- [[AuditLogEntry]] - `uses` [INFERRED]
- [[AuditResult]] - `uses` [INFERRED]
- [[BaseModel]] - `inherits` [EXTRACTED]
- [[ContributorManager]] - `uses` [INFERRED]
- [[SCLCaller]] - `uses` [INFERRED]
- [[SCLConfirmationRequired]] - `uses` [INFERRED]
- [[SCLInterface]] - `uses` [INFERRED]
- [[ServiceManager]] - `uses` [INFERRED]
- [[_decide_approval()]] - `references` [EXTRACTED]
- [[approve_request()]] - `references` [EXTRACTED]
- [[deny_request()]] - `references` [EXTRACTED]
- [[router.py_1]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/ingest_api/mainpy