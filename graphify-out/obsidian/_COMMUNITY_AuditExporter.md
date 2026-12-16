---
type: community
members: 20
---

# AuditExporter

**Members:** 20 nodes

## Members
- [[dot-_parse_cef_for_verification()]] - code - gateway/security/audit_export.py
- [[dot-test_export_cef()]] - code - gateway/tests/test_audit_export.py
- [[dot-test_export_filtering()]] - code - gateway/tests/test_audit_export.py
- [[dot-test_export_json()]] - code - gateway/tests/test_audit_export.py
- [[dot-test_export_json_ld()]] - code - gateway/tests/test_audit_export.py
- [[dot-test_tamper_detection()]] - code - gateway/tests/test_audit_export.py
- [[dot-test_verify_export_integrity()]] - code - gateway/tests/test_audit_export.py
- [[dot-verify_export_integrity()]] - code - gateway/security/audit_export.py
- [[AuditExporter]] - code - gateway/security/audit_export.py
- [[Exports audit events in various compliance formats.]] - rationale - gateway/security/audit_export.py
- [[Parse CEF lines and extract entryHashpreviousHash for chain verification.…]] - rationale - gateway/security/audit_export.py
- [[Test AuditExporter functionality.]] - rationale - gateway/tests/test_audit_export.py
- [[Test CEF export format.]] - rationale - gateway/tests/test_audit_export.py
- [[Test JSON export format.]] - rationale - gateway/tests/test_audit_export.py
- [[Test JSON-LD export format.]] - rationale - gateway/tests/test_audit_export.py
- [[Test export integrity verification.]] - rationale - gateway/tests/test_audit_export.py
- [[Test export with filters.]] - rationale - gateway/tests/test_audit_export.py
- [[Test tamper detection in exports.]] - rationale - gateway/tests/test_audit_export.py
- [[TestAuditExporter]] - code - gateway/tests/test_audit_export.py
- [[Verify the integrity of an exported audit log. Args export_content The…]] - rationale - gateway/security/audit_export.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AuditExporter
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_asyncio_3]]
- 4 edges to [[_COMMUNITY_AuditEvent]]
- 4 edges to [[_COMMUNITY_dot-export_events]]
- 3 edges to [[_COMMUNITY_AuditExportConfig]]
- 3 edges to [[_COMMUNITY_AuditStore]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_SecurityEvent]]

## Top bridge nodes
- [[AuditExporter]] - degree 21, connects to 5 communities
- [[TestAuditExporter]] - degree 13, connects to 3 communities
- [[dot-verify_export_integrity()]] - degree 4, connects to 1 community
- [[dot-test_export_cef()]] - degree 4, connects to 1 community
- [[dot-test_export_filtering()]] - degree 4, connects to 1 community
