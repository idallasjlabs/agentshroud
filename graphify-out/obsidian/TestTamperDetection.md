---
source_file: "gateway/tests/test_audit_chain.py"
type: "code"
community: ".claude/settings.json (hook + permission wiring)"
location: "L106"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/claude/settingsjson_hook__permission_wiring
---

# TestTamperDetection

## Connections
- [[.test_delete_entry_removes_it()]] - `method` [EXTRACTED]
- [[.test_delete_nonexistent_returns_false()]] - `method` [EXTRACTED]
- [[.test_entry_retrieval_by_id()]] - `method` [EXTRACTED]
- [[.test_nonexistent_entry_returns_none()]] - `method` [EXTRACTED]
- [[DataLedger]] - `uses` [INFERRED]
- [[LedgerConfig]] - `uses` [INFERRED]
- [[Tamper detection at various chain positions.]] - `rationale_for` [EXTRACTED]
- [[test_audit_chain.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/claude/settingsjson_hook__permission_wiring