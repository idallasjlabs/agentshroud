---
source_file: "gateway/tests/test_audit_export.py"
type: "rationale"
community: "test_ptt_state.c"
location: "L408"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_ptt_statec
---

# Concurrent log_event calls must not fork the SHA-256 chain (SCRUM-204).

## Connections
- [[TestAuditStoreConcurrentAppend]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_ptt_statec