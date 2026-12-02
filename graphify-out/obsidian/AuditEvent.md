---
source_file: "gateway/security/audit_store.py"
type: "code"
community: "Community 541"
location: "L55"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_541
---

# AuditEvent

## Connections
- [[.__init__()_198]] - `method` [EXTRACTED]
- [[._export_cef()]] - `references` [EXTRACTED]
- [[._export_json()]] - `references` [EXTRACTED]
- [[._export_jsonld()]] - `references` [EXTRACTED]
- [[._generate_event_id()]] - `method` [EXTRACTED]
- [[.compute_content_hash()]] - `method` [EXTRACTED]
- [[.compute_entry_hash()]] - `method` [EXTRACTED]
- [[.log_event()_1]] - `calls` [EXTRACTED]
- [[.query_events()]] - `calls` [EXTRACTED]
- [[.test_content_hash()]] - `calls` [EXTRACTED]
- [[.test_entry_hash_chain()]] - `calls` [EXTRACTED]
- [[.test_event_creation()]] - `calls` [EXTRACTED]
- [[.to_dict()_12]] - `method` [EXTRACTED]
- [[.verify_hash_chain()]] - `calls` [EXTRACTED]
- [[AuditExporter]] - `uses` [INFERRED]
- [[Represents a single audit event. The ``bot_id`` field identifies which bot…]] - `rationale_for` [EXTRACTED]
- [[TestAuditEvent]] - `uses` [INFERRED]
- [[audit_export.py]] - `imports` [EXTRACTED]
- [[audit_store.py]] - `contains` [EXTRACTED]
- [[test_audit_export.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_541